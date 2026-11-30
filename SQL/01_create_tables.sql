--     بسم الله الرحمن الرحيم 

DROP TABLE IF EXISTS Ticket, Concert, Audience, Stage, Artist, Music_Company CASCADE;

--Company_ID is NOT NULL because every artist is represented by a
--company (total participation).
-- Music Company is a stong entity

CREATE TABLE Music_Company
    (Company_ID          INT PRIMARY KEY,
     Company_Name        VARCHAR(50)   NOT NULL,
     Telephone_Number    VARCHAR(20) NOT NULL,
     Email               VARCHAR(60) NOT NULL,
CONSTRAINT UQ_Company_Name UNIQUE (Company_Name));

--  Strong entity: Artist / Singer

CREATE TABLE Artist
    (Artist_ID           INT  PRIMARY KEY,
     First_Name          VARCHAR(30)   NOT NULL,
     Last_Name           VARCHAR(30)   NOT NULL,
     Song_Title          VARCHAR(60) NOT NULL,
     Profession_Skills   VARCHAR(60) NOT NULL,
     Telephone_Number    VARCHAR(20) NOT NULL,
     Email               VARCHAR(60) NOT NULL,
     Contract           VARCHAR(100) NOT NULL,
     Company_ID   INT NOT NULL,
FOREIGN KEY (Company_ID) REFERENCES Music_Company(Company_ID));



--Stage is a srong entity ...
CREATE TABLE Stage
    (Stage_ID  INT  PRIMARY KEY,
     Stage_Name VARCHAR(50)   NOT NULL,
     Location  VARCHAR(80) NOT NULL,
     Capacity  INT CHECK (Capacity > 0)   NOT NULL,
     Company_ID  INT  NOT NULL,
FOREIGN KEY (Company_ID) REFERENCES Music_Company(Company_ID));


-- again Concert is a strong entity
--
CREATE TABLE Concert
    (Concert_ID   INT PRIMARY KEY,
     Concert_Name   VARCHAR(60)   NOT NULL,
     Concert_Date   DATE   NOT NULL,
     Start_Time  TIME  NOT NULL,
     End_Time  TIME   NOT NULL,
     Stage_ID   INT       NOT NULL,
     Artist_ID  INT    NOT NULL,
CONSTRAINT Concert_Time_CK CHECK (End_Time > Start_Time),
FOREIGN KEY (Stage_ID) REFERENCES Stage(Stage_ID),
FOREIGN KEY (Artist_ID) REFERENCES Artist(Artist_ID));

--it is a strong entity
CREATE TABLE Audience
    (Audience_ID INT PRIMARY KEY,
     First_Name  VARCHAR(30)   NOT NULL,
     Last_Name VARCHAR(30)   NOT NULL
    );


-- here ticket is a weak entity 
--it has 2 primary keys , but one of them is FK as well
CREATE TABLE Ticket
    (Concert_ID  INT  NOT NULL,
     Ticket_Number INT NOT NULL,
     Ticket_Type   VARCHAR(20)   DEFAULT 'Standard'  
        CHECK (Ticket_Type IN ('Standard', 'VIP', 'Student')),
     Ticket_Price   DECIMAL(8,2)   
        CHECK (Ticket_Price >= 0),
     Audience_ID    INT   NOT NULL,
PRIMARY KEY (Concert_ID,Ticket_Number),
FOREIGN KEY (Concert_ID) REFERENCES Concert(Concert_ID),
FOREIGN KEY (Audience_ID) REFERENCES Audience(Audience_ID));



