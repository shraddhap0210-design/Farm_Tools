from werkzeug.security import generate_password_hash

password = "admin123"

hashed_password = generate_password_hash("SVP789")

print(hashed_password)