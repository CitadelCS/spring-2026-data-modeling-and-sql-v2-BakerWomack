INSERT INTO Library.PUBLISHER (Name, Address, Phone) VALUES
('Name1', '1 Address 1', '123-123-1234'),
('Name2', '2 Address 2', '123-123-1234'),
('Name3', '3 Address 3', '123-123-1234');

INSERT INTO Library.LIBRARY_BRANCH (Branch_id, Branch_name, Address) VALUES
(1, 'Branch1', '1 Address 1'),
(2, 'Branch2', '2 Address 2'),
(3, 'Branch3', '3 Address 3');

INSERT INTO Library.BORROWER (Card_no, Name, Address, Phone) VALUES
(1, 'Name1', '1 Address 1', '123-123-1234'),
(2, 'Name2', '2 Address 2', '123-123-1234'),
(3, 'Name3', '3 Address 3', '123-123-1234');

INSERT INTO Library.BOOK (Book_id, Title, Publisher_name) VALUES
(1, 'Title1', 'Name1'),
(2, 'Title2', 'Name2'),
(3, 'Title3', 'Name3');

INSERT INTO Library.BOOK_AUTHORS (Book_id, Author_name) VALUES
(1, 'Author1'),
(2, 'Author2'),
(3, 'Author3');

INSERT INTO Library.BOOK_COPIES (Book_id, Branch_id, No_of_copies) VALUES
(1, 1, 5),
(2, 2, 3),
(3, 1, 2);

INSERT INTO Library.BOOK_LOANS (Book_id, Branch_id, Card_no, Date_out, Due_date) VALUES
(1, 1, 1, '2024-05-01', '2024-05-04'),
(2, 2, 2, '2024-05-02', '2024-05-05'),
(3, 1, 3, '2024-05-03', '2024-05-06');