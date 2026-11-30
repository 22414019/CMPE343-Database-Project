-- CMPE343 - Music Festival Management System
-- DML: INSERT, UPDATE, DELETE and display records
-- Real artist and song names are used for later reference
-- Contacts, contracts, affiliations, bookings and sales are all examples i randomised.
-- Ticket prices are in USD because why not, and most artists are in the US.

-- 1. MUSIC COMPANY
INSERT INTO Music_Company
(Company_ID, Company_Name, Telephone_Number, Email)
VALUES
(1, 'SoundWave Music', '555010001', 'info@soundwave.example'),
(2, 'Global Records', '555010002', 'info@globalrecords.example'),
(3, 'Harmony Music', '555010003', 'info@harmony.example'),
(4, 'Rhythm Productions', '555010004', 'info@rhythm.example'),
(5, 'Skyline Music', '555010005', 'info@skyline.example'),
(6, 'Echo Records', '555010006', 'info@echo.example');

SELECT * FROM Music_Company;

UPDATE Music_Company
SET Company_Name = 'Harmony Entertainment'
WHERE Company_ID = 3;

UPDATE Music_Company
SET Telephone_Number = '555010099'
WHERE Company_ID = 2;

DELETE FROM Music_Company
WHERE Company_ID = 6;

SELECT * FROM Music_Company;

-- 2. ARTIST
INSERT INTO Artist
(Artist_ID, First_Name, Last_Name, Song_Title, Profession_Skills,
 Telephone_Number, Email, Contract, Company_ID)
VALUES
(1, 'Kendrick', 'Lamar', 'HUMBLE.', 'Rapper', '555020001', 'kendrick@example.com', '2 Year Contract', 1),
(2, 'J.', 'Cole', 'No Role Modelz', 'Rapper', '555020002', 'jcole@example.com', '3 Year Contract', 1),
(3, 'The', 'Marías', 'No One Noticed', 'Indie Pop Band', '555020003', 'themarias@example.com', '1 Year Contract', 2),
(4, 'The', 'Weeknd', 'Blinding Lights', 'R&B Singer', '555020004', 'weeknd@example.com', '2 Year Contract', 2),
(5, 'Travis', 'Scott', 'SICKO MODE', 'Rapper', '555020005', 'travis@example.com', '3 Year Contract', 3),
(6, 'A$AP', 'Rocky', 'Praise The Lord', 'Rapper', '555020006', 'asap@example.com', '2 Year Contract', 3),
(7, 'Lina', 'Hassan', 'Golden Hour', 'Pop Singer', '555020007', 'lina@example.com', '1 Year Contract', 4),
(8, 'Omar', 'Ali', 'Never Alone', 'Rapper', '555020008', 'omar@example.com', '2 Year Contract', 4),
(9, 'Sofia', 'Martin', 'Blue Horizon', 'Jazz Singer', '555020009', 'sofia@example.com', '3 Year Contract', 5),
(10, 'Lucas', 'Brown', 'After Dark', 'DJ', '555020010', 'lucas@example.com', '1 Year Contract', 5),
(11, 'Ryan', 'Taylor', 'Electric Dreams', 'DJ', '555020011', 'ryan@example.com', '1 Year Contract', 5);

SELECT * FROM Artist;

UPDATE Artist
SET Contract = '3 Year Contract'
WHERE Artist_ID = 1;

UPDATE Artist
SET Profession_Skills = 'DJ and Music Producer'
WHERE Artist_ID = 10;

DELETE FROM Artist
WHERE Artist_ID = 11;

SELECT * FROM Artist;

-- 3. STAGE
INSERT INTO Stage
(Stage_ID, Stage_Name, Location, Capacity, Company_ID)
VALUES
(1, 'Main Stage', 'North Festival Area', 5000, 1),
(2, 'Sunset Stage', 'West Festival Area', 2500, 2),
(3, 'Electric Arena', 'East Festival Area', 3500, 3),
(4, 'Rhythm Stage', 'South Festival Area', 2000, 4),
(5, 'Skyline Stadium', 'Central Festival Area', 8000, 5),
(6, 'Backup Stage', 'North Festival Area', 500, 5);

SELECT * FROM Stage;

UPDATE Stage
SET Capacity = 5500
WHERE Stage_ID = 1;

UPDATE Stage
SET Location = 'Central Festival Area'
WHERE Stage_ID = 4;

DELETE FROM Stage
WHERE Stage_ID = 6;

SELECT * FROM Stage;

-- 4. AUDIENCE
INSERT INTO Audience
(Audience_ID, First_Name, Last_Name)
VALUES
(1, 'James', 'Smith'),
(2, 'Olivia', 'Johnson'),
(3, 'Noah', 'Williams'),
(4, 'Amelia', 'Brown'),
(5, 'Ethan', 'Jones'),
(6, 'Mia', 'Garcia'),
(7, 'Ahmed', 'Hassan'),
(8, 'Sara', 'Ali'),
(9, 'Youssef', 'Khaled'),
(10, 'Nour', 'Mohamed'),
(11, 'Liam', 'Davis'),
(12, 'Ava', 'Miller'),
(13, 'Jack', 'Wilson'),
(14, 'Isabella', 'Moore'),
(15, 'Oliver', 'Taylor'),
(16, 'Ella', 'Clark');

SELECT * FROM Audience;

UPDATE Audience
SET First_Name = 'Sarah'
WHERE Audience_ID = 8;

UPDATE Audience
SET Last_Name = 'Anderson'
WHERE Audience_ID = 14;

DELETE FROM Audience
WHERE Audience_ID = 16;

SELECT * FROM Audience;

-- 5. CONCERT
INSERT INTO Concert
(Concert_ID, Concert_Name, Concert_Date, Start_Time, End_Time, Stage_ID, Artist_ID)
VALUES
(1, 'The Big Steppers', '2027-06-15', '18:00:00', '19:30:00', 1, 1),
(2, 'The Off-Season', '2027-06-15', '20:00:00', '21:30:00', 1, 2),
(3, 'Submarine', '2027-06-15', '17:00:00', '18:30:00', 2, 3),
(4, 'After Hours Til Dawn', '2027-06-15', '19:00:00', '20:30:00', 2, 4),
(5, 'Circus Maximus', '2027-06-16', '18:00:00', '19:30:00', 3, 5),
(6, 'Testing Live', '2027-06-16', '20:00:00', '22:00:00', 3, 6),
(7, 'Golden Music', '2027-06-16', '17:00:00', '18:30:00', 4, 7),
(8, 'Urban Sounds', '2027-06-16', '19:00:00', '20:30:00', 4, 8),
(9, 'Skyline Jazz', '2027-06-17', '18:00:00', '19:30:00', 5, 9),
(10, 'Closing Festival', '2027-06-17', '20:00:00', '22:00:00', 5, 10),
(11, 'Extra Jazz Session', '2027-06-17', '15:00:00', '16:00:00', 5, 9);

SELECT * FROM Concert;

UPDATE Concert
SET End_Time = '19:45:00'
WHERE Concert_ID = 1;

UPDATE Concert
SET Concert_Date = '2027-06-18'
WHERE Concert_ID = 10;

DELETE FROM Concert
WHERE Concert_ID = 11;

SELECT * FROM Concert;

-- 6. TICKET
-- Ticket numbers are unique within each concert (composite primary key).
INSERT INTO Ticket
(Concert_ID, Ticket_Number, Ticket_Type, Ticket_Price, Audience_ID)
VALUES
(1, 1, 'Standard', 50.00, 1),
(1, 2, 'VIP', 120.00, 7),
(1, 3, 'Student', 30.00, 12),
(1, 4, 'Standard', 50.00, 4),
(1, 5, 'VIP', 120.00, 15),
(2, 1, 'VIP', 150.00, 5),
(2, 2, 'Standard', 60.00, 1),
(2, 3, 'Student', 35.00, 7),
(2, 4, 'Standard', 60.00, 11),
(3, 1, 'Standard', 40.00, 8),
(3, 2, 'Student', 25.00, 9),
(3, 3, 'VIP', 90.00, 14),
(4, 1, 'VIP', 100.00, 10),
(4, 2, 'Standard', 45.00, 3),
(4, 3, 'Student', 25.00, 12),
(4, 4, 'Standard', 45.00, 8),
(5, 1, 'Standard', 55.00, 13),
(5, 2, 'VIP', 130.00, 14),
(5, 3, 'Student', 30.00, 2),
(6, 1, 'VIP', 150.00, 7),
(6, 2, 'Standard', 70.00, 13),
(6, 3, 'Student', 40.00, 5),
(6, 4, 'Standard', 70.00, 15),
(7, 1, 'Standard', 45.00, 6),
(7, 2, 'Student', 25.00, 1),
(8, 1, 'VIP', 110.00, 2),
(8, 2, 'Standard', 50.00, 4),
(9, 1, 'Standard', 60.00, 9),
(10, 1, 'VIP', 200.00, 7),
(10, 2, 'Standard', 80.00, 8),
(10, 3, 'Student', 45.00, 10);

SELECT * FROM Ticket;

UPDATE Ticket
SET Ticket_Type = 'VIP', Ticket_Price = 120.00
WHERE Concert_ID = 1 AND Ticket_Number = 1;

UPDATE Ticket
SET Ticket_Price = 30.00
WHERE Concert_ID = 2 AND Ticket_Number = 3;

DELETE FROM Ticket
WHERE Concert_ID = 10 AND Ticket_Number = 3;

SELECT * FROM Ticket;

-- End of DML
