CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    is_available BOOLEAN DEFAULT TRUE
);

CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    registration_date DATE
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    issue_date DATE,
    return_date DATE NULL,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);


INSERT INTO Books (title, author, category, quantity) VALUES 
('The Alchemist', 'Paulo Coelho', 'Fiction', 5),
('MySQL for Beginners', 'John Doe', 'Education', 3);

INSERT INTO Members (name, registration_date) VALUES 
('Rahul Sharma', '2023-01-15'),
('Priya Singh', '2023-03-20');

INSERT INTO Transactions (book_id, member_id, issue_date, return_date)
VALUES (1, 1, '2025-10-28', NULL);


select*from Books;
select*from Members;
select*from Transactions;

------Queries start here-----------
Q.1 select RAHUL SHARMA name from members table? 
SELECT * FROM Members
WHERE name = 'Rahul Sharma';

Q.2 select detail info.from members table using ID-1 ? 
SELECT * FROM Members
WHERE Member_id = 1;

Q.2 select Name and Registration_date from members table Where ID-1? 
SELECT name, registration_date
FROM Members
WHERE member_id = 1;

Q.3 joins tables(books & members) how to find which member issue which books and which date? 
SELECT M.name, B.title, T.issue_date
FROM Members M
JOIN Transactions T ON M.member_id = T.member_id
JOIN Books B ON T.book_id = B.book_id;

४. पुस्तक परत आल्यावर काय करायचे?
पुस्तक परत आल्यावर तुम्ही INSERT नाही, तर UPDATE क्वेरी वापराल, ज्यामुळे जुन्या ट्रान्झॅक्शन रेकॉर्डमध्ये परत आल्याची तारीख (return_date) भरली जाईल:
UPDATE Transactions
SET return_date = CURRENT_DATE()
WHERE transaction_id = 1; -- योग्य ट्रान्झॅक्शन आयडी वापरा
