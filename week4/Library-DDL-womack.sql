CREATE SCHEMA IF NOT EXISTS Library;

CREATE TABLE IF NOT EXISTS Library.PUBLISHER (
    Name VARCHAR(100) PRIMARY KEY,
    Address VARCHAR(255),
    Phone VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS Library.LIBRARY_BRANCH   (
    Branch_id INTEGER PRIMARY KEY,
    Branch_name VARCHAR(100) NOT NULL,
    Address VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS Library.BORROWER   (
    Card_no INTEGER PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Address VARCHAR(255),
    Phone VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS Library.BOOK   (
    Book_id INTEGER PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Publisher_name VARCHAR(100),
    FOREIGN KEY (Publisher_name) REFERENCES Library.PUBLISHER(Name)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS Library.BOOK_AUTHORS  (
    Book_id INTEGER,
    Author_name VARCHAR(100),
    PRIMARY KEY (Book_id, Author_name),
    FOREIGN KEY (Book_id) REFERENCES Library.BOOK(Book_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS Library.BOOK_COPIES  (
     Book_id INTEGER,
     Branch_id INTEGER,
     No_of_copies INTEGER DEFAULT 0,
     PRIMARY KEY (Book_id, Branch_id),
     FOREIGN KEY (Book_id) REFERENCES Library.BOOK(Book_id)
         ON DELETE CASCADE
         ON UPDATE CASCADE,
     FOREIGN KEY (Branch_id) REFERENCES Library.LIBRARY_BRANCH(Branch_id)
         ON DELETE CASCADE
         ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS Library.BOOK_LOANS  (
    Book_id INTEGER,
    Branch_id INTEGER,
    Card_no INTEGER,
    Date_out DATE NOT NULL,
    Due_date DATE NOT NULL,
    PRIMARY KEY (Book_id, Branch_id, Card_no),
    FOREIGN KEY (Book_id) REFERENCES Library.BOOK(Book_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (Branch_id) REFERENCES Library.LIBRARY_BRANCH(Branch_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (Card_no) REFERENCES Library.BORROWER(Card_no)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);