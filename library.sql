-- Create the database
CREATE DATABASE librarydb;


-- 1. Authors table
CREATE TABLE authors (
    authorId INT auto_increment PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    bio VARCHAR(100)
);

-- 2. Publishers table
CREATE TABLE publishers (
    publisherId INT auto_increment PRIMARY KEY,
    publisherName VARCHAR(50) NOT NULL,
    address VARCHAR(100),
    contactInfo VARCHAR(50)  
);

-- 3. Categories table
CREATE TABLE categories (
    categoryId INT auto_increment PRIMARY KEY,
    categoryName VARCHAR(50) NOT NULL,
    description VARCHAR(150)
);

-- 4. Books table (child table referencing the above)
CREATE TABLE books (
    bookId INT auto_increment PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    authorId INT,
    publisherId INT,
    categoryId INT,
    isbn VARCHAR(20) NOT NULL,  
    edition INT,
    year INT,  
    copies INT,
    CONSTRAINT fk_author FOREIGN KEY (authorId) REFERENCES authors(authorId),
    CONSTRAINT fk_publisher FOREIGN KEY (publisherId) REFERENCES publishers(publisherId),
    CONSTRAINT fk_category FOREIGN KEY (categoryId) REFERENCES categories(categoryId)
);

-- a table for users 
CREATE TABLE users (
    userId INT AUTO_INCREMENT PRIMARY KEY,
    fullName VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- a table for borrowed books
CREATE TABLE borrow_records (
    borrowId INT AUTO_INCREMENT PRIMARY KEY,
    bookId INT NOT NULL,
    userId INT NOT NULL,
    borrowDate DATE NOT NULL,
    dueDate DATE NOT NULL,
    returnDate DATE,
    FOREIGN KEY (bookId) REFERENCES books(bookId),
    FOREIGN KEY (userId) REFERENCES users(userId)
);

