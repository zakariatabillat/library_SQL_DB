USE MediaLibrary;
GO

SELECT Title, Author, YearOfPublication
FROM Book
WHERE YearOfPublication > 1950
ORDER BY YearOfPublication DESC;

SELECT TOP 5 FirstName, LastName, Email, RegistrationDate
FROM Users
WHERE Role = 'member'
ORDER BY RegistrationDate DESC;

SELECT u.FirstName, u.LastName, b.Title, l.ReleaseDate, l.ScheduledReturnDate
FROM Loan l
INNER JOIN Users u ON l.MemberID = u.UserID
INNER JOIN Book b ON l.BookID = b.BookID
WHERE l.ActualReturnDate IS NULL
ORDER BY l.ScheduledReturnDate;

SELECT u.FirstName, u.LastName, u.Telephone, b.Title, l.ScheduledReturnDate,
       DATEDIFF(DAY, l.ScheduledReturnDate, CAST(GETDATE() AS DATE)) AS DaysLate
FROM Loan l
INNER JOIN Users u ON l.MemberID = u.UserID
INNER JOIN Book b ON l.BookID = b.BookID
WHERE l.ActualReturnDate IS NULL
  AND l.ScheduledReturnDate < CAST(GETDATE() AS DATE)
ORDER BY DaysLate DESC;

SELECT b.Title, b.Author
FROM Book b
LEFT JOIN Loan l ON b.BookID = l.BookID
WHERE l.LoanID IS NULL
ORDER BY b.Title;

SELECT c.Label, COUNT(bc.BookID) AS NumberOfBooks
FROM Category c
LEFT JOIN BookCategory bc ON c.CategoryID = bc.CategoryID
GROUP BY c.Label
ORDER BY NumberOfBooks DESC;

SELECT u.FirstName, u.LastName, COUNT(l.LoanID) AS NumberOfLoans
FROM Users u
INNER JOIN Loan l ON u.UserID = l.MemberID
GROUP BY u.UserID, u.FirstName, u.LastName
HAVING COUNT(l.LoanID) > 1
ORDER BY NumberOfLoans DESC;

SELECT c.Label, SUM(b.NumberOfCopies) AS TotalCopies
FROM Category c
INNER JOIN BookCategory bc ON c.CategoryID = bc.CategoryID
INNER JOIN Book b ON bc.BookID = b.BookID
GROUP BY c.Label
ORDER BY TotalCopies DESC;

SELECT AVG(CAST(DATEDIFF(DAY, ReleaseDate, ActualReturnDate) AS DECIMAL(5,2))) AS AvgLoanDays
FROM Loan
WHERE ActualReturnDate IS NOT NULL;
GO