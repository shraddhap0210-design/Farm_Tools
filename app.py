from flask import Flask, render_template, request, redirect, session, url_for
from werkzeug.security import generate_password_hash, check_password_hash
import pymysql
import os


# =========================================================
# APP
# =========================================================

app = Flask(__name__)
app.secret_key = os.environ.get("SECRET_KEY", "farmtools_secret_key")


# =========================================================
# MySQL CONNECTION
# =========================================================

def get_db():
    return pymysql.connect(
        host=os.environ.get("DB_HOST", "localhost"),
        user=os.environ.get("DB_USER", "root"),
        password=os.environ.get("DB_PASSWORD", ""),
        database=os.environ.get("DB_NAME", "farmtools"),
        port=int(os.environ.get("DB_PORT", "3306")),
        cursorclass=pymysql.cursors.DictCursor
    )


# =========================================================
# HOME
# =========================================================

@app.route("/")
def home():

    return render_template("index.html")


# =========================================================
# PRODUCTS
# =========================================================

@app.route("/products")
def products():

    db = get_db()
    cursor = db.cursor()

    cursor.execute("SELECT * FROM products")
    products = cursor.fetchall()

    cursor.close()
    db.close()

    return render_template(
        "products.html",
        products=products
    )


# =========================================================
# PRODUCT DETAIL
# =========================================================

@app.route("/product/<int:id>")
def product_detail(id):

    db = get_db()
    cursor = db.cursor()

    try:
        ensure_review_tables(db)

        cursor.execute(
            "SELECT * FROM products WHERE id=%s",
            (id,)
        )

        product = cursor.fetchone()

        if not product:
            return "Product not found"

        # Overall rating for this product
        cursor.execute(
            """
            SELECT
                COALESCE(AVG(rating), 0) AS rating_avg,
                COUNT(*) AS rating_count
            FROM product_reviews
            WHERE product_id=%s
            """,
            (id,)
        )

        rating_data = cursor.fetchone()

        # All reviews for this product
        cursor.execute(
            """
            SELECT
                pr.rating,
                pr.review_text,
                pr.created_at,
                u.name AS reviewer_name
            FROM product_reviews pr
            LEFT JOIN users u ON u.email = pr.user_email
            WHERE pr.product_id=%s
            ORDER BY pr.created_at DESC
            """,
            (id,)
        )
        reviews = cursor.fetchall()

        # Logged-in user's existing rating, if any
        user_review = None
        can_review = False

        if "user" in session:
            cursor.execute(
                """
                SELECT
                    pr.id,
                    pr.rating,
                    pr.review_text
                FROM product_reviews pr
                WHERE pr.product_id=%s
                AND pr.user_email=%s
                LIMIT 1
                """,
                (id, session["user"])
            )

            user_review = cursor.fetchone()

            # Rating is allowed only after a delivered order
            cursor.execute(
                """
                SELECT oi.id
                FROM order_items oi
                INNER JOIN orders o
                    ON o.id = oi.order_id
                WHERE oi.product_id=%s
                AND o.user_email=%s
                AND LOWER(TRIM(o.status))='delivered'
                LIMIT 1
                """,
                (id, session["user"])
            )

            can_review = cursor.fetchone() is not None

        return render_template(
            "product_detail.html",
            product=product,
            rating_avg=rating_data["rating_avg"] or 0,
            rating_count=rating_data["rating_count"] or 0,
            user_review=user_review,
            can_review=can_review,
            reviews=reviews,
            review_message=session.pop("review_message", None)
        )

    finally:
        cursor.close()
        db.close()
# =========================================================
# SUBMIT / UPDATE PRODUCT REVIEW
# =========================================================

@app.route("/submit_review/<int:product_id>", methods=["POST"])
def submit_product_review(product_id):

    if "user" not in session:
        return redirect(url_for("login"))

    try:
        rating = int(request.form.get("rating", "0"))
    except ValueError:
        rating = 0

    review_text = request.form.get("review_text", "").strip()

    if rating not in [1, 2, 3, 4, 5]:
        session["review_message"] = "Please select a rating from 1 to 5 stars."
        return redirect(url_for("product_detail", id=product_id) + "#reviews")

    db = get_db()
    cursor = db.cursor()

    try:
        ensure_review_tables(db)

        # A customer can rate only a product from an order that is Delivered.
        cursor.execute(
            """
            SELECT oi.order_id
            FROM order_items oi
            INNER JOIN orders o ON o.id = oi.order_id
            WHERE oi.product_id=%s
            AND o.user_email=%s
            AND LOWER(TRIM(o.status))='delivered'
            ORDER BY o.id DESC
            LIMIT 1
            """,
            (product_id, session["user"])
        )

        delivered_order = cursor.fetchone()

        if not delivered_order:
            session["review_message"] = "You can rate this product after your order is delivered."
            return redirect(url_for("product_detail", id=product_id) + "#reviews")

        order_id = delivered_order["order_id"]

        # One rating per user/product. If it already exists, update it.
        cursor.execute(
            """
            SELECT id
            FROM product_reviews
            WHERE user_email=%s AND product_id=%s
            LIMIT 1
            """,
            (session["user"], product_id)
        )
        existing = cursor.fetchone()

        if existing:
            cursor.execute(
                """
                UPDATE product_reviews
                SET rating=%s, review_text=%s, order_id=%s
                WHERE id=%s
                """,
                (rating, review_text, order_id, existing["id"])
            )
            session["review_message"] = "Your rating has been updated successfully."
        else:
            cursor.execute(
                """
                INSERT INTO product_reviews
                (user_email, product_id, order_id, rating, review_text)
                VALUES (%s, %s, %s, %s, %s)
                """,
                (session["user"], product_id, order_id, rating, review_text)
            )
            session["review_message"] = "Your rating has been submitted successfully."

        db.commit()
        return redirect(url_for("product_detail", id=product_id) + "#reviews")

    except Exception as e:
        db.rollback()
        session["review_message"] = "Unable to save your rating. Please try again."
        return redirect(url_for("product_detail", id=product_id) + "#reviews")

    finally:
        cursor.close()
        db.close()


# =========================================================
# WISHLIST
# =========================================================

@app.route("/add_to_wishlist/<int:id>")
def add_to_wishlist(id):

    
    if "user" not in session:
        return redirect(url_for("login"))

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        "SELECT * FROM products WHERE id=%s",
        (id,)
    )

    product = cursor.fetchone()

    if not product:
        cursor.close()
        db.close()
        return "Product not found"


    cursor.execute(
        """
        SELECT id
        FROM wishlist
        WHERE user_email=%s
        AND product_id=%s
        """,
        (
            session["user"],
            id
        )
    )

    existing = cursor.fetchone()

    if not existing:

        cursor.execute(
            """
            INSERT INTO wishlist
            (user_email, product_id)
            VALUES (%s, %s)
            """,
            (
                session["user"],
                id
            )
        )

        db.commit()

    cursor.close()
    db.close()

    return redirect(url_for("wishlist"))


# =========================================================
# WISHLIST PAGE
# =========================================================

@app.route("/wishlist")
def wishlist():

    if "user" not in session:
        return redirect(url_for("login"))

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        """
        SELECT
            wishlist.id AS wishlist_id,
            products.id,
            products.name,
            products.price,
            products.image,
            products.description,
            products.stock
        FROM wishlist
        INNER JOIN products
            ON wishlist.product_id = products.id
        WHERE wishlist.user_email=%s
        ORDER BY wishlist.id DESC
        """,
        (session["user"],)
    )

    wishlist_items = cursor.fetchall()

    cursor.close()
    db.close()

    return render_template(
        "wishlist.html",
        wishlist_items=wishlist_items
    )


# =========================================================
# REMOVE FROM WISHLIST
# =========================================================

@app.route("/remove_from_wishlist/<int:id>")
def remove_from_wishlist(id):

    if "user" not in session:
        return redirect(url_for("login"))

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        """
        DELETE FROM wishlist
        WHERE product_id=%s
        AND user_email=%s
        """,
        (
            id,
            session["user"]
        )
    )

    db.commit()

    cursor.close()
    db.close()

    return redirect(url_for("wishlist"))


# =========================================================
# LOGIN
# =========================================================

@app.route("/login", methods=["GET", "POST"])
def login():

    error = None

    if request.method == "POST":

        # Get Email and Password from login.html
        email = request.form.get("email", "").strip()
        password = request.form.get("password", "")

        # Check empty fields
        if not email or not password:

            error = "Please enter Email and Password"

            return render_template(
                "login.html",
                error=error
            )

        # Email validation
        if "@" not in email:

            error = "Please enter a valid Email"

            return render_template(
                "login.html",
                error=error
            )

        db = get_db()
        cursor = db.cursor()

        # Find user by email
        cursor.execute(
            "SELECT * FROM users WHERE email=%s",
            (email,)
        )

        user = cursor.fetchone()

        cursor.close()
        db.close()

        # Check user and password
        if user:

            try:

                if check_password_hash(
                    user["password"],
                    password
                ):

                    # Store user email in session
                    session["user"] = user["email"]

                    # Login successful
                    return redirect(
                        url_for("products")
                    )

            except Exception:

                pass

        # Login failed
        error = "Invalid Email or Password"

        return render_template(
            "login.html",
            error=error
        )

    return render_template(
        "login.html",
        error=error
    )


# =========================================================
# REGISTER PAGE
# =========================================================

@app.route("/register")
def register():

    return render_template("register.html")


# =========================================================
# SIGNUP / REGISTRATION
# =========================================================

@app.route("/signup", methods=["POST"])
def signup():

    name = request.form.get("name", "").strip()
    email = request.form.get("email", "").strip()
    phone = request.form.get("phone", "").strip()
    password = request.form.get("password", "")

    # Empty validation
    if not name or not email or not phone or not password:

        return "Please fill all required fields."

    # Email validation
    if "@" not in email:

        return "Please enter a valid Email."

    # Phone validation
    if not phone.isdigit() or len(phone) != 10:

        return "Please enter a valid 10 digit phone number."

    db = get_db()
    cursor = db.cursor()

    # Check email already exists
    cursor.execute(
        "SELECT * FROM users WHERE email=%s",
        (email,)
    )

    user = cursor.fetchone()

    if user:

        cursor.close()
        db.close()

        return "Email already registered."

    # Hash password
    hashed_password = generate_password_hash(password)

    # Insert user with phone number
    cursor.execute(
        """
        INSERT INTO users
        (name, email, phone, password)
        VALUES (%s, %s, %s, %s)
        """,
        (
            name,
            email,
            phone,
            hashed_password
        )
    )

    db.commit()

    cursor.close()
    db.close()

    # Registration complete
    return redirect(
        url_for("login")
    )


# =========================================================
# FORGOT PASSWORD
# =========================================================

@app.route("/forgot_password", methods=["GET", "POST"])
def forgot_password():

    if request.method == "POST":

        email = request.form.get("email", "").strip()

        new_password = request.form.get(
            "new_password",
            ""
        )

        if not email or not new_password:

            return "Please enter Email and New Password."

        db = get_db()
        cursor = db.cursor()

        # Check email
        cursor.execute(
            "SELECT * FROM users WHERE email=%s",
            (email,)
        )

        user = cursor.fetchone()

        if not user:

            cursor.close()
            db.close()

            return "Email not registered."

        # Hash new password
        hashed_password = generate_password_hash(
            new_password
        )

        # Update password
        cursor.execute(
            """
            UPDATE users
            SET password=%s
            WHERE email=%s
            """,
            (
                hashed_password,
                email
            )
        )

        db.commit()

        cursor.close()
        db.close()

        return redirect(
            url_for("login")
        )

    return render_template(
        "forgot_password.html"
    )


# =========================================================
# PROFILE
# =========================================================

@app.route("/profile")
def profile():

    if "user" not in session:

        return redirect(
            url_for("login")
        )

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        "SELECT * FROM users WHERE email=%s",
        (session["user"],)
    )

    user = cursor.fetchone()

    cursor.close()
    db.close()

    if not user:
        session.clear()

        return redirect(
            url_for("login")
        )

    return render_template(
        "profile.html",
        user=user
    )


# =========================================================
# LOGOUT
# =========================================================

@app.route("/logout")
def logout():

    session.clear()

    return redirect(
        url_for("home")
    )


# =========================================================
# ADD TO CART
# =========================================================

@app.route("/add_to_cart/<int:id>")
def add_to_cart(id):

    if "user" not in session:
        return redirect(url_for("login"))

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        "SELECT * FROM products WHERE id=%s",
        (id,)
    )

    product = cursor.fetchone()

    if not product:
        cursor.close()
        db.close()
        return "Product not found"

    stock = int(product.get("stock", 0) or 0)

    if stock <= 0:
        cursor.close()
        db.close()
        return "Product is out of stock."

    # Check whether this product is already in the user's cart
    cursor.execute("""
        SELECT id, quantity
        FROM cart
        WHERE user_email=%s
        AND product_name=%s
        LIMIT 1
    """, (
        session["user"],
        product["name"]
    ))

    existing = cursor.fetchone()

    if existing:
        current_quantity = int(existing.get("quantity", 1) or 1)

        if current_quantity < stock:
            cursor.execute("""
                UPDATE cart
                SET quantity = quantity + 1,
                    price = %s,
                    image = %s
                WHERE id=%s
                AND user_email=%s
            """, (
                product["price"],
                product["image"],
                existing["id"],
                session["user"]
            ))
        else:
            cursor.close()
            db.close()
            return redirect(url_for("cart"))

    else:
        cursor.execute("""
            INSERT INTO cart
            (user_email, product_name, price, image, quantity)
            VALUES (%s, %s, %s, %s, %s)
        """, (
            session["user"],
            product["name"],
            product["price"],
            product["image"],
            1
        ))

    db.commit()

    cursor.close()
    db.close()

    return redirect(url_for("cart"))


# =========================================================
# CART
# =========================================================

@app.route('/cart')
def cart():

    if "user" not in session:
        return redirect(url_for("login"))

    db = get_db()
    cursor = db.cursor()

    # Cart table uses user_email/product_name. Join with products
    # so the current admin stock is available in the cart.
    cursor.execute("""
        SELECT
            cart.id,
            cart.product_name,
            cart.price,
            cart.image,
            cart.quantity,
            products.stock AS stock
        FROM cart
        LEFT JOIN products
            ON cart.product_name = products.name
        WHERE cart.user_email = %s
        ORDER BY cart.id DESC
    """, (session["user"],))

    items = cursor.fetchall()

    total = 0

    for item in items:
        item["quantity"] = item.get("quantity", 1) or 1
        item["stock"] = item.get("stock", 0) or 0

        # If admin reduced stock below the quantity already in cart,
        # do not allow the cart to show a quantity above current stock.
        if item["stock"] >= 0 and item["quantity"] > item["stock"]:
            item["quantity"] = item["stock"]

            cursor.execute("""
                UPDATE cart
                SET quantity = %s
                WHERE id = %s
                AND user_email = %s
            """, (
                item["quantity"],
                item["id"],
                session["user"]
            ))

    db.commit()

    # Calculate total only for available quantity
    for item in items:
        total += float(item["price"]) * int(item["quantity"])

    cursor.close()
    db.close()

    return render_template(
        "cart.html",
        items=items,
        total=total
    )


# =========================================================
# REMOVE CART ITEM
# =========================================================

@app.route("/remove_cart/<int:id>")
def remove_cart(id):

    if "user" not in session:

        return redirect(
            url_for("login")
        )

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        """
        DELETE FROM cart
        WHERE id=%s
        AND user_email=%s
        """,
        (
            id,
            session["user"]
        )
    )

    db.commit()

    cursor.close()
    db.close()

    return redirect(
        url_for("cart")
    )

# =========================================================
# PRODUCT REVIEW / ORDER ITEM HELPERS
# =========================================================

def ensure_review_tables(db):
    """Create the small tables needed for delivered-product ratings."""
    cursor = db.cursor()

    cursor.execute(
        """
        CREATE TABLE IF NOT EXISTS order_items (
            id INT NOT NULL AUTO_INCREMENT,
            order_id INT NOT NULL,
            product_id INT NOT NULL,
            product_name VARCHAR(100) NOT NULL,
            price DECIMAL(10,2) NOT NULL,
            quantity INT NOT NULL DEFAULT 1,
            PRIMARY KEY (id)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
        """
    )

    cursor.execute(
        """
        CREATE TABLE IF NOT EXISTS product_reviews (
            id INT NOT NULL AUTO_INCREMENT,
            user_email VARCHAR(100) NOT NULL,
            product_id INT NOT NULL,
            order_id INT NOT NULL,
            rating TINYINT NOT NULL,
            review_text TEXT DEFAULT NULL,
            created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
            PRIMARY KEY (id),
            UNIQUE KEY one_review_per_user_product (user_email, product_id)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
        """
    )

    db.commit()
    cursor.close()


# =========================================================
# PAYMENT / ORDER HELPERS
# =========================================================

def ensure_payment_table(db):
    """Create a separate payment table if it does not already exist."""
    cursor = db.cursor()
    cursor.execute(
        """
        CREATE TABLE IF NOT EXISTS order_payments (
            id INT NOT NULL AUTO_INCREMENT,
            order_id INT NOT NULL,
            user_email VARCHAR(100) NOT NULL,
            payment_method VARCHAR(50) NOT NULL,
            payment_status VARCHAR(30) NOT NULL DEFAULT 'Pending',
            transaction_ref VARCHAR(100) DEFAULT NULL,
            created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
            PRIMARY KEY (id)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
        """
    )
    db.commit()
    cursor.close()


def create_order_from_pending_checkout(payment_method, payment_status):
    """
    Create the order only after the customer selects a payment method.
    Address information is temporarily kept in the session after checkout.
    """
    if "user" not in session:
        return None, "Please login first."

    pending = session.get("pending_checkout")

    if not pending:
        return None, "Please select a delivery address first."

    db = get_db()
    cursor = db.cursor()

    try:
        ensure_payment_table(db)
        ensure_review_tables(db)

        # Get current cart
        cursor.execute(
            """
            SELECT *
            FROM cart
            WHERE user_email=%s
            """,
            (session["user"],)
        )
        cart_items = cursor.fetchall()

        if not cart_items:
            return None, "Your cart is empty."

        total = 0

        # Check stock again before creating the order
        for item in cart_items:
            cursor.execute(
                """
                SELECT stock
                FROM products
                WHERE name=%s
                LIMIT 1
                """,
                (item["product_name"],)
            )

            product = cursor.fetchone()

            if not product:
                db.rollback()
                return None, f"Product {item['product_name']} is no longer available."

            stock = int(product.get("stock", 0) or 0)
            quantity = int(item.get("quantity", 1) or 1)

            if stock < quantity:
                db.rollback()
                return (
                    None,
                    f"Not enough stock for {item['product_name']}. "
                    f"Available stock: {stock}."
                )

            total += float(item["price"]) * quantity

        # Create order
        cursor.execute(
            """
            INSERT INTO orders
            (
                user_email,
                customer_name,
                phone,
                address,
                city,
                pincode,
                total_price,
                status
            )
            VALUES
            (%s, %s, %s, %s, %s, %s, %s, %s)
            """,
            (
                session["user"],
                pending["customer_name"],
                pending["phone"],
                pending["address"],
                pending["city"],
                pending["pincode"],
                int(total),
                "Pending"
            )
        )

        order_id = cursor.lastrowid

        # Reduce stock and save the products belonging to this order.
        for item in cart_items:
            quantity = int(item.get("quantity", 1) or 1)

            cursor.execute(
                """
                SELECT id
                FROM products
                WHERE name=%s
                LIMIT 1
                """,
                (item["product_name"],)
            )

            product_row = cursor.fetchone()

            if not product_row:
                db.rollback()
                return None, f"Product {item['product_name']} is no longer available."

            cursor.execute(
                """
                UPDATE products
                SET stock = stock - %s
                WHERE id=%s
                AND stock >= %s
                """,
                (
                    quantity,
                    product_row["id"],
                    quantity
                )
            )

            if cursor.rowcount != 1:
                db.rollback()
                return None, f"Unable to update stock for {item['product_name']}."

            cursor.execute(
                """
                INSERT INTO order_items
                (order_id, product_id, product_name, price, quantity)
                VALUES (%s, %s, %s, %s, %s)
                """,
                (
                    order_id,
                    product_row["id"],
                    item["product_name"],
                    item["price"],
                    quantity
                )
            )

        # Save payment information.
        # No card number, CVV or UPI PIN is stored.
        transaction_ref = None

        if payment_status == "Paid":
            from datetime import datetime
            transaction_ref = (
                "FT"
                + datetime.now().strftime("%Y%m%d%H%M%S")
                + str(order_id)
            )

        cursor.execute(
            """
            INSERT INTO order_payments
            (
                order_id,
                user_email,
                payment_method,
                payment_status,
                transaction_ref
            )
            VALUES
            (%s, %s, %s, %s, %s)
            """,
            (
                order_id,
                session["user"],
                payment_method,
                payment_status,
                transaction_ref
            )
        )

        # Clear cart
        cursor.execute(
            """
            DELETE FROM cart
            WHERE user_email=%s
            """,
            (session["user"],)
        )

        db.commit()

        # Remove temporary checkout data
        session.pop("pending_checkout", None)

        return order_id, None

    except Exception as e:
        db.rollback()
        return None, f"Order could not be placed: {str(e)}"

    finally:
        cursor.close()
        db.close()


# =========================================================
# CHECKOUT
# =========================================================

@app.route("/checkout", methods=["GET", "POST"])
def checkout():

    if "user" not in session:
        return redirect(url_for("login"))

    db = get_db()
    cursor = db.cursor()

    try:
        # Get logged-in user's ID
        cursor.execute(
            """
            SELECT id
            FROM users
            WHERE email=%s
            LIMIT 1
            """,
            (session["user"],)
        )

        user = cursor.fetchone()

        if not user:
            return "User not found."

        user_id = user["id"]

        # Get cart items
        cursor.execute(
            """
            SELECT *
            FROM cart
            WHERE user_email=%s
            """,
            (session["user"],)
        )

        cart_items = cursor.fetchall()

        if not cart_items:
            return redirect(url_for("cart"))

        total = 0

        for item in cart_items:
            quantity = int(item.get("quantity", 1) or 1)
            total += float(item["price"]) * quantity

        # POST = address selected/added.
        # Do NOT create the order here.
        if request.method == "POST":

            address_id = request.form.get("address_id")

            if address_id:

                cursor.execute(
                    """
                    SELECT *
                    FROM addresses
                    WHERE address_id=%s
                    AND user_id=%s
                    LIMIT 1
                    """,
                    (address_id, user_id)
                )

                saved_address = cursor.fetchone()

                if not saved_address:
                    return "Selected address not found."

                customer_name = saved_address["full_name"]
                phone = saved_address["phone"]
                address = saved_address["address"]
                city = saved_address["city"]
                pincode = saved_address["pincode"]

            else:

                customer_name = request.form.get(
                    "customer_name", ""
                ).strip()

                phone = request.form.get(
                    "phone", ""
                ).strip()

                address = request.form.get(
                    "address", ""
                ).strip()

                city = request.form.get(
                    "city", ""
                ).strip()

                pincode = request.form.get(
                    "pincode", ""
                ).strip()

                if not customer_name or not phone or not address or not city or not pincode:
                    return "Please fill all checkout fields."

                # Save new address
                cursor.execute(
                    """
                    INSERT INTO addresses
                    (
                        user_id,
                        full_name,
                        address,
                        city,
                        pincode,
                        phone
                    )
                    VALUES
                    (%s, %s, %s, %s, %s, %s)
                    """,
                    (
                        user_id,
                        customer_name,
                        address,
                        city,
                        pincode,
                        phone
                    )
                )

                db.commit()

            # Phone validation
            if not phone.isdigit() or len(phone) != 10:
                return "Please enter a valid 10 digit phone number."

            # Store the selected address temporarily.
            session["pending_checkout"] = {
                "customer_name": customer_name,
                "phone": phone,
                "address": address,
                "city": city,
                "pincode": pincode
            }

            # Go to payment method page.
            return redirect(url_for("payment_method"))

        # GET = load saved addresses
        cursor.execute(
            """
            SELECT *
            FROM addresses
            WHERE user_id=%s
            ORDER BY address_id DESC
            """,
            (user_id,)
        )

        saved_addresses = cursor.fetchall()

        return render_template(
            "checkout.html",
            total=total,
            saved_addresses=saved_addresses
        )

    finally:
        cursor.close()
        db.close()


# =========================================================
# PAYMENT METHOD
# =========================================================

@app.route("/payment_method", methods=["GET", "POST"])
def payment_method():

    if "user" not in session:
        return redirect(url_for("login"))

    if not session.get("pending_checkout"):
        return redirect(url_for("checkout"))

    if request.method == "POST":

        method = request.form.get("payment_method")

        if method == "Cash on Delivery":

            order_id, error = create_order_from_pending_checkout(
                "Cash on Delivery",
                "Pending"
            )

            if error:
                return render_template(
                    "payment_method.html",
                    error=error
                )

            session["last_order_id"] = order_id
            session["last_payment_method"] = "Cash on Delivery"

            return redirect(
                url_for(
                    "order_success",
                    order_id=order_id,
                    payment="cash"
                )
            )

        if method == "Online Payment":

            return redirect(url_for("online_payment"))

        return render_template(
            "payment_method.html",
            error="Please select a payment method."
        )

    return render_template("payment_method.html")


# =========================================================
# ONLINE PAYMENT
# =========================================================

@app.route("/online_payment", methods=["GET", "POST"])
def online_payment():

    if "user" not in session:
        return redirect(url_for("login"))

    if not session.get("pending_checkout"):
        return redirect(url_for("checkout"))

    if request.method == "POST":

        method = request.form.get("online_method")

        if method not in [
            "UPI Payment",
            "Credit/Debit Card",
            "Net Banking"
        ]:
            return render_template(
                "online_payment.html",
                error="Please select a payment option."
            )

        # This project uses a demo payment flow.
        # Do not store card/CVV/UPI PIN information.
        order_id, error = create_order_from_pending_checkout(
            method,
            "Paid"
        )

        if error:
            return render_template(
                "online_payment.html",
                error=error
            )

        session["last_order_id"] = order_id
        session["last_payment_method"] = method

        return redirect(
            url_for(
                "payment_success",
                order_id=order_id
            )
        )

    return render_template("online_payment.html")


# =========================================================
# PAYMENT SUCCESS
# =========================================================

@app.route("/payment_success")
def payment_success():

    if "user" not in session:
        return redirect(url_for("login"))

    order_id = request.args.get(
        "order_id",
        session.get("last_order_id")
    )

    return render_template(
        "payment_success.html",
        order_id=order_id,
        payment_method=session.get(
            "last_payment_method",
            "Online Payment"
        )
    )


# =========================================================
# ORDER SUCCESS
# =========================================================

@app.route("/order_success")
def order_success():

    if "user" not in session:
        return redirect(url_for("login"))

    order_id = request.args.get(
        "order_id",
        session.get("last_order_id")
    )

    return render_template(
        "order_success.html",
        order_id=order_id,
        payment_method=session.get(
            "last_payment_method",
            "Cash on Delivery"
        )
    )


# =========================================================
# MY ORDERS
# =========================================================

@app.route("/my_orders")
def my_orders():

    if "user" not in session:
        return redirect(url_for("login"))

    db = get_db()
    cursor = db.cursor()

    try:
        ensure_payment_table(db)

        cursor.execute(
            """
            SELECT
                o.*,
                p.payment_method,
                p.payment_status,
                p.transaction_ref
            FROM orders o
            LEFT JOIN order_payments p
                ON p.order_id = o.id
            WHERE o.user_email=%s
            ORDER BY o.id DESC
            """,
            (session["user"],)
        )

        orders = cursor.fetchall()

        return render_template(
            "my_orders.html",
            orders=orders
        )

    finally:
        cursor.close()
        db.close()


# =========================================================
# TRACK ORDER
# =========================================================

@app.route("/track_order/<int:order_id>")
def track_order(order_id):

    if "user" not in session:
        return redirect(url_for("login"))

    db = get_db()
    cursor = db.cursor()

    try:
        ensure_payment_table(db)

        cursor.execute(
            """
            SELECT
                o.*,
                p.payment_method,
                p.payment_status,
                p.transaction_ref
            FROM orders o
            LEFT JOIN order_payments p
                ON p.order_id = o.id
            WHERE o.id=%s
            AND o.user_email=%s
            LIMIT 1
            """,
            (order_id, session["user"])
        )

        order = cursor.fetchone()

        if not order:
            return "Order not found.", 404

        ensure_review_tables(db)

        cursor.execute(
            """
            SELECT
                oi.product_id,
                oi.product_name,
                oi.price,
                oi.quantity
            FROM order_items oi
            WHERE oi.order_id=%s
            ORDER BY oi.id ASC
            """,
            (order_id,)
        )

        order_items = cursor.fetchall()

        # Add the customer's existing rating to each ordered product.
        for item in order_items:
            cursor.execute(
                """
                SELECT rating, review_text
                FROM product_reviews
                WHERE user_email=%s AND product_id=%s
                LIMIT 1
                """,
                (session["user"], item["product_id"])
            )
            item["user_review"] = cursor.fetchone()

        return render_template(
            "track_order.html",
            order=order,
            order_items=order_items
        )

    finally:
        cursor.close()
        db.close()


# =========================================================
# PRODUCT RATING / REVIEW
# =========================================================

@app.route("/about")
def about():

    return render_template(
        "about.html"
    )


# =========================================================
# CONTACT
# =========================================================

@app.route("/contact", methods=["GET", "POST"])
def contact():

    if request.method == "POST":

        name = request.form.get(
            "name",
            ""
        ).strip()

        email = request.form.get(
            "email",
            ""
        ).strip()

        message = request.form.get(
            "message",
            ""
        ).strip()

        if not name or not email or not message:

            return "Please fill all contact fields."

        db = get_db()
        cursor = db.cursor()

        cursor.execute(
            """
            INSERT INTO contact_messages
            (name, email, message)
            VALUES (%s, %s, %s)
            """,
            (
                name,
                email,
                message
            )
        )

        db.commit()

        cursor.close()
        db.close()

        return redirect(
            url_for("contact")
        )

    return render_template(
        "contact.html"
    )


# =========================================================
# ADMIN LOGIN
# =========================================================

@app.route("/admin", methods=["GET", "POST"])
@app.route("/admin/", methods=["GET", "POST"])
def admin_login():

    if request.method == "POST":

        username = request.form.get(
            "username",
            ""
        ).strip()

        password = request.form.get(
            "password",
            ""
        )

        db = get_db()
        cursor = db.cursor()

        cursor.execute(
            """
            SELECT *
            FROM admins
            WHERE username=%s
            AND password=%s
            """,
            (
                username,
                password
            )
        )

        admin = cursor.fetchone()

        cursor.close()
        db.close()

        if admin:

            session["admin"] = admin["username"]

            return redirect(
                url_for("admin_dashboard")
            )

        return "Invalid Admin Login"

    return render_template(
        "admin_login.html"
    )


# =========================================================
# ADMIN LOGOUT
# =========================================================

@app.route("/admin/logout")
def admin_logout():

    session.pop("admin", None)

    return redirect(
        url_for("admin_login")
    )


# =========================================================
# ADMIN DASHBOARD
# =========================================================

@app.route("/admin/dashboard")
def admin_dashboard():

    if "admin" not in session:

        return redirect(
            url_for("admin_login")
        )

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        "SELECT COUNT(*) AS total FROM products"
    )

    total_products = cursor.fetchone()["total"]

    cursor.execute(
        "SELECT COUNT(*) AS total FROM users"
    )

    total_users = cursor.fetchone()["total"]

    cursor.execute(
        "SELECT COUNT(*) AS total FROM orders"
    )

    total_orders = cursor.fetchone()["total"]

    cursor.execute(
        "SELECT SUM(total_price) AS sales FROM orders"
    )

    sales = cursor.fetchone()["sales"]

    if sales is None:

        sales = 0

    cursor.close()
    db.close()

    return render_template(
        "admin_dashboard.html",
        total_products=total_products,
        total_users=total_users,
        total_orders=total_orders,
        total_sales=sales
    )


# =========================================================
# ADMIN ADD PRODUCT
# =========================================================

@app.route("/admin/add_product", methods=["GET", "POST"])
def add_product():

    if "admin" not in session:

        return redirect(
            url_for("admin_login")
        )

    if request.method == "POST":

        name = request.form.get(
            "name",
            ""
        ).strip()

        price = request.form.get(
            "price",
            ""
        )

        description = request.form.get(
            "description",
            ""
        ).strip()

        stock = request.form.get(
            "stock",
            ""
        )

        image = request.files.get("image")

        if not image or image.filename == "":

            return "Please select a product image."

        filename = image.filename

        os.makedirs(
            "static/images",
            exist_ok=True
        )

        image.save(
            os.path.join(
                "static/images",
                filename
            )
        )

        db = get_db()
        cursor = db.cursor()

        cursor.execute(
            """
            INSERT INTO products
            (name, price, description, image, stock)
            VALUES (%s, %s, %s, %s, %s)
            """,
            (
                name,
                price,
                description,
                filename,
                stock
            )
        )

        db.commit()

        cursor.close()
        db.close()

        return redirect(
            url_for("manage_products")
        )

    return render_template(
        "add_product.html"
    )


# =========================================================
# ADMIN MANAGE PRODUCTS
# =========================================================

@app.route("/admin/products")
def manage_products():

    if "admin" not in session:

        return redirect(
            url_for("admin_login")
        )

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        "SELECT * FROM products"
    )

    products = cursor.fetchall()

    cursor.close()
    db.close()

    return render_template(
        "manage_products.html",
        products=products
    )


# =========================================================
# ADMIN DELETE PRODUCT
# =========================================================

@app.route("/admin/delete_product/<int:id>")
def delete_product(id):

    if "admin" not in session:

        return redirect(
            url_for("admin_login")
        )

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        "DELETE FROM products WHERE id=%s",
        (id,)
    )

    db.commit()

    cursor.close()
    db.close()

    return redirect(
        url_for("manage_products")
    )


# =========================================================
# ADMIN EDIT PRODUCT
# =========================================================

@app.route(
    "/admin/edit_product/<int:id>",
    methods=["GET", "POST"]
)
def edit_product(id):

    if "admin" not in session:

        return redirect(
            url_for("admin_login")
        )

    db = get_db()
    cursor = db.cursor()

    if request.method == "POST":

        name = request.form.get(
            "name",
            ""
        ).strip()

        price = request.form.get(
            "price",
            ""
        )

        stock = request.form.get(
            "stock",
            ""
        )

        description = request.form.get(
            "description",
            ""
        ).strip()

        image = request.files.get("image")

        if image and image.filename != "":

            filename = image.filename

            os.makedirs(
                "static/images",
                exist_ok=True
            )

            image.save(
                os.path.join(
                    "static/images",
                    filename
                )
            )

            cursor.execute(
                """
                UPDATE products
                SET
                    name=%s,
                    price=%s,
                    stock=%s,
                    description=%s,
                    image=%s
                WHERE id=%s
                """,
                (
                    name,
                    price,
                    stock,
                    description,
                    filename,
                    id
                )
            )

        else:

            cursor.execute(
                """
                UPDATE products
                SET
                    name=%s,
                    price=%s,
                    stock=%s,
                    description=%s
                WHERE id=%s
                """,
                (
                    name,
                    price,
                    stock,
                    description,
                    id
                )
            )

        db.commit()

        cursor.close()
        db.close()

        return redirect(
            url_for("manage_products")
        )

    cursor.execute(
        "SELECT * FROM products WHERE id=%s",
        (id,)
    )

    product = cursor.fetchone()

    cursor.close()
    db.close()

    return render_template(
        "edit_product.html",
        product=product
    )


# =========================================================
# ADMIN MANAGE ORDERS
# =========================================================

@app.route("/admin/orders")
def manage_orders():

    if "admin" not in session:

        return redirect(
            url_for("admin_login")
        )

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        """
        SELECT *
        FROM orders
        ORDER BY id DESC
        """
    )

    orders = cursor.fetchall()

    cursor.close()
    db.close()

    return render_template(
        "manage_orders.html",
        orders=orders
    )


# =========================================================
# ADMIN UPDATE ORDER
# =========================================================

@app.route(
    "/admin/update_order/<int:id>/<status>"
)
def update_order(id, status):

    if "admin" not in session:

        return redirect(
            url_for("admin_login")
        )

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        """
        UPDATE orders
        SET status=%s
        WHERE id=%s
        """,
        (
            status,
            id
        )
    )

    db.commit()

    cursor.close()
    db.close()

    return redirect(
        url_for("manage_orders")
    )


# =========================================================
# ADMIN MANAGE USERS
# =========================================================

@app.route("/admin/users")
def manage_users():

    if "admin" not in session:

        return redirect(
            url_for("admin_login")
        )

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        "SELECT * FROM users"
    )

    users = cursor.fetchall()

    cursor.close()
    db.close()

    return render_template(
        "manage_users.html",
        users=users
    )


# =========================================================
# ADMIN DELETE USER
# =========================================================

@app.route("/admin/delete_user/<int:id>")
def delete_user(id):

    if "admin" not in session:

        return redirect(
            url_for("admin_login")
        )

    db = get_db()
    cursor = db.cursor()

    cursor.execute(
        "DELETE FROM users WHERE id=%s",
        (id,)
    )

    db.commit()

    cursor.close()
    db.close()

    return redirect(
        url_for("manage_users")
    )


# =========================================================
# INCREASE QUANTITY
# =========================================================

@app.route("/increase_quantity/<int:id>")
def increase_quantity(id):

    if "user" not in session:
        return redirect(url_for("login"))

    db = get_db()
    cursor = db.cursor()

    # Get current cart quantity and current admin stock
    cursor.execute("""
        SELECT
            cart.quantity,
            products.stock AS stock
        FROM cart
        LEFT JOIN products
            ON cart.product_name = products.name
        WHERE cart.id=%s
        AND cart.user_email=%s
    """, (
        id,
        session["user"]
    ))

    item = cursor.fetchone()

    if item:
        current_quantity = int(item.get("quantity", 1) or 1)
        stock = int(item.get("stock", 0) or 0)

        # Quantity can never exceed current stock
        if current_quantity < stock:
            cursor.execute("""
                UPDATE cart
                SET quantity = quantity + 1
                WHERE id=%s
                AND user_email=%s
            """, (
                id,
                session["user"]
            ))

            db.commit()

    cursor.close()
    db.close()

    return redirect(url_for("cart"))


# =========================================================
# DECREASE QUANTITY
# =========================================================

@app.route("/decrease_quantity/<int:id>")
def decrease_quantity(id):

    if "user" not in session:
        return redirect(url_for("login"))

    db = get_db()
    cursor = db.cursor()

    cursor.execute("""
        SELECT quantity
        FROM cart
        WHERE id=%s
        AND user_email=%s
    """, (
        id,
        session["user"]
    ))

    item = cursor.fetchone()

    if item:
        current_quantity = int(item.get("quantity", 1) or 1)

        if current_quantity > 1:
            cursor.execute("""
                UPDATE cart
                SET quantity = quantity - 1
                WHERE id=%s
                AND user_email=%s
            """, (
                id,
                session["user"]
            ))
        else:
            # Keep quantity at 1; the user can use Remove to delete it.
            pass

    db.commit()

    cursor.close()
    db.close()

    return redirect(url_for("cart"))


# =========================================================
# RUN APPLICATION
# =========================================================

if __name__ == "__main__":

    app.run(
        debug=True
    )