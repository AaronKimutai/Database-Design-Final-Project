-- An SQL query to create a database for a library management system
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;


-- An sql query to create table for Authors
CREATE TABLE IF NOT EXISTS Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL
);


-- An sql query to create table for Books
CREATE TABLE IF NOT EXISTS Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    AuthorID INT NOT NULL,
    ISBN VARCHAR(20) UNIQUE NOT NULL,
    PublishedYear SMALLINT,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

-- An sql query to create table for Members
CREATE TABLE IF NOT EXISTS Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15)
);

-- An sql query to create table for Borrowing Records
CREATE TABLE IF NOT EXISTS BorrowingRecords (
    RecordID INT AUTO_INCREMENT PRIMARY KEY,
    BookID INT NOT NULL,
    MemberID INT NOT NULL,
    BorrowDate DATE NOT NULL,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

-- An sql query to insert sample data into Authors table
INSERT INTO Authors (FirstName, LastName) VALUES
('George', 'Orwell'),
('Jane', 'Austen'),
('Mark', 'Twain'),
('Jack', 'London'),
('Morgan', 'Freeman');

-- An sql query to insert sample data into Books table
INSERT INTO Books (Title, AuthorID, ISBN, PublishedYear) VALUES
('1984', 1, '978-0451524935', 1949),
('Pride and Prejudice', 2, '978-1503290563', 1813),
('The Adventures of Tom Sawyer', 3, '978-0486400778', 1876),
('The Call of the Wild', 4, '978-1505296774', 1903),
('The Shawshank Redemption', 5, '978-0812987132', 1994);

-- An sql query to insert sample data into Members table
INSERT INTO Members (FirstName, LastName, Email, Phone) VALUES
('John', 'Doe', 'johndoe@gmail.com', '+255-456-7890'),
('Jane', 'Smith', 'jane24@gmail.com', '+234-567-8901'),
('Emily', 'Johnson', 'emijohnson@yahoo.com', '+264-456-7890'),
('Michael', 'Brown', 'michael@gmail.com', '+255-123-4567'),
('Sarah', 'Davis', 'sadavis@yahoo.com', '+234-987-6543');

-- An sql query to insert sample data into BorrowingRecords table
INSERT INTO BorrowingRecords (BookID, MemberID, BorrowDate, ReturnDate) VALUES
(1, 1, '2023-10-01', '2023-10-15'),
(2, 2, '2023-10-05', NULL), -- Not yet returned
(3, 3, '2023-10-10', '2023-10-20'),
(4, 4, '2023-10-12', NULL), -- Not yet returned
(5, 5, '2023-10-15', '2023-10-25');
