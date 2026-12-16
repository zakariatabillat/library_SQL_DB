USE master;
GO

DROP DATABASE IF EXISTS MediaLibrary;
GO

CREATE DATABASE MediaLibrary;
GO

USE MediaLibrary;
GO

CREATE TABLE Book (
    BookID            INT IDENTITY(1,1) PRIMARY KEY,
    Title             VARCHAR(255) NOT NULL,
    Author            VARCHAR(150) NOT NULL,
    ISBN              VARCHAR(13)  NOT NULL,
    YearOfPublication INT,
    NumberOfCopies    INT NOT NULL DEFAULT 1,
    CONSTRAINT UQ_Book_ISBN   UNIQUE (ISBN),
    CONSTRAINT CK_Book_Copies CHECK (NumberOfCopies >= 0)
);
GO

CREATE TABLE Category (
    CategoryID  INT IDENTITY(1,1) PRIMARY KEY,
    Label       VARCHAR(100) NOT NULL,
    Description VARCHAR(MAX),
    CONSTRAINT UQ_Category_Label UNIQUE (Label)
);
GO

CREATE TABLE BookCategory (
    BookID     INT NOT NULL,
    CategoryID INT NOT NULL,
    CONSTRAINT PK_BookCategory PRIMARY KEY (BookID, CategoryID),
    --composite primary key
    CONSTRAINT FK_BookCategory_Book FOREIGN KEY (BookID)
        REFERENCES Book(BookID) ON DELETE CASCADE,
    CONSTRAINT FK_BookCategory_Category FOREIGN KEY (CategoryID)
        REFERENCES Category(CategoryID) ON DELETE CASCADE
);
GO

CREATE TABLE Users (
    UserID           INT IDENTITY(1,1) PRIMARY KEY,
    FirstName        VARCHAR(100) NOT NULL,
    LastName         VARCHAR(100) NOT NULL,
    Email            VARCHAR(255) NOT NULL,
    Telephone        VARCHAR(20),
    RegistrationDate DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    Role             VARCHAR(10)  NOT NULL DEFAULT 'member',
    Status           VARCHAR(10)  NOT NULL DEFAULT 'active',
    PasswordHash     VARCHAR(255) NULL,
    CONSTRAINT UQ_Users_Email  UNIQUE (Email),
    CONSTRAINT CK_Users_Role   CHECK (Role IN ('member', 'librarian')),
    CONSTRAINT CK_Users_Status CHECK (Status IN ('active', 'suspended'))
);
GO

CREATE TABLE Loan (
    LoanID              INT IDENTITY(1,1) PRIMARY KEY,
    BookID              INT  NOT NULL,
    MemberID            INT  NOT NULL,
    LibrarianID         INT  NOT NULL,
    ReleaseDate         DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    ScheduledReturnDate DATE NOT NULL,
    ActualReturnDate    DATE NULL,
    CONSTRAINT FK_Loan_Book      FOREIGN KEY (BookID)      REFERENCES Book(BookID),
    CONSTRAINT FK_Loan_Member    FOREIGN KEY (MemberID)    REFERENCES Users(UserID),
    CONSTRAINT FK_Loan_Librarian FOREIGN KEY (LibrarianID) REFERENCES Users(UserID),
    CONSTRAINT CK_Loan_Scheduled CHECK (ScheduledReturnDate >= ReleaseDate),
    CONSTRAINT CK_Loan_Actual    CHECK (ActualReturnDate IS NULL OR ActualReturnDate >= ReleaseDate)
);
GO 