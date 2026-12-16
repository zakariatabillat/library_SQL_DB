USE MediaLibrary;
GO

INSERT INTO Book (Title, Author, ISBN, YearOfPublication, NumberOfCopies) VALUES
('The Little Prince', 'Antoine de Saint-Exupery', '9780156012195', 1943, 3),
('1984', 'George Orwell', '9780451524935', 1949, 4),
('Dune', 'Frank Herbert', '9780441172719', 1965, 2),
('The Hobbit', 'J.R.R. Tolkien', '9780547928227', 1937, 3),
('The Alchemist', 'Paulo Coelho', '9780062315007', 1988, 5),
('Sapiens', 'Yuval Noah Harari', '9780062316097', 2011, 2),
('The Stranger', 'Albert Camus', '9780679720201', 1942, 3),
('Clean Code', 'Robert C. Martin', '9780132350884', 2008, 2),
('The Pragmatic Programmer', 'Andrew Hunt', '9780201616224', 1999, 2),
('Learning SQL', 'Alan Beaulieu', '9780596520830', 2005, 3),
('Foundation', 'Isaac Asimov', '9780553293357', 1951, 2),
('Harry Potter and the Philosopher''s Stone', 'J.K. Rowling', '9780747532699', 1997, 4),
('The Muqaddimah', 'Ibn Khaldun', '9780691166285', 1377, 1),
('Meditations', 'Marcus Aurelius', '9780812968255', 180, 2),
('Introduction to Algorithms', 'Thomas H. Cormen', '9780262033848', 1990, 1),
('The Lord of the Rings', 'J.R.R. Tolkien', '9780618640157', 1954, 2),
('Les Miserables', 'Victor Hugo', '9780451419439', 1862, 2),
('Brave New World', 'Aldous Huxley', '9780060850524', 1932, 2),
('Guns, Germs, and Steel', 'Jared Diamond', '9780393317558', 1997, 1),
('The Republic', 'Plato', '9780872201361', NULL, 1);
GO

INSERT INTO Category (Label, Description) VALUES
('Novel', 'Fiction stories and literary novels'),
('Science Fiction', 'Futures, space and technology'),
('Fantasy', 'Magic worlds and epic quests'),
('History', 'Past events and civilizations'),
('Philosophy', 'Ideas about life, ethics and knowledge'),
('Computer Science', 'Programming, algorithms and databases');
GO

INSERT INTO BookCategory (BookID, CategoryID) VALUES
(1, 1),
(2, 1), (2, 2),
(3, 2),
(4, 3),
(5, 1), (5, 5),
(6, 4),
(7, 1), (7, 5),
(8, 6),
(9, 6),
(10, 6),
(11, 2),
(12, 3),
(13, 4), (13, 5),
(14, 5),
(15, 6),
(16, 3),
(17, 1), (17, 4),
(18, 1), (18, 2),
(19, 4),
(20, 5);
GO

INSERT INTO Users (FirstName, LastName, Email, Telephone, RegistrationDate, Role, Status, PasswordHash) VALUES
('Salma', 'Bennani', 'salma.bennani@medialib.ma', '+212 661 234 567', '2025-09-01', 'librarian', 'active', '$2b$12$Kq3xR8vN2mL5pT7wY1zA4uE6hJ9bC0dF3gH5iK7lM9nO1pQ3rS5tU'),
('Youssef', 'Alaoui', 'youssef.alaoui@medialib.ma', '+212 662 345 678', '2025-09-01', 'librarian', 'active', '$2b$12$Lr4yS9wO3nM6qU8xZ2aB5vF7iK0cD1eG4hI6jL8mN0oP2qR4sT6uV');

INSERT INTO Users (FirstName, LastName, Email, Telephone, RegistrationDate, Role, Status) VALUES
('Amine', 'El Idrissi', 'amine.elidrissi@gmail.com', '+212 663 111 222', '2026-01-10', 'member', 'active'),
('Hiba', 'Tazi', 'hiba.tazi@gmail.com', '+212 664 222 333', '2026-01-15', 'member', 'active'),
('Omar', 'Chraibi', 'omar.chraibi@outlook.com', '+212 665 333 444', '2026-02-03', 'member', 'active'),
('Nour', 'Berrada', 'nour.berrada@gmail.com', NULL, '2026-02-20', 'member', 'active'),
('Mehdi', 'Lahlou', 'mehdi.lahlou@yahoo.fr', '+212 666 444 555', '2026-03-05', 'member', 'active'),
('Imane', 'Fassi', 'imane.fassi@gmail.com', '+212 667 555 666', '2026-03-18', 'member', 'active'),
('Karim', 'Benjelloun', 'karim.benjelloun@gmail.com', '+212 668 666 777', '2026-04-02', 'member', 'active'),
('Sara', 'Ouazzani', 'sara.ouazzani@outlook.com', NULL, '2026-05-11', 'member', 'active'),
('Hamza', 'Kettani', 'hamza.kettani@gmail.com', '+212 669 777 888', '2026-06-07', 'member', 'active'),
('Lina', 'Sefrioui', 'lina.sefrioui@gmail.com', '+212 670 888 999', '2026-07-22', 'member', 'active'),
('Ayoub', 'Naciri', 'ayoub.naciri@yahoo.fr', '+212 671 999 000', '2026-09-14', 'member', 'active'),
('Rania', 'Squalli', 'rania.squalli@gmail.com', '+212 672 000 111', '2026-02-28', 'member', 'suspended');
GO

DECLARE @Today DATE = CAST(GETDATE() AS DATE);

INSERT INTO Loan (BookID, MemberID, LibrarianID, ReleaseDate, ScheduledReturnDate, ActualReturnDate) VALUES
(1, 3, 1, DATEADD(DAY, -60, @Today), DATEADD(DAY, -46, @Today), DATEADD(DAY, -50, @Today)),
(2, 4, 1, DATEADD(DAY, -55, @Today), DATEADD(DAY, -41, @Today), DATEADD(DAY, -41, @Today)),
(4, 6, 2, DATEADD(DAY, -45, @Today), DATEADD(DAY, -31, @Today), DATEADD(DAY, -35, @Today)),
(5, 7, 1, DATEADD(DAY, -40, @Today), DATEADD(DAY, -26, @Today), DATEADD(DAY, -27, @Today)),
(6, 8, 1, DATEADD(DAY, -35, @Today), DATEADD(DAY, -21, @Today), DATEADD(DAY, -22, @Today)),
(3, 5, 2, DATEADD(DAY, -50, @Today), DATEADD(DAY, -36, @Today), DATEADD(DAY, -30, @Today)),
(7, 9, 2, DATEADD(DAY, -32, @Today), DATEADD(DAY, -18, @Today), DATEADD(DAY, -10, @Today)),
(8, 10, 1, DATEADD(DAY, -30, @Today), DATEADD(DAY, -16, @Today), NULL),
(2, 11, 2, DATEADD(DAY, -28, @Today), DATEADD(DAY, -14, @Today), NULL),
(11, 14, 1, DATEADD(DAY, -40, @Today), DATEADD(DAY, -26, @Today), NULL),
(12, 3, 2, DATEADD(DAY, -25, @Today), DATEADD(DAY, -11, @Today), NULL),
(9, 5, 1, DATEADD(DAY, -6, @Today), DATEADD(DAY, 8, @Today), NULL),
(10, 6, 2, DATEADD(DAY, -4, @Today), DATEADD(DAY, 10, @Today), NULL),
(13, 12, 1, DATEADD(DAY, -3, @Today), DATEADD(DAY, 11, @Today), NULL),
(16, 13, 2, DATEADD(DAY, -2, @Today), DATEADD(DAY, 12, @Today), NULL),
(17, 4, 1, DATEADD(DAY, -1, @Today), DATEADD(DAY, 13, @Today), NULL);
GO

SELECT 'Book' AS TableName, COUNT(*) AS Total FROM Book
UNION ALL SELECT 'Category', COUNT(*) FROM Category
UNION ALL SELECT 'BookCategory', COUNT(*) FROM BookCategory
UNION ALL SELECT 'Users', COUNT(*) FROM Users
UNION ALL SELECT 'Loan', COUNT(*) FROM Loan;
GO