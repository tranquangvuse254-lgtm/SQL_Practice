CREATE TABLE Members (
    memberID int PRIMARY KEY,
    firstName NVARCHAR(50),
    lastName NVARCHAR(50)
)
CREATE table MemberPhones (
    memberID int,
    phone NVARCHAR(20),
    PRIMARY KEY (memberID, phone),
    FOREIGN KEY(memberID) REFERENCES Members(memberID)
)
CREATE TABLE Librarian (
    librarainID int PRIMARY KEY,
    name NVARCHAR(100)
)

CREATE TABLE Books(
    bookCode NVARCHAR(20) PRIMARY KEY,
    title NVARCHAR(100),
    author NVARCHAR(60)
)

CREATE table Loans (
    borrowDate date,
    returnDate date,
     memberID int,
     librarainID int,
    bookCode NVARCHAR(20),
    PRIMARY KEY (memberID,  borrowDate, bookCode),
    FOREIGN KEY(librarainID) REFERENCES Librarian(librarainID),
    FOREIGN KEY(memberID) REFERENCES Members(memberID),
    FOREIGN KEY(bookCode) REFERENCES Books(bookCode)
)

