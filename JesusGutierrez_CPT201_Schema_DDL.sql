/*
------------------------------------------------------------------------------
    Name:	JesusGutierrez_CPT201_Schema_DDL.sql
    Author:	Jesus Gutierrez
    Language:	SQL
    Date:	2025-10-25
    Purpose:	Create and populate a small Library Management database. This
                script drops and recreates the schema, defines tables (Authors,
                Publishers, Books, Borrowers), sets PKs and FKs, and inserts
                sample data for testing and demonstration.
------------------------------------------------------------------------------
    Change Log
------------------------------------------------------------------------------
    Who		Date		Reason
    JG		2025-10-25	Original Version of Code (created and populated schema)
    JG		2025-10-25	Inserted sample rows (assisted by ChatGPT - GPT-5 Thinking mini).
                                Prompt used: "Generate 10 diverse Author names
                                (first/last), 10 Publisher records (name, address),
                                10 Books with unique ISBNs that reference those Authors
                                and Publishers, and 10 Borrower records referencing
                                BookIDs. Ensure diversity in names (ethnicity & gender)
                                and realistic sample data."
------------------------------------------------------------------------------
*/

/* Drop and recreate database/schema */
DROP DATABASE IF EXISTS `Jesus_LibraryDB`;
CREATE DATABASE `Jesus_LibraryDB` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `Jesus_LibraryDB`;

/* Table: Authors */
CREATE TABLE Authors (
    AuthorID INT NOT NULL PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Bio VARCHAR(255) NULL,
    CONSTRAINT chk_author_name CHECK (CHAR_LENGTH(FirstName) > 0 AND CHAR_LENGTH(LastName) > 0)
);

/* Table: Publishers */
CREATE TABLE Publishers (
    PublisherID INT NOT NULL PRIMARY KEY,
    PublisherName VARCHAR(100) NOT NULL,
    Address VARCHAR(200) NULL,
    Website VARCHAR(150) NULL,
    CONSTRAINT uq_publisher_name UNIQUE (PublisherName)
);

/* Table: Books (Each Book has one Author and one Publisher - simplified) */
CREATE TABLE Books (
    BookID INT NOT NULL PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    ISBN VARCHAR(20) NOT NULL UNIQUE,
    AuthorID INT NOT NULL,
    PublisherID INT NOT NULL,
    PublishedDate DATE NULL,
    Pages INT DEFAULT 0,
    CONSTRAINT fk_books_author FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
      ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_books_publisher FOREIGN KEY (PublisherID) REFERENCES Publishers(PublisherID)
      ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Table: BookAuthors (handles many-to-many relationship between Books and Authors)
CREATE TABLE BookAuthors (
    BookID INT,
    AuthorID INT,
    PRIMARY KEY (BookID, AuthorID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

/* Table: Borrowers (simplified: each Borrower references one Book)
   NOTE: Removed DEFAULT CURRENT_DATE for DATE column for MySQL compatibility.
*/
CREATE TABLE Borrowers (
    BorrowerID INT NOT NULL PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NULL,
    BookID INT NOT NULL,
    BorrowDate DATE NOT NULL,
    ReturnDate DATE NULL,
    CONSTRAINT fk_borrowers_book FOREIGN KEY (BookID) REFERENCES Books(BookID)
      ON DELETE RESTRICT ON UPDATE CASCADE
);

/* Insert sample data - load predecessors first: Authors, Publishers, Books, Borrowers */

/* Authors (10 rows) */
INSERT INTO Authors (AuthorID, FirstName, LastName, Bio) VALUES
(1 , 'Haruki'     , 'Murakami'      , 'Contemporary Japanese novelist'),
(2 , 'Chimamanda' , 'Ngozi Adichie' , 'Nigerian author and essayist'),
(3 , 'Gabriel'    , 'García Márquez', 'Colombian novelist, magical realism'),
(4 , 'Toni'       , 'Morrison'      , 'African-American novelist (Nobel laureate)'),
(5 , 'Isabel'     , 'Allende'       , 'Chilean-American writer'),
(6 , 'Yaa'        , 'Gyasi'         , 'Ghanaian-American novelist'),
(7 , 'David'      , 'Mitchell'      , 'British author'),
(8 , 'Rashida'    , 'Jones'         , 'American writer & producer'),
(9 , 'Ken'        , 'Liu'           , 'Chinese-American science fiction author'),
(10, 'Amina'      , 'Siddiqui'      , 'South Asian poet and essayist');

/* Publishers (10 rows) */
INSERT INTO Publishers (PublisherID, PublisherName, Address, Website) VALUES
(1 , 'Sunrise Press'       , '123 Elm St, Springfield, IL'      , 'http://sunrisepress.example'),
(2 , 'Aurora Books'        , '456 Oak Ave, Portland, OR'        , 'http://aurorabooks.example'),
(3 , 'Riverside Publishing', '789 River Rd, New Orleans, LA'    , 'http://riverside.example'),
(4 , 'Global Reads'        , '10 International Pl, NYC, NY'     , 'http://globalreads.example'),
(5 , 'Latitude House'      , '55 Maple Ln, Austin, TX'          , 'http://latitude.example'),
(6 , 'Pen & Pixel'         , '200 Art Blvd, San Francisco, CA' , 'http://penpixel.example'),
(7 , 'Harbor Editions'     , '321 Harbor Dr, Seattle, WA'      , 'http://harboreditions.example'),
(8 , 'Indigo Press'        , '88 Indigo Way, Boston, MA'        , 'http://indigo.example'),
(9 , 'Crescent Publishers' , '14 Crescent St, Miami, FL'       , 'http://crescent.example'),
(10, 'Oak & Ivy'           , '9 Oak Circle, Denver, CO'         , 'http://oakivy.example');

/* Books (10 rows) */
INSERT INTO Books (BookID, Title, ISBN, AuthorID, PublisherID, PublishedDate, Pages) VALUES
(1 , 'Kafka on the Shore'           , '9780143114902', 1 , 2 , '2002-09-12', 505),
(2 , 'Half of a Yellow Sun'         , '9781400095209', 2 , 4 , '2006-09-12', 448),
(3 , 'One Hundred Years of Solitude', '9780060883287', 3 , 3 , '1967-05-30', 417),
(4 , 'Beloved'                      , '9781400033416', 4 , 1 , '1987-09-16', 324),
(5 , 'The House of the Spirits'     , '9780553383809', 5 , 5 , '1982-03-01', 448),
(6 , 'Homegoing'                    , '9781101971064', 6 , 6 , '2016-06-07', 352),
(7 , 'Cloud Atlas'                  , '9780812976710', 7 , 7 , '2004-10-26', 528),
(8 , 'Hardball'                     , '9780316365967', 8 , 8 , '2015-05-15', 210),
(9 , 'The Paper Menagerie'          , '9781941657794', 9 , 9 , '2011-01-01', 96),
(10, 'Salt & Saffron'               , '9781987654321',10 ,10 , '2020-08-01', 280);

/* Borrowers (10 rows) */
INSERT INTO Borrowers (BorrowerID, FirstName, LastName, Email, BookID, BorrowDate, ReturnDate) VALUES
(1 , 'Miguel'   , 'Hernández'    , 'miguel.h@example.com'  , 1 , '2025-10-01', NULL),
(2 , 'Aisha'    , 'Khan'         , 'aisha.k@example.com'   , 2 , '2025-10-03', '2025-10-12'),
(3 , 'Daniel'   , 'O''Connor'    , 'dan.oc@example.com'    , 3 , '2025-09-20', NULL),
(4 , 'Priya'    , 'Patel'        , 'priya.p@example.com'   , 4 , '2025-10-10', NULL),
(5 , 'Liu'      , 'Wei'          , 'liu.wei@example.com'   , 5 , '2025-09-30', '2025-10-07'),
(6 , 'Fatima'   , 'Al-Sayed'     , 'fatima.s@example.com'  , 6 , '2025-10-12', NULL),
(7 , 'Connor'   , 'Smith'        , 'connor.s@example.com'  , 7 , '2025-10-05', '2025-10-14'),
(8 , 'Sara'     , 'Nguyen'       , 'sara.n@example.com'    , 8 , '2025-10-08', NULL),
(9 , 'Ibrahim'  , 'Mohammed'     , 'ibrahim.m@example.com' , 9 , '2025-10-09', NULL),
(10, 'Zoe'      , 'Martinez'     , 'zoe.m@example.com'     ,10 , '2025-10-11', NULL);

INSERT INTO BookAuthors (BookID, AuthorID) VALUES
(1, 1),
(2, 2),
(3, 3),
(3, 4),  -- example of co-author
(4, 2),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);
