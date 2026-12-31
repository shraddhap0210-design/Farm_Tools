-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 31, 2026 at 05:22 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ebookstore`
--
CREATE DATABASE IF NOT EXISTS `ebookstore` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `ebookstore`;

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`) VALUES
(1, 'admin', '$2y$10$TKh8H1.PfQx6oR9ku/.B.e3eHkEO7WT7PpEhiW2TfglkC9u6G8H4m');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `subject`, `message`, `created_at`) VALUES
(2, 'sanika mulik', 'sanikamulik474@gmail.com', 'hii', 'hii', '2025-09-04 06:21:16');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `name`, `email`, `address`, `payment_method`, `total`, `created_at`) VALUES
(1, 0, 'k', 'krishna@gmail.com', 'fjfj', 'cod', 0.00, '2025-08-18 07:39:38'),
(2, 0, 'k', 'krishna@gmail.com', 'fjfj', 'cod', 0.00, '2025-08-18 07:42:04'),
(3, 1, 'sanu', 'sanu@gmail.com', 'shkhclhk,u', 'cod', 299.00, '2025-08-25 19:55:00'),
(4, 1, 'sanu', 'sanu@gmail.com', 'shkhclhk,u', 'cod', 299.00, '2025-08-25 20:07:32'),
(5, 1, 'sanu', 'sanu@gmail.com', 'shkhclhk,u', 'cod', 0.00, '2025-08-25 20:07:37'),
(6, 1, 'sanu', 'sanu@gmail.com', 'shkhclhk,u', 'cod', 0.00, '2025-08-25 20:07:42'),
(7, 1, 'sanu', 'sanu@gmail.com', 'shkhclhk,u', 'cod', 0.00, '2025-08-25 20:08:25'),
(8, 1, 'sanu', 'sanu@gmail.com', 'dhakore', 'cod', 1619.00, '2025-08-26 01:03:54'),
(9, 6, 'samruddhi ramchaandra mulik', 'samruddhi@gmail.com', 'dhakore bagayatwadi', 'cod', 498.00, '2025-08-26 03:16:08'),
(10, 1, 'sanu', 'sanu@gmail.com', 'dhakore', 'cod', 1696.00, '2025-08-26 04:15:53'),
(11, 8, 'vedu', 'vedu@gmail.com', 'jogeshwari', 'upi', 498.00, '2025-09-03 04:04:02'),
(12, 11, 'sanika mulik', 'sanikamulik474@gmail.com', 'sawantwadi', 'cod', 2620.00, '2025-09-04 02:33:31'),
(13, 11, 'sanika mulik', 'sanikamulik474@gmail.com', 'dhakore', 'cod', 1197.00, '2025-09-04 05:42:52'),
(14, 11, 'sanika mulik', 'sanikamulik474@gmail.com', 'dhakore', 'credit', 950.00, '2025-09-04 06:07:10'),
(15, 11, 'sanika mulik', 'sanikamulik474@gmail.com', 'sawantwadi', 'cod', 199.00, '2025-09-11 14:53:52'),
(18, 0, 'sanika mulik', 'sanikamulik474@gmail.com', 'sawantwadi', 'cod', 498.00, '2025-09-11 15:22:11'),
(19, 0, 'sanika mulik', 'sanikamulik474@gmail.com', 'sawantwadi', 'cod', 699.00, '2025-09-15 15:07:37'),
(20, 0, 'sanika mulik', 'sanikamulik474@gmail.com', 'sawantwadi', 'cod', 870.00, '2025-09-21 10:06:38');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `image_url` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_name`, `price`, `quantity`, `image_url`) VALUES
(1, 3, 'The Alchemist', 299.00, 1, 'https://m.media-amazon.com/images/I/710jnzKlDTL.jpg'),
(2, 4, 'The Alchemist', 299.00, 1, 'https://m.media-amazon.com/images/I/710jnzKlDTL.jpg'),
(3, 8, 'Java Complete Guide', 720.00, 1, 'https://covers.openlibrary.org/b/id/10958382-L.jpg'),
(4, 8, 'Python Programming', 600.00, 1, 'https://covers.openlibrary.org/b/id/11123762-L.jpg'),
(5, 8, 'The Alchemist', 299.00, 1, 'https://m.media-amazon.com/images/I/710jnzKlDTL.jpg'),
(6, 9, 'Think Like a Monk', 199.00, 1, 'https://m.media-amazon.com/images/I/81bsw6fnUiL.jpg'),
(7, 9, 'The Alchemist', 299.00, 1, 'https://m.media-amazon.com/images/I/710jnzKlDTL.jpg'),
(8, 10, 'Wings of Fire', 399.00, 2, 'https://m.media-amazon.com/images/I/81WcnNQ-TBL.jpg'),
(9, 10, 'Think Like a Monk', 199.00, 2, 'https://m.media-amazon.com/images/I/81bsw6fnUiL.jpg'),
(10, 10, 'Programming in C', 500.00, 1, 'https://covers.openlibrary.org/b/id/8377946-L.jpg'),
(11, 11, 'The Alchemist', 299.00, 1, 'https://m.media-amazon.com/images/I/710jnzKlDTL.jpg'),
(12, 11, 'Think Like a Monk', 199.00, 1, 'https://m.media-amazon.com/images/I/81bsw6fnUiL.jpg'),
(13, 12, 'Operating System', 700.00, 1, 'https://covers.openlibrary.org/b/id/10521255-L.jpg'),
(14, 12, 'Web Development', 550.00, 1, 'https://covers.openlibrary.org/b/id/11123782-L.jpg'),
(15, 12, 'Java Complete Guide', 720.00, 1, 'https://covers.openlibrary.org/b/id/10958382-L.jpg'),
(16, 12, 'Data Structures', 650.00, 1, 'https://covers.openlibrary.org/b/id/9871241-L.jpg'),
(17, 13, 'Programming in C', 500.00, 1, 'https://covers.openlibrary.org/b/id/8377946-L.jpg'),
(18, 13, 'The Alchemist', 299.00, 1, 'https://m.media-amazon.com/images/I/710jnzKlDTL.jpg'),
(19, 13, 'Think Like a Monk', 199.00, 2, 'https://m.media-amazon.com/images/I/81bsw6fnUiL.jpg'),
(20, 14, 'Machine Learning', 950.00, 1, 'https://covers.openlibrary.org/b/id/10958390-L.jpg'),
(21, 15, 'Think Like a Monk', 199.00, 1, 'https://m.media-amazon.com/images/I/81bsw6fnUiL.jpg'),
(24, 18, 'Think Like a Monk', 199.00, 1, 'https://m.media-amazon.com/images/I/81bsw6fnUiL.jpg'),
(25, 18, 'The Alchemist', 299.00, 1, 'https://m.media-amazon.com/images/I/710jnzKlDTL.jpg'),
(26, 19, 'Think Like a Monk', 199.00, 1, 'https://m.media-amazon.com/images/I/81bsw6fnUiL.jpg'),
(27, 19, 'Programming in C', 500.00, 1, 'https://covers.openlibrary.org/b/id/8377946-L.jpg'),
(28, 20, 'The Grand Design', 870.00, 1, 'https://covers.openlibrary.org/b/id/7115555-L.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `author` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `author`, `price`, `image_url`, `category`, `description`) VALUES
(1, 'Wings of Fire', 'A. P. J. Abdul Kalam', 399.00, 'https://m.media-amazon.com/images/I/81WcnNQ-TBL.jpg', 'Science', 'Autobiography of A.P.J. Abdul Kalam detailing his journey from small town to President of India.'),
(2, 'The Alchemist', 'Paulo Coelho', 299.00, 'https://m.media-amazon.com/images/I/710jnzKlDTL.jpg', 'Fiction', 'A philosophical novel by Paulo Coelho about following your dreams and personal legend.'),
(3, 'Think Like a Monk', 'Jay Shetty', 199.00, 'https://m.media-amazon.com/images/I/81bsw6fnUiL.jpg', 'Kids', 'Jay Shetty teaches practical wisdom and mindfulness in daily life.'),
(4, 'Programming in C', 'E. Balagurusamy', 500.00, 'https://covers.openlibrary.org/b/id/8377946-L.jpg', 'Technology', 'Comprehensive book on C programming by E. Balagurusamy for beginners and advanced learners.'),
(5, 'Data Structures', 'Seymour Lipschutz', 650.00, 'https://covers.openlibrary.org/b/id/9871241-L.jpg', 'Technology', 'Detailed guide on data structures with practical examples by Seymour Lipschutz.'),
(6, 'Operating System', 'Abraham Silberschatz', 700.00, 'https://covers.openlibrary.org/b/id/10521255-L.jpg', 'Technology', 'Classic text on operating system concepts and design by Abraham Silberschatz.'),
(7, 'Database Management', 'Raghu Ramakrishnan', 800.00, 'https://covers.openlibrary.org/b/id/11123822-L.jpg', 'Technology', 'In-depth guide to database management systems and relational theory by Raghu Ramakrishnan.'),
(8, 'Computer Networks', 'Andrew S. Tanenbaum', 750.00, 'https://covers.openlibrary.org/b/id/10521669-L.jpg', 'Technology', 'Comprehensive book on computer networks by Andrew S. Tanenbaum.'),
(9, 'Python Programming', 'Reema Thareja', 600.00, 'https://covers.openlibrary.org/b/id/11123762-L.jpg', 'Technology', 'Python programming fundamentals and practical applications by Reema Thareja.'),
(10, 'Java Complete Guide', 'Herbert Schildt', 720.00, 'https://covers.openlibrary.org/b/id/10958382-L.jpg', 'Technology', 'Complete guide to Java programming covering core concepts and advanced topics by Herbert Schildt.'),
(11, 'Web Development', 'Jon Duckett', 550.00, 'https://covers.openlibrary.org/b/id/11123782-L.jpg', 'Technology', 'Introduction to web development using HTML, CSS, and JavaScript by Jon Duckett.'),
(12, 'Artificial Intelligence', 'Stuart Russell & Peter Norvig', 900.00, 'https://covers.openlibrary.org/b/id/11123800-L.jpg', 'Science', 'Authoritative book on Artificial Intelligence by Stuart Russell & Peter Norvig.'),
(13, 'Machine Learning', 'Tom M. Mitchell', 950.00, 'https://covers.openlibrary.org/b/id/10958390-L.jpg', 'Science', 'Comprehensive guide to Machine Learning concepts and algorithms by Tom M. Mitchell.'),
(14, 'Harry Potter and the Sorcerer\'s Stone', 'J.K. Rowling', 499.00, 'https://covers.openlibrary.org/b/id/10521277-L.jpg', 'Fiction', 'First book of Harry Potter series introducing the wizarding world by J.K. Rowling.'),
(15, 'Harry Potter and the Chamber of Secrets', 'J.K. Rowling', 520.00, 'https://covers.openlibrary.org/b/id/10521280-L.jpg', 'Fiction', 'Second book in the Harry Potter series detailing the Chamber of Secrets adventures.'),
(16, 'Harry Potter and the Prisoner of Azkaban', 'J.K. Rowling', 530.00, 'https://covers.openlibrary.org/b/id/10521283-L.jpg', 'Fiction', 'Third book of Harry Potter series, the prisoner of Azkaban and magical journey continues.'),
(17, 'Harry Potter and the Goblet of Fire', 'J.K. Rowling', 550.00, 'https://covers.openlibrary.org/b/id/10521286-L.jpg', 'Fiction', 'Fourth book of Harry Potter series, Goblet of Fire and Triwizard Tournament adventure.'),
(18, 'The Hobbit', 'J.R.R. Tolkien', 450.00, 'https://covers.openlibrary.org/b/id/6979861-L.jpg', 'Fiction', 'Fantasy adventure novel The Hobbit by J.R.R. Tolkien introducing Middle-earth.'),
(19, 'The Lord of the Rings', 'J.R.R. Tolkien', 999.00, 'https://covers.openlibrary.org/b/id/8231856-L.jpg', 'Fiction', 'Epic fantasy series The Lord of the Rings by J.R.R. Tolkien.'),
(20, 'Marvel Comics Collection', 'Stan Lee', 699.00, 'https://covers.openlibrary.org/b/id/7884863-L.jpg', 'Comics', 'Marvel Comics superhero collection featuring iconic stories and characters.'),
(21, 'DC Comics Collection', 'Bob Kane', 720.00, 'https://covers.openlibrary.org/b/id/8228691-L.jpg', 'Comics', 'DC Comics superhero collection with classic stories and heroes.'),
(22, 'Avengers: Infinity War', 'Marvel Studios', 650.00, 'https://covers.openlibrary.org/b/id/8273475-L.jpg', 'Comics', 'Marvel Studios Avengers: Infinity War comic adaptation and story.'),
(23, 'Spider-Man: Into the Spider-Verse', 'Marvel', 580.00, 'https://covers.openlibrary.org/b/id/8228851-L.jpg', 'Comics', 'Animated movie adaptation Spider-Man: Into the Spider-Verse.'),
(24, 'Batman: The Killing Joke', 'Alan Moore', 600.00, 'https://covers.openlibrary.org/b/id/8091013-L.jpg', 'Comics', 'Batman graphic novel The Killing Joke by Alan Moore.'),
(25, 'Superman: Man of Steel', 'DC Comics', 620.00, 'https://covers.openlibrary.org/b/id/8118304-L.jpg', 'Comics', 'Superman: Man of Steel comic book collection.'),
(26, 'Fairy Tales for Kids', 'Hans Christian Andersen', 250.00, 'https://covers.openlibrary.org/b/id/8231773-L.jpg', 'Kids', 'Fairy tales for kids by Hans Christian Andersen.'),
(27, 'Grimm’s Fairy Tales', 'Brothers Grimm', 270.00, 'https://covers.openlibrary.org/b/id/8231777-L.jpg', 'Kids', 'Grimm’s fairy tales collection by Brothers Grimm.'),
(28, 'Panchatantra Stories', 'Vishnu Sharma', 199.00, 'https://covers.openlibrary.org/b/id/8231740-L.jpg', 'Kids', 'Panchatantra moral stories for children by Vishnu Sharma.'),
(29, 'Aesop’s Fables', 'Aesop', 220.00, 'https://covers.openlibrary.org/b/id/8231759-L.jpg', 'Kids', 'Aesop’s fables collection for children teaching moral lessons.'),
(30, 'Moral Stories for Kids', 'Anonymous', 180.00, 'https://covers.openlibrary.org/b/id/8231769-L.jpg', 'Kids', 'Moral stories for kids, anonymous collection.'),
(31, 'Space Exploration', 'Carl Sagan', 850.00, 'https://covers.openlibrary.org/b/id/8231785-L.jpg', 'Science', 'Space Exploration insights and scientific discoveries by Carl Sagan.'),
(32, 'Cosmos', 'Carl Sagan', 880.00, 'https://covers.openlibrary.org/b/id/8091343-L.jpg', 'Science', 'Cosmos by Carl Sagan explaining the universe and scientific phenomena.'),
(33, 'Brief History of Time', 'Stephen Hawking', 890.00, 'https://covers.openlibrary.org/b/id/240726-L.jpg', 'Science', 'Brief History of Time by Stephen Hawking explaining complex physics in simple terms.'),
(34, 'The Grand Design', 'Stephen Hawking', 870.00, 'https://covers.openlibrary.org/b/id/7115555-L.jpg', 'Science', 'The Grand Design by Stephen Hawking discussing universe and theoretical physics.'),
(35, 'Astrophysics for People in a Hurry', 'Neil deGrasse Tyson', 650.00, 'https://covers.openlibrary.org/b/id/8231795-L.jpg', 'Science', 'Astrophysics for People in a Hurry by Neil deGrasse Tyson.'),
(36, 'Rocket Science Made Easy', 'Ben Gilliland', 700.00, 'https://covers.openlibrary.org/b/id/8231801-L.jpg', 'Science', 'Rocket Science Made Easy by Ben Gilliland for beginners and enthusiasts.'),
(37, 'Computer Science Illuminated', 'Nell Dale', 720.00, 'https://covers.openlibrary.org/b/id/8231811-L.jpg', 'Technology', 'Computer Science Illuminated by Nell Dale, comprehensive guide to CS concepts.'),
(38, 'Learn C++ in 21 Days', 'Jesse Liberty', 580.00, 'https://covers.openlibrary.org/b/id/8231821-L.jpg', 'Technology', 'Learn C++ in 21 Days by Jesse Liberty, beginner friendly guide.'),
(39, 'JavaScript: The Good Parts', 'Douglas Crockford', 640.00, 'https://covers.openlibrary.org/b/id/8231831-L.jpg', 'Technology', 'JavaScript: The Good Parts by Douglas Crockford, best practices guide.'),
(40, 'HTML & CSS: Design and Build Websites', 'Jon Duckett', 600.00, 'https://covers.openlibrary.org/b/id/8231841-L.jpg', 'Technology', 'HTML & CSS: Design and Build Websites by Jon Duckett.'),
(41, 'The Very Hungry Caterpillar', 'Eric Carle', 220.00, 'https://covers.openlibrary.org/b/id/8232020-L.jpg', 'Kids', 'The Very Hungry Caterpillar by Eric Carle, children storybook.'),
(42, 'Charlie and the Chocolate Factory', 'Roald Dahl', 300.00, 'https://covers.openlibrary.org/b/id/8232030-L.jpg', 'Kids', 'Charlie and the Chocolate Factory by Roald Dahl, kids adventure story.'),
(43, 'The Cat in the Hat', 'Dr. Seuss', 250.00, 'https://covers.openlibrary.org/b/id/8232040-L.jpg', 'Kids', 'The Cat in the Hat by Dr. Seuss, fun children’s book.'),
(44, 'Goodnight Moon', 'Margaret Wise Brown', 240.00, 'https://covers.openlibrary.org/b/id/8232050-L.jpg', 'Kids', 'Goodnight Moon by Margaret Wise Brown, bedtime storybook for kids.'),
(45, 'Frozen Storybook Collection', 'Disney', 280.00, 'https://covers.openlibrary.org/b/id/8232060-L.jpg', 'Kids', 'Frozen Storybook Collection by Disney, kids storybook.'),
(46, 'Cinderella', 'Disney', 260.00, 'https://covers.openlibrary.org/b/id/8232070-L.jpg', 'Kids', 'Cinderella storybook by Disney.'),
(47, 'Rapunzel', 'Brothers Grimm', 270.00, 'https://covers.openlibrary.org/b/id/8232080-L.jpg', 'Kids', 'Rapunzel storybook by Brothers Grimm.'),
(48, 'Snow White and the Seven Dwarfs', 'Brothers Grimm', 275.00, 'https://covers.openlibrary.org/b/id/8232090-L.jpg', 'Kids', 'Snow White and the Seven Dwarfs storybook by Brothers Grimm.'),
(49, 'Sleeping Beauty', 'Charles Perrault', 280.00, 'https://covers.openlibrary.org/b/id/8232100-L.jpg', 'Kids', 'Sleeping Beauty storybook by Charles Perrault.'),
(50, 'Beauty and the Beast', 'Gabrielle-Suzanne Barbot', 285.00, 'https://covers.openlibrary.org/b/id/8232110-L.jpg', 'Kids', 'Beauty and the Beast storybook by Gabrielle-Suzanne Barbot.'),
(51, 'The Jungle Book', 'Rudyard Kipling', 320.00, 'https://covers.openlibrary.org/b/id/8232120-L.jpg', 'Kids', 'The Jungle Book by Rudyard Kipling, classic children story.'),
(52, 'Alice in Wonderland', 'Lewis Carroll', 330.00, 'https://covers.openlibrary.org/b/id/8232130-L.jpg', 'Kids', 'Alice in Wonderland by Lewis Carroll, fantasy storybook.'),
(53, 'Peter Pan', 'J. M. Barrie', 310.00, 'https://covers.openlibrary.org/b/id/8232140-L.jpg', 'Kids', 'Peter Pan by J. M. Barrie, adventure storybook.'),
(54, 'Pinocchio', 'Carlo Collodi', 295.00, 'https://covers.openlibrary.org/b/id/8232150-L.jpg', 'Kids', 'Pinocchio by Carlo Collodi, classic children tale.'),
(55, 'Toy Story Storybook', 'Disney Pixar', 300.00, 'https://covers.openlibrary.org/b/id/8232160-L.jpg', 'Kids', 'Toy Story Storybook by Disney Pixar, kids adventure.'),
(56, 'The Lion King Storybook', 'Disney', 310.00, 'https://covers.openlibrary.org/b/id/8232170-L.jpg', 'Kids', 'The Lion King Storybook by Disney, kids storybook.'),
(57, 'Finding Nemo Storybook', 'Disney Pixar', 305.00, 'https://covers.openlibrary.org/b/id/8232180-L.jpg', 'Kids', 'Finding Nemo Storybook by Disney Pixar, adventure story.'),
(58, 'Moana Storybook', 'Disney', 315.00, 'https://covers.openlibrary.org/b/id/8232190-L.jpg', 'Kids', 'Moana Storybook by Disney, kids adventure story.'),
(59, 'Coco Storybook', 'Disney Pixar', 320.00, 'https://covers.openlibrary.org/b/id/8232200-L.jpg', 'Kids', 'Coco Storybook by Disney Pixar, kids adventure.'),
(60, 'Inside Out Storybook', 'Disney Pixar', 325.00, 'https://covers.openlibrary.org/b/id/8232210-L.jpg', 'Kids', 'Inside Out Storybook by Disney Pixar, adventure story.'),
(61, 'Sherlock Holmes: A Study in Scarlet', 'Arthur Conan Doyle', 400.00, 'https://covers.openlibrary.org/b/id/8232220-L.jpg', 'Fiction', 'Sherlock Holmes: A Study in Scarlet by Arthur Conan Doyle.'),
(62, 'Sherlock Holmes: The Hound of the Baskervilles', 'Arthur Conan Doyle', 420.00, 'https://covers.openlibrary.org/b/id/8232230-L.jpg', 'Fiction', 'Sherlock Holmes: The Hound of the Baskervilles by Arthur Conan Doyle.'),
(63, 'Pride and Prejudice', 'Jane Austen', 380.00, 'https://covers.openlibrary.org/b/id/8232240-L.jpg', 'Fiction', 'Pride and Prejudice by Jane Austen, classic literature.'),
(64, 'Sense and Sensibility', 'Jane Austen', 370.00, 'https://covers.openlibrary.org/b/id/8232250-L.jpg', 'Fiction', 'Sense and Sensibility by Jane Austen, classic literature.'),
(65, 'Great Expectations', 'Charles Dickens', 390.00, 'https://covers.openlibrary.org/b/id/8232260-L.jpg', 'Fiction', 'Great Expectations by Charles Dickens, classic novel.'),
(66, 'Oliver Twist', 'Charles Dickens', 360.00, 'https://covers.openlibrary.org/b/id/8232270-L.jpg', 'Fiction', 'Oliver Twist by Charles Dickens, classic literature.'),
(67, 'War and Peace', 'Leo Tolstoy', 450.00, 'https://covers.openlibrary.org/b/id/8232280-L.jpg', 'Fiction', 'War and Peace by Leo Tolstoy, epic novel.'),
(68, 'Anna Karenina', 'Leo Tolstoy', 440.00, 'https://covers.openlibrary.org/b/id/8232290-L.jpg', 'Fiction', 'Anna Karenina by Leo Tolstoy, classic literature.'),
(69, 'The Brothers Karamazov', 'Fyodor Dostoevsky', 460.00, 'https://covers.openlibrary.org/b/id/8232300-L.jpg', 'Fiction', 'The Brothers Karamazov by Fyodor Dostoevsky, philosophical novel.'),
(70, 'Crime and Punishment', 'Fyodor Dostoevsky', 470.00, 'https://covers.openlibrary.org/b/id/8232310-L.jpg', 'Fiction', 'Crime and Punishment: Dostoevsky\'s psychological exploration of guilt and redemption.'),
(71, 'Meditations', 'Marcus Aurelius', 350.00, 'https://covers.openlibrary.org/b/id/8232320-L.jpg', 'Philosophy', 'Meditations: Marcus Aurelius\' reflections on life and stoicism.'),
(72, 'Beyond Good and Evil', 'Friedrich Nietzsche', 360.00, 'https://covers.openlibrary.org/b/id/8232330-L.jpg', 'Philosophy', 'Beyond Good and Evil: Friedrich Nietzsche\'s philosophical ideas explained.'),
(73, 'The Republic', 'Plato', 400.00, 'https://covers.openlibrary.org/b/id/8232340-L.jpg', 'Philosophy', 'The Republic: Plato\'s work on justice, society, and governance.'),
(74, 'Nicomachean Ethics', 'Aristotle', 420.00, 'https://covers.openlibrary.org/b/id/8232350-L.jpg', 'Philosophy', 'Nicomachean Ethics: Aristotle\'s philosophy on ethics and moral life.'),
(75, 'Thus Spoke Zarathustra', 'Friedrich Nietzsche', 410.00, 'https://covers.openlibrary.org/b/id/8232360-L.jpg', 'Philosophy', 'Thus Spoke Zarathustra: Nietzsche\'s philosophical novel exploring human values.'),
(76, 'On the Origin of Species', 'Charles Darwin', 500.00, 'https://covers.openlibrary.org/b/id/8232370-L.jpg', 'Science', 'On the Origin of Species: Charles Darwin\'s groundbreaking work on evolution.'),
(77, 'A Brief History of Time', 'Stephen Hawking', 520.00, 'https://covers.openlibrary.org/b/id/8232380-L.jpg', 'Science', 'A Brief History of Time: Stephen Hawking explains cosmology and physics.'),
(78, 'Cosmos', 'Carl Sagan', 530.00, 'https://covers.openlibrary.org/b/id/8232390-L.jpg', 'Science', 'Cosmos: Carl Sagan\'s scientific exploration of the universe.'),
(79, 'The Selfish Gene', 'Richard Dawkins', 540.00, 'https://covers.openlibrary.org/b/id/8232400-L.jpg', 'Science', 'The Selfish Gene: Richard Dawkins explains evolution and genetics.'),
(80, 'The Gene: An Intimate History', 'Siddhartha Mukherjee', 550.00, 'https://covers.openlibrary.org/b/id/8232410-L.jpg', 'Science', 'The Gene: An Intimate History - Siddhartha Mukherjee\'s guide to genetics.');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`) VALUES
(1, 'sanu', 'sanu@gmail.com', '123456', '2025-08-25 19:54:18'),
(2, 'abc', 'abc@gmail.com', '$2y$10$rzkJH9ZY5fizXWduuq9pN./5nHQcGuRazozy1qklRJLj0H08mRljK', '2025-08-25 23:30:26'),
(4, 'samu', 'samu@gmail.com', '$2y$10$HDfSkIaqwEeGJHBdIZapyeSpmML3a1X27b4vKSMI.0h0Z43SQ3YXm', '2025-08-25 23:34:25'),
(6, 'samruddhi', 'samruddhi@gmail.com', '$2y$10$vupeWvKphOZfKO7BvDw6bOvKvIfVJXhpYLkNFVxpqfpwRe6.5sKdy', '2025-08-26 03:13:58'),
(8, 'vedu', 'vedu@gmail.com', '$2y$10$3pkgsGf9nXJdVYa8SV2wLemavGquZfUf.CxD0lKqlZYjgU.yV.b2u', '2025-09-03 04:02:08'),
(11, 'sanika mulik', 'sanikamulik474@gmail.com', '$2y$10$qIIuA6iFNLrNWaJq7vP.TeRjIQRAk5Rp1ae5yws35JkrQNdlGs3Bu', '2025-09-04 02:30:52');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);
--
-- Database: `farmseed`
--
CREATE DATABASE IF NOT EXISTS `farmseed` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `farmseed`;

-- --------------------------------------------------------

--
-- Table structure for table `seeds`
--

CREATE TABLE `seeds` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seeds`
--

INSERT INTO `seeds` (`id`, `name`, `price`, `image`) VALUES
(1, 'Tomato Seeds', 120, 'images/tomato.jpg'),
(2, 'Onion Seeds', 150, 'images/onion.jpg'),
(3, 'Chilli Seeds', 180, 'images/chilli.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `seeds`
--
ALTER TABLE `seeds`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `seeds`
--
ALTER TABLE `seeds`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- Database: `farmtools`
--
CREATE DATABASE IF NOT EXISTS `farmtools` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `farmtools`;

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`) VALUES
(1, 'Admin', 'Admin123'),
(2, 'SHRADDHA', 'scrypt:32768:8:1$ZH7Ps44XYhypoXqb$67c062a28e31b62d2483b4037b06852f818f07bdde84afffcbb5483bba645443f01165b6fbcdef8d8f3ff17d1ffb6878c3\r\nc45b79acc91680b291e16655aa2b7f');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_email` varchar(100) DEFAULT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `image` varchar(100) DEFAULT NULL,
  `quantity` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `user_email`, `product_name`, `price`, `image`, `quantity`) VALUES
(20, 'tushar02@gmail.com', 'Water Pump', 8000, 'pump.jpg', 1),
(28, 'diya@gmail.com', 'Tractor Plough', 15000, 'plough.jpg', 1),
(32, 'shradhhap@gmail.com', 'Hand Cultivator', 1500, 'cultivator.jpg', 1),
(35, 'sam1@gmail.com', 'Water Pump', 8000, 'pump.jpg', 1),
(39, 'Bhushan@gmail.com', 'Hand Cultivator', 1500, 'cultivator.jpg', 1),
(41, 'ram@gmail.com', 'Water Pump', 8000, 'pump.jpg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `message` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `message`) VALUES
(1, 'Shraddha Parab', 'parabvishram766@gmail.com', 'mkjn'),
(2, 'Shraddha Parab', 'parabvishram766@gmail.com', 'lo');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_email` varchar(100) DEFAULT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `pincode` varchar(10) DEFAULT NULL,
  `total_price` int(11) DEFAULT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(30) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_email`, `customer_name`, `phone`, `address`, `city`, `pincode`, `total_price`, `order_date`, `status`) VALUES
(1, 'shraddha@gmail.com', 'shraddha', '8475795788', 'flt no 2 vengurla', 'sawantwadi', '416510', 15000, '2026-07-28 14:45:27', 'Delivered'),
(2, 'shraddha@gmail.com', 'shraddha', '9647852456', 'ftghfyffthty', 'Sawantwadi', '416510', 9500, '2026-07-29 15:47:00', 'Delivered'),
(3, 'shraddha123@gmail.com', 'Shraddha Parab', '5566798032', 'sdscfd', 'sawantwadi', '32453', 8000, '2026-07-31 07:01:11', 'Delivered'),
(4, 'sakshi@gmail.com', 'Sakshi naik', '8465893745', 'dubai', 'sawantwadi', '416510', 1500, '2026-08-03 05:15:54', 'Delivered'),
(5, 'sanika12@gmail.com', 'sanikamulik', '9884657387', 'talawade', 'sawantwadi', '213432', 16000, '2026-08-04 17:47:02', 'Pending'),
(6, 'bhavana12@gmail.com', 'bhavana parab', '3454657687', 'talawade', 'talawade', '324543', 8000, '2026-08-09 16:41:29', 'Pending'),
(7, 'bhavana12@gmail.com', 'bhavana parab', 'njkagfag', 'gfat', 'afdar', 'llkjhugvbn', 1500, '2026-08-09 16:43:12', 'Pending'),
(8, 'shraddha12@gmail.com', '43536', '2234', '23', '33', '33', 1500, '2026-08-10 07:17:46', 'Pending'),
(9, 'tushar02@gmail.com', 'tushar parab', '8465893745', 'talawadw', 'talawade', '232343', 8000, '2026-08-17 17:49:15', 'Pending'),
(10, 'tushar02@gmail.com', 'ee', 'ee', 'ee', 'e', 'e', 850, '2026-08-17 18:15:49', 'Delivered'),
(11, 'bhavesh@gmail.com', 'bhavesh parab', '3432556678889999900', 'vgftrdesdfc', 'sawantwadi', '234354', 8000, '2026-08-23 16:26:53', 'Delivered'),
(12, 'sarthak@gmail.com', 'sarthak naik', '5566798032', 'sawantwadi', 'sawantwadi', '232343', 15000, '2026-08-24 04:16:12', 'Pending'),
(13, 'tushar@gmail.com', 'Shraddha Parab', '9884657387', 'jkiuytrfgtredsssssss', 'sawantwadi', 'mkjnjkjkji', 8000, '2026-08-25 14:41:36', 'Pending'),
(14, 'shradhhap@gmail.com', 'fgtr', '9884657387', 'kiuj', 'sawantwadi', 'frdes', 54000, '2026-08-27 05:39:22', 'Delivered'),
(15, 'bhavesh1@gmail.com', 'bhavesh parab', '9884657387', 'fgtr', 'sawantwadi', 'hyuyt', 5000, '2026-08-29 15:15:18', 'Delivered'),
(16, 'bhavesh1@gmail.com', 'Shraddha Parab', '9884657387', 'f', 'f', 'f', 8000, '2026-08-29 15:34:01', 'Delivered'),
(17, 'Bhushan@gmail.com', 'Shraddha Parab', '9884657387', 'v', 'v', 'v', 8000, '2026-08-30 04:50:54', 'Delivered'),
(18, 'ram@gmail.com', 'Shraddha Parab', '9884657387', 'l', 'a', 'a', 8000, '2026-08-30 15:45:06', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(200) DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `description`, `image`, `stock`) VALUES
(1, 'Tractor Plough', 15000, 'Heavy duty plough for efficient farming.', 'plough.jpg', 50),
(2, 'Water Pump', 8000, 'Powerful irrigation water pump.', 'pump.jpg', 50),
(3, 'Hand Cultivator', 1500, 'Durable tool for soil cultivation.', 'cultivator.jpg', 50),
(4, 'Sprayer Machine', 5000, 'Agriculture pesticide spraying machine.', 'sprayer.jpg', 50),
(5, 'Seed Drill Machine', 22000, 'Precision seed drilling machine for uniform sowing.', 'seed_drill.jpg', 5),
(6, 'Rotavator', 45000, 'Heavy-duty rotavator for soil preparation.', 'rotavator.jpg', 30),
(7, 'Power Weeder', 18500, 'Efficient power weeder for removing unwanted weeds.', 'power_weeder.jpg', 20),
(8, 'Garden Hoe', 850, 'Strong steel hoe for gardening and farming.', 'garden_hoe.jpg', 32),
(9, 'Wheelbarrow', 6500, 'Heavy-duty wheelbarrow for transporting farm materials.', 'wheelbarrow.jpg', 41),
(10, 'Shovel', 950, 'Durable steel shovel for digging and lifting soil.', 'shovel.jpg', 32),
(11, 'Sickle', 450, 'Sharp sickle for harvesting crops and cutting grass.', 'sickle.jpg', 12),
(12, 'Pruning Shears', 750, 'High-quality pruning shears for trimming plants.', 'pruning_shears.jpg', 21),
(13, 'Electric Grass Cutter', 9800, 'Portable electric grass cutter for farms and gardens.', 'grass_cutter.jpg', 8),
(14, 'Chain Saw', 14500, 'Powerful chainsaw for cutting wood and branches.', 'chainsaw.jpg', 10),
(15, 'Mini Cultivator', 27000, 'Compact cultivator for small farms and gardens.', 'mini_cultivator.jpg', 19),
(16, 'Drip Irrigation Kit', 3500, 'Complete drip irrigation kit for water-efficient farming.', 'drip_irrigation.jpg', 24),
(17, 'Fertilizer Spreader', 7200, 'Manual fertilizer spreader for even distribution.', 'fertilizer_spreader.jpg', 26),
(18, 'Knapsack Sprayer', 2500, 'Portable backpack sprayer for pesticides and fertilizers.', 'knapsack_sprayer.jpg', 20),
(19, 'Soil Moisture Meter', 1800, 'Digital soil moisture meter for monitoring soil conditions.', 'soil_moisture_meter.jpg', 13),
(20, ' BLOWER - MISTBLOWER', 26990, 'The Mist Blower is a high-performance agricultural spraying machine designed for efficient application of pesticides, fertilizers, and chemicals. ', 'BLOWER - MISTBLOWER.jpg', 10),
(21, 'Wood chipper', 5499, 'A wood chipper is a mechanical device used to reduce tree limbs, branches, and trunks into small wood chips.', 'wood chipper.webp', 21);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`) VALUES
(24, 'tushar parab', 'tushar@gmail.com', 'scrypt:32768:8:1$tkZuLsTvtv6rjuPu$c98afaa2171ce8eae28db8f70f63b3a84475bd9af4d65cd407a4524ab05ec59533276feffdae3c21e45e072d7e8eaf184d93ab7124657147ac9a5dde9088cf34'),
(35, 'ram parab', 'ram@gmail.com', 'scrypt:32768:8:1$kqr05mur3kR7qNKN$3b6e374981f59844188057b164237a496f0bc2e6bbb41e4a7ec853b5ca8c500b72492f44a92aa3c54b8a5ccee6ac70b1abc6059e3d96e1dc6bf01b7e79b9b099');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;
--
-- Database: `farmtools_db`
--
CREATE DATABASE IF NOT EXISTS `farmtools_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `farmtools_db`;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'admin', 'admin123', '2025-09-20 11:05:07');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `message`, `created_at`) VALUES
(1, '678', 'shraddha@231gmail.com', 'vvvh', '2025-10-11 12:30:12'),
(2, 'shraddha parab', 'shraddha231@gmail.com', 'dfffgjh', '2025-10-11 12:30:35'),
(3, 'shraddha parab', 'shraddha231@gmail.com', 'hjhkj', '2025-10-12 20:49:29'),
(4, 'sakshi', 'sakshinaik@gmail.com', 'fgtreshjlkvdstl', '2025-10-13 14:54:41');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `status` enum('pending','completed','cancelled') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `total`, `status`, `created_at`) VALUES
(1, 1, 2850.00, '', '2025-09-20 10:35:30'),
(2, 1, 3900.00, '', '2025-09-20 10:45:18'),
(3, 1, 2400.00, 'pending', '2025-09-20 13:16:06'),
(5, 4, 500.00, 'pending', '2025-10-11 06:30:01'),
(6, 4, 500.00, '', '2025-10-11 06:30:42'),
(7, 4, 1200.00, '', '2025-10-11 06:59:15'),
(17, 8, 1600.00, '', '2025-10-13 08:57:12'),
(18, 8, 3550.00, '', '2025-10-13 08:57:37'),
(19, 8, 500.00, '', '2025-10-13 08:57:41'),
(20, 8, 300.00, '', '2025-10-13 08:57:46'),
(21, 8, 7000.00, '', '2025-10-13 08:57:51'),
(22, 9, 1600.00, 'pending', '2025-10-13 09:25:08'),
(23, 9, 800.00, '', '2025-10-13 09:25:20'),
(24, 9, 800.00, '', '2025-10-13 09:25:43'),
(25, 8, 3200.00, 'pending', '2025-10-13 10:20:18'),
(26, 8, 1100.00, 'pending', '2025-10-13 10:21:20'),
(27, 15, 300.00, 'pending', '2025-10-13 10:58:25'),
(28, 16, 300.00, 'pending', '2025-10-26 07:40:17'),
(29, 17, 1300.00, 'pending', '2026-05-08 07:46:13'),
(30, 17, 1400.00, '', '2026-05-08 07:52:01');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 1, 1, 1200.00),
(2, 1, 2, 1, 350.00),
(3, 1, 3, 1, 500.00),
(4, 1, 4, 1, 800.00),
(5, 2, 3, 3, 500.00),
(6, 2, 1, 2, 1200.00),
(7, 3, 1, 2, 1200.00),
(10, 5, 3, 1, 500.00),
(11, 6, 3, 1, 500.00),
(12, 7, 1, 1, 1200.00),
(28, 17, 4, 2, 800.00),
(29, 18, 4, 4, 800.00),
(30, 18, 2, 1, 350.00),
(31, 19, 3, 1, 500.00),
(32, 20, 5, 1, 300.00),
(33, 21, 6, 1, 7000.00),
(34, 22, 4, 2, 800.00),
(35, 23, 4, 1, 800.00),
(36, 24, 4, 1, 800.00),
(37, 25, 4, 4, 800.00),
(38, 26, 4, 1, 800.00),
(39, 26, 5, 1, 300.00),
(40, 27, 5, 1, 300.00),
(41, 28, 5, 1, 300.00),
(42, 29, 4, 1, 800.00),
(43, 29, 3, 1, 500.00),
(44, 30, 5, 2, 300.00),
(45, 30, 4, 1, 800.00);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `stock` int(11) DEFAULT 0,
  `image2` varchar(255) DEFAULT NULL,
  `image3` varchar(255) DEFAULT NULL,
  `image4` varchar(255) DEFAULT NULL,
  `image5` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `image`, `stock`, `image2`, `image3`, `image4`, `image5`) VALUES
(1, 'Hand Tiller', 'Manual tool for loosening soil in small gardens.', 1200.00, '1759077427_1.jpg', 10, NULL, NULL, NULL, NULL),
(2, 'Watering Can', 'Lightweight watering can with 5L capacity.', 350.00, '1759077404_2.jpg', 25, NULL, NULL, NULL, NULL),
(3, 'Hoe', 'Durable steel hoe for tilling soil.', 500.00, '1759077386_3.jpg', 15, NULL, NULL, NULL, NULL),
(4, 'Pruning Shears', 'Sharp pruners for trimming plants.', 800.00, '1759077347_4.jpg', 20, NULL, NULL, NULL, NULL),
(5, 'sickle', 'sickle is a hand-held agricultural tool with a curved blade used for harvesting crops like grain or cutting grass', 300.00, 'depositphotos_144456203-stock-photo-sickle-and-ears-on-the.jpg', 0, NULL, NULL, NULL, NULL),
(6, 'cultivator', 'A cultivator is an agricultural tool or machine that prepares soil for planting by loosening, aerating, and breaking up soil clumps. ', 7000.00, 'Cultivator_799x618.webp', 0, NULL, NULL, NULL, NULL),
(7, 'panga', 'The panga or machete is sword-like tool that has a broad blade with one or two cutting edges and has a small handle.', 5000.00, 'PANGA1.jpg', 0, NULL, NULL, NULL, NULL),
(8, 'Axe', 'An axe is a tool with a heavy metal blade attached to a long handle, used for chopping and splitting wood. ', 3000.00, 'Ax.webp', 0, NULL, NULL, NULL, NULL),
(9, 'pick mattock', 'A pick mattock is a versatile hand tool with a long handle and a heavy, dual-ended head, designed for breaking up hard soil, digging, and chopping. ', 4000.00, 'download (1).jpg', 0, NULL, NULL, NULL, NULL),
(10, 'Auger', 'An auger is a tool used to bore holes efficiently and effectively.', 9000.00, 'download (1).png', 0, NULL, NULL, NULL, NULL),
(11, 'sprayer', 'A hand-operated agricultural sprayer is a manual hand-compression sprayer that consists of a tank for holding a liquid insecticide formulation, which can be pressurized by means of a hand pump attached. ', 7000.00, 'download (2).jpg', 0, NULL, NULL, NULL, NULL),
(13, 'Brush cutter', 'Brush cutters are essential agricultural tools that farmers rely on to easily cut and clear weeds, brush, and unwanted plants from their farmlands. Available in both manual and mechanised versions, mechanised brush cutters usually come with powerful engines ranging from 25cc to 40cc for two-stroke and up to 70cc for four-stroke engines.', 25000.00, '1i8Bv26TH5.jpg', 0, NULL, NULL, NULL, NULL),
(14, 'Reapers', 'Reapers are powerful farm equipment essential for efficient crop harvesting. These machines come with a built-in cutting mechanism that carefully removes stalks from grains at the right height. Some advanced reapers even cut the stalks into sheaves, making it easier for farmers to handle the harvest. Whether you’re using simple manual reapers, animal-drawn models, or self-propelled versions, they all play a crucial role in modern farming.', 55000.00, 'reaper-agriculture-500x500.webp', 0, NULL, NULL, NULL, NULL),
(15, 'Seeder', 'A seeder is an agricultural implement that sows seeds into the soil. Modern machinery like the Super Seeder combines tilling, seed sowing, and bed-covering into a single pass. ', 89000.00, 'super_seeder_large_b00872fc7e3bb4589abe2574e2b636e1033834e0.avif', 0, NULL, NULL, NULL, NULL),
(16, 'Baler ', 'A baler machine is an industrial or agricultural device designed to compress loose, bulky materials into dense, manageable blocks (bales). It significantly reduces storage footprint, minimizes transportation costs, and simplifies recycling and waste management.', 90000.00, 'download.jpg', 0, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'sakshi', 's@gmail.com', '$2y$10$MwOJ839O/0aLT6.25TjiiOwlTSZIcBbB5lPf92SadRoH8rwvfv0FO', 'user', '2025-09-20 11:10:04'),
(4, 'sanika mulik', 'sanika41@gmail.com', '$2y$10$Js.PH/qHenyNpfmZeA22hemXDscacBO8F7qOkxMBUhL/iQwyb0Z5m', 'user', '2025-10-11 06:29:09'),
(8, 'shraddha', 'shraddha@gmail.com', '$2y$10$8fxP4VLx4oJ/gwgRVRitJe8.xgmFF5rWMoXiYHNcWwVCPOrg8IJkO', 'user', '2025-10-13 08:56:30'),
(9, 'sakshi', 'sakshi@gmail.com', '$2y$10$an7Y/IpIOtztYQs.Sxyh0edXiNqUv/h0VRtIFvvnmYSajy7pb48wm', 'user', '2025-10-13 09:23:47'),
(13, 'sarthak', 'sarthak@gmail.com', '$2y$10$8pl90xEwGirdwFHMGxHQs.Sl175WJGHMCOtG3IR2kZZ7PY2Ze.XtO', 'user', '2025-10-13 10:39:09'),
(14, 'jay', 'jay@gmail.com', '$2y$10$D0KKQXDshb9ptBSiVmiEseUBtZocU6f76qMf9oSNxcQZ9uTR8Gifu', 'user', '2025-10-13 10:44:37'),
(15, 'raj', 'raj@gmail.com', '$2y$10$e7BDC4psA9aizmI2htXF7u5W7RkQw/3cjoli.dz5g7PGUR6TwuFYC', 'user', '2025-10-13 10:57:54'),
(16, 'bhavesh para', 'bhaves@gmail.com', '$2y$10$KaP.HXXtdwJ8K2rHoHBKb.QhmiZ4UmgUhbp13ZvLJ4UmUFBK94hFi', 'user', '2025-10-26 07:39:29'),
(17, 'durva ', 'durva23@gmail.com', '$2y$10$nMFW9b/.cBZS.QAe5hpf3ejckEmzhvGu0cIdkJTTCipgViDvOEg5K', 'user', '2026-05-08 07:44:46'),
(18, 'shraddha', 'k@gmail.com', '$2y$10$IXMhEgtBUuW8ItE7TEYOVuramt4JxPkqGySR5W8Dn1FBlUgNtH7Ki', 'user', '2026-05-19 12:27:05'),
(19, 'Shraddha Parab', 'parabvishram766@gmail.com', '$2y$10$a/1jLQVU9YBef/s.whHxmuXMVCU0OrALIdoc9Afmx7WXsZi9rsLYe', 'user', '2026-07-31 04:45:37');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
--
-- Database: `flower_database`
--
CREATE DATABASE IF NOT EXISTS `flower_database` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `flower_database`;

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `pid` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` int(100) NOT NULL,
  `quantity` int(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `pid`, `name`, `price`, `quantity`, `image`) VALUES
(129, 14, 16, 'lavendor rose', 13, 1, 'lavendor rose.jpg'),
(131, 14, 15, 'cottage rose', 15, 1, 'cottage rose.jpg'),
(133, 15, 15, 'cottage rose', 15, 1, 'cottage rose.jpg'),
(134, 15, 16, 'lavendor rose', 13, 3, 'lavendor rose.jpg'),
(137, 16, 21, 'Lotus', 500, 1, 'download (3).jpg'),
(139, 18, 21, 'Lotus', 500, 69, 'download (3).jpg');

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `number` varchar(12) NOT NULL,
  `message` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `message`
--

INSERT INTO `message` (`id`, `user_id`, `name`, `email`, `number`, `message`) VALUES
(13, 14, 'shaikh anas', 'shaikh@gmail.com', '0987654321', 'hi, how are you?'),
(14, 16, 'shraddha parab', 'shraddha231@gmail.com', '7066230376', 'huiuiuioioirres'),
(15, 18, 'sakshi naik', 's@gmail.com', '07066230376', 'good');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `number` varchar(12) NOT NULL,
  `email` varchar(100) NOT NULL,
  `method` varchar(50) NOT NULL,
  `address` varchar(500) NOT NULL,
  `total_products` varchar(1000) NOT NULL,
  `total_price` int(100) NOT NULL,
  `placed_on` varchar(50) NOT NULL,
  `payment_status` varchar(20) NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `name`, `number`, `email`, `method`, `address`, `total_products`, `total_price`, `placed_on`, `payment_status`) VALUES
(17, 14, 'shaikh anas', '0987654321', 'shaikh@gmail.com', 'credit card', 'flat no. 321, jogeshwari, mumbai, india - 654321', ', cottage rose (3) , pink bouquet (1) , yellow queen rose (1) ', 80, '11-Mar-2022', 'completed'),
(18, 14, 'shaikh anas', '1234567899', 'shaikh@gmail.com', 'paypal', 'flat no. 321, jogeshwari, mumbai, india - 654321', ', yellow queen rose (1) , pink rose (2) ', 40, '11-Mar-2022', 'completed'),
(19, 16, 'shraddha parab', '7066230376', 'shraddha@gmail.com', 'cash on delivery', 'TALAWADE', ', yellow tulipa (1) , lavendor rose (0) ', 14, '13-Oct-2025', 'completed'),
(20, 18, 'sakshi naik', '7066230376', 's@gmail.com', 'cash on delivery', 'sawantwadi', ', lavendor rose (1) ', 50, '13-Oct-2025', 'completed'),
(21, 20, 'sakshi naik', '7066230376', 's@gmail.com', 'cash on delivery', 'sawantwadi', ', Lotus (1) ', 500, '13-Oct-2025', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `details` varchar(500) NOT NULL,
  `price` int(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `details`, `price`, `image`) VALUES
(15, 'cottage rose', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Eaque error earum quasi facere optio tenetur.', 100, 'cottage rose.jpg'),
(16, 'lavendor rose', 'Lorem ipsum dolor sit, amet consectetur adipisicing elit. Rem, nobis tenetur voluptatibus officiis odit minus fugit dolore accusantium fuga ipsa!', 50, 'lavendor rose.jpg'),
(17, 'yellow tulipa', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Eaque error earum quasi facere optio tenetur.', 80, 'yellow tulipa.jpg'),
(19, 'pink bouquet', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Eaque error earum quasi facere optio tenetur.', 150, 'pink bouquet.jpg'),
(21, 'Lotus', 'The lotus is a perennial aquatic plant that grows in muddy water, with large, bowl-shaped flowers in shades of pink, white, or yellow', 500, 'download (3).jpg'),
(22, 'red tuple', 'A tuple is an ordered, immutable collection of elements, typically used to store a fixed group of related data', 700, 'download (4).jpg');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `user_type` varchar(20) NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `user_type`) VALUES
(14, 'user A', 'user01@gmail.com', '698d51a19d8a121ce581499d7b701668', 'user'),
(15, 'user B', 'user02@gmail.com', '698d51a19d8a121ce581499d7b701668', 'user'),
(16, 'shraddha parab', 'shraddha@gmail.com', '827ccb0eea8a706c4c34a16891f84e7b', 'user'),
(17, '', 'admin', 'c93ccd78b2076528346216b3b2f701e6', 'admin'),
(18, 'shraddha', 's@gmail.com', '827ccb0eea8a706c4c34a16891f84e7b', 'user'),
(19, 'krishna', 'k@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 'user'),
(20, 'sakshi ', 'sakshinaik@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 'user');

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `pid` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` int(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`id`, `user_id`, `pid`, `name`, `price`, `image`) VALUES
(60, 14, 19, 'pink bouquet', 15, 'pink bouquet.jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `message`
--
ALTER TABLE `message`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=142;

--
-- AUTO_INCREMENT for table `message`
--
ALTER TABLE `message`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;
--
-- Database: `maharashtra_tourism`
--
CREATE DATABASE IF NOT EXISTS `maharashtra_tourism` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `maharashtra_tourism`;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'admin', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `destination` varchar(100) DEFAULT NULL,
  `booking_date` date DEFAULT NULL,
  `persons` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `name`, `email`, `phone`, `destination`, `booking_date`, `persons`) VALUES
(1, 'Shraddha Parab', 'parabvishram766@gmail.com', '5566798032', 'dnnkvdlvn', '2026-06-16', -3);

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `destinations`
--

CREATE TABLE `destinations` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `location` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `destinations`
--

INSERT INTO `destinations` (`id`, `name`, `location`, `description`, `image`, `category`) VALUES
(1, 'Malabar Hill', 'Mumbai', 'Famous hill and scenic viewpoint in Mumbai', 'malabar_hill.jpg', 'Hill'),
(2, 'Zenith Waterfall', 'Khopoli', 'Beautiful monsoon waterfall', 'zenith_waterfall.jpg', 'Waterfall'),
(3, 'Yenna Waterfall', 'Mahabaleshwar', 'Popular waterfall near Mahabaleshwar', 'Yenna Waterfall.jpg', 'Waterfall'),
(4, 'Devkund Waterfall', 'Raigad', 'Hidden natural waterfall trek destination', 'devkund_waterfall.jpg', 'Waterfall'),
(5, 'Amboli Waterfall', 'Sindhudurg', 'Scenic waterfall in Amboli Ghat', 'amboli_waterfall.jpg', 'Waterfall'),
(6, 'Dhuandhar Waterfall', 'Maharashtra', 'Popular tourist waterfall', 'dhuandhar_waterfall.jpg', 'Waterfall'),
(7, 'Shri Bhimashankar Temple', 'Pune', 'One of the 12 Jyotirlingas', 'Shri Bhimashankar Temple', 'Temple'),
(8, 'Shirdi Sai Baba Temple', 'Shirdi', 'Famous pilgrimage site', 'Shirdi Sai Baba Temple.jpg', 'Temple'),
(9, 'Ballaleshwar Temple', 'Pali', 'Ashtavinayak Ganpati Temple', 'ballaleshwar.jpg', 'Temple'),
(10, 'Anganewadi Temple', 'Sindhudurg', 'Famous Bharadi Devi Temple', 'anganewadi.jpg', 'Temple'),
(11, 'Grishneshwar Temple', 'Aurangabad', 'Jyotirlinga Temple', 'grishneshwar.jpg', 'Temple'),
(12, 'Jyotiba Temple', 'Kolhapur', 'Popular hill temple', 'jyotiba.jpg', 'Temple'),
(13, 'Mahalaxmi Temple', 'Kolhapur', 'Ancient temple dedicated to Mahalaxmi', 'mahalaxmi.jpg', 'Temple'),
(14, 'Trimbakeshwar Temple', 'Nashik', 'One of the 12 Jyotirlingas', 'trimbakeshwar.jpg', 'Temple'),
(15, 'Rameshwar Temple', 'Maharashtra', 'Ancient Hindu temple', 'rameshwar.jpg', 'Temple'),
(16, 'Alibaug Beach', 'Raigad', 'Popular beach destination', 'alibaug.jpg', 'Beach'),
(17, 'Colaba Beach', 'Mumbai', 'Tourist attraction near Colaba', 'colaba.jpg', 'Beach'),
(18, 'Malvan Beach', 'Sindhudurg', 'Beautiful Konkan beach', 'malvan.jpg', 'Beach'),
(19, 'Marine Drive', 'Mumbai', 'Queen Necklace of Mumbai', 'marine_drive.jpg', 'Beach'),
(20, 'Tarkarli Beach', 'Sindhudurg', 'Known for water sports', 'tarkarli.jpg', 'Beach'),
(21, 'Thakarwadi Tribal Museum', 'Maharashtra', 'Tribal culture museum', 'thakarwadi.jpg', 'Museum'),
(22, 'Shivaji Museum', 'Satara', 'Museum dedicated to Chhatrapati Shivaji Maharaj', 'shivaji_museum.jpg', 'Museum'),
(23, 'Karmarkar Museum', 'Raigad', 'Famous sculpture museum', 'karmarkar.jpg', 'Museum'),
(24, 'Aga Khan Palace', 'Pune', 'Historical palace and museum', 'aga_khan.jpg', 'Place'),
(25, 'Ajanta Caves', 'Aurangabad', 'UNESCO World Heritage Site', 'ajanta.jpg', 'Place'),
(26, 'Gateway of India', 'Mumbai', 'Iconic monument of Mumbai', 'gateway-india.jpg', 'Place'),
(27, 'Godavari Ghats', 'Nashik', 'Holy river ghats', 'godavari_ghats.jpg', 'Place'),
(28, 'Haji Ali Dargah', 'Mumbai', 'Famous Islamic shrine', 'haji_ali.jpg', 'Place'),
(29, 'Lavasa', 'Pune', 'Planned hill city', 'lavasa.jpg', 'Place'),
(30, 'Lonavala', 'Pune', 'Popular hill station', 'lonavala.jpg', 'Place'),
(31, 'Mahabaleshwar', 'Satara', 'Famous hill station', 'mahabaleshwar.jpg', 'Place'),
(32, 'Mhaismal', 'Aurangabad', 'Hill station near Aurangabad', 'mhaismal.jpg', 'Place'),
(33, 'Sula Vineyards', 'Nashik', 'Popular wine tourism destination', 'sula.jpg', 'Place'),
(34, 'Taj Mahal Palace', 'Mumbai', 'Historic luxury hotel', 'taj_palace.jpg', 'Place'),
(35, 'Daulatabad Fort', 'Aurangabad', 'Historic hill fort', 'daulatabad.jpg', 'Fort'),
(36, 'Elephanta Caves', 'Mumbai', 'UNESCO cave temples', 'elephanta.jpg', 'Fort'),
(37, 'Ellora Caves', 'Aurangabad', 'Ancient rock-cut caves', 'ellora.jpg', 'Fort'),
(38, 'Karnala Fort', 'Raigad', 'Trekking fort destination', 'karnala.jpg', 'Fort'),
(39, 'Karla Bhaja Caves', 'Lonavala', 'Ancient Buddhist caves', 'karla_bhaja.jpg', 'Fort'),
(40, 'Khandala Fort', 'Khandala', 'Historical fort area', 'khandala_fort.jpg', 'Fort'),
(41, 'Kolaba Fort', 'Alibaug', 'Sea fort in Alibaug', 'kolaba_fort.jpg', 'Fort'),
(42, 'Murud Janjira Fort', 'Raigad', 'Famous sea fort', 'murud_janjira.jpg', 'Fort'),
(43, 'Naldurg Fort', 'Osmanabad', 'Massive medieval fort', 'naldurg.jpg', 'Fort'),
(44, 'Pratapgad Fort', 'Satara', 'Historic Maratha fort', 'pratapgad.jpg', 'Fort'),
(45, 'Raigad Fort', 'Raigad', 'Capital fort of Shivaji Maharaj', 'raigad.jpg', 'Fort'),
(46, 'Sindhudurg Fort', 'Sindhudurg', 'Sea fort built by Shivaji Maharaj', 'sindhudurg.jpg', 'Fort'),
(47, 'Sion Fort', 'Mumbai', 'Historic fort in Mumbai', 'sion_fort.jpg', 'Fort'),
(48, 'Pawna Dam', 'Pune', 'Popular camping destination', 'pawna.jpg', 'Dam'),
(49, 'Mulshi Dam', 'Pune', 'Scenic dam and lake', 'mulshi.jpg', 'Dam'),
(50, 'Dhom Dam', 'Satara', 'Famous reservoir and boating spot', 'dhom_dam.jpg', 'Dam'),
(51, 'Gautala Wildlife Sanctuary', 'Chhatrapati Sambhajinagar', 'Protected wildlife area', 'gautala.jpg', 'Zoo'),
(52, 'Karnala Bird Sanctuary', 'Raigad', 'Famous bird sanctuary', 'karnala_bird.jpg', 'Zoo'),
(53, 'Koyna Wildlife Sanctuary', 'Satara', 'UNESCO World Heritage Site', 'koyna.jpg', 'Zoo'),
(54, 'Nagzira Wildlife Sanctuary', 'Gondia', 'Tiger reserve and sanctuary', 'nagzira.jpg', 'Zoo'),
(55, 'Radhanagari Wildlife Sanctuary', 'Kolhapur', 'Wildlife conservation area', 'radhanagari.jpg', 'Zoo'),
(56, 'Tadoba National Park', 'Chandrapur', 'Famous tiger reserve', 'tadoba.jpg', 'Zoo'),
(57, 'Rajiv Gandhi Zoological Park', 'Pune', 'Popular zoo and wildlife park', 'rajiv_gandhi_zoo.jpg', 'Zoo'),
(58, 'Sanjay Gandhi National Park', 'Mumbai', 'Large protected urban national park', 'sanjay_gandhi.jpg', 'Zoo'),
(101, 'Naldurg Fort', 'Osmanabad', 'Massive medieval fort', 'naldurg.jpg', 'Fort'),
(102, 'Pratapgad Fort', 'Satara', 'Historic Maratha fort', 'pratapgad.jpg', 'Fort'),
(103, 'Raigad Fort', 'Raigad', 'Capital fort of Shivaji Maharaj', 'raigad.jpg', 'Fort'),
(104, 'Sindhudurg Fort', 'Sindhudurg', 'Sea fort built by Shivaji Maharaj', 'sindhudurg.jpg', 'Fort'),
(106, 'Pawna Dam', 'Pune', 'Popular camping destination', 'pawna.jpg', 'Dam'),
(107, 'Mulshi Dam', 'Pune', 'Scenic dam and lake', 'mulshi.jpg', 'Dam'),
(108, 'Dhom Dam', 'Satara', 'Famous reservoir and boating spot', 'dhom_dam.jpg', 'Dam'),
(109, 'Gautala Wildlife Sanctuary', 'Chhatrapati Sambhajinagar', 'Protected wildlife area', 'gautala.jpg', 'Zoo'),
(110, 'Karnala Bird Sanctuary', 'Raigad', 'Famous bird sanctuary', 'karnala_bird.jpg', 'Zoo'),
(111, 'Koyna Wildlife Sanctuary', 'Satara', 'UNESCO World Heritage Site', 'koyna.jpg', 'Zoo'),
(112, 'Nagzira Wildlife Sanctuary', 'Gondia', 'Tiger reserve and sanctuary', 'nagzira.jpg', 'Zoo'),
(113, 'Radhanagari Wildlife Sanctuary', 'Kolhapur', 'Wildlife conservation area', 'radhanagari.jpg', 'Zoo'),
(114, 'Tadoba National Park', 'Chandrapur', 'Famous tiger reserve', 'tadoba.jpg', 'Zoo'),
(115, 'Rajiv Gandhi Zoological Park', 'Pune', 'Popular zoo and wildlife park', 'rajiv_gandhi_zoo.jpg', 'Zoo');

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `title` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `destinations`
--
ALTER TABLE `destinations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `destinations`
--
ALTER TABLE `destinations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=117;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data for table `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"farmtools\",\"table\":\"admins\"},{\"db\":\"farmtools\",\"table\":\"users\"},{\"db\":\"maharashtra_tourism\",\"table\":\"destinations\"},{\"db\":\"maharashtra_tourism\",\"table\":\"admin\"},{\"db\":\"maharashtra_tourism\",\"table\":\"bookings\"},{\"db\":\"maharashtra_tourism\",\"table\":\"gallery\"},{\"db\":\"maharashtra_tourism\",\"table\":\"contact\"},{\"db\":\"farmtools_db\",\"table\":\"products\"},{\"db\":\"farmtools_db\",\"table\":\"order_items\"},{\"db\":\"farmtools_db\",\"table\":\"orders\"}]');

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2026-07-31 06:54:41', '{\"Console\\/Mode\":\"collapse\",\"lang\":\"en_GB\"}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
