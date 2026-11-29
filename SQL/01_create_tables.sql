--     بسم الله الرحمن الرحيم 
--  Strong entity: Artist / Singer
--    Company_ID is NOT NULL because every artist is represented by a
--    company (total participation).

CREATE TABLE Artist
    (Artist_ID           INT(15)  PRIMARY KEY,
     First_Name          VARCHAR2(30)   NOT NULL,
     Last_Name           VARCHAR2(30)   NOT NULL,
     Song_Title          VARCHAR2(60) NOT NULL,
     Profession_Skills   VARCHAR2(60) NOT NULL,
     Telephone_Number    VARCHAR2(20) NOT NULL,
     Email               VARCHAR2(60) NOT NULL,
     Contract           VARCHAR2(100) NOT NULL,
     Company_ID   INT(15)  NOT NULL,
FOREIGN KEY (Company_ID) REFERENCES Music_Company(Company_ID));


-- Music Company is a stong entity
CREATE TABLE Music_Company
    (Company_ID          INT(15) PRIMARY KEY,
     Company_Name        VARCHAR2(50)   NOT NULL,
     Telephone_Number    VARCHAR2(20) NOT NULL,
     Email               VARCHAR2(60) NOT NULL,
CONSTRAINT Music_Company UNIQUE (Company_Name));


--Stage is a srong entity ...
CREATE TABLE Stage
    (Stage_ID  INT(15)  PRIMARY KEY,
     Stage_Name VARCHAR2(50)   NOT NULL,
     Location  VARCHAR2(80) NOT NULL,
     Capacity  INT(8)   CHECK (Capacity > 0)   NOT NULL,
     Company_ID  INT(15)  NOT NULL,
FOREIGN KEY (Company_ID) REFERENCES Music_Company(Company_ID));


-- again Concert is a strong entity
--
CREATE TABLE Concert
    (Concert_ID   INT(15) PRIMARY KEY,
     Concert_Name   VARCHAR2(60)   NOT NULL,
     Concert_Date   DATE           NOT NULL,
     Start_Time  TIME     NOT NULL,
     End_Time  TIME     NOT NULL,
     Stage_ID   INT(11)       NOT NULL,
     Artist_ID  INT(11)       NOT NULL,
CONSTRAINT Concert_Time_CK CHECK (End_Time > Start_Time),
FOREIGN KEY (Stage_ID) REFERENCES Stage(Stage_ID),
FOREIGN KEY (Artist_ID) REFERENCES Artist(Artist_ID));


-- here ticket is a weak entity 
--it has 2 primary keys , but one of them is FK as well
CREATE TABLE Ticket
    (Concert_ID  INT(15)  PRIMARY KEY,
     Ticket_Number INT(15) PRIMARY KEY,
     Ticket_Type   VARCHAR2(20)   DEFAULT 'Standard'  CHECK (Ticket_Type IN ('Standard', 'VIP', 'Student')),
     Ticket_Price        DECIMAL(8,2)   CHECK (Ticket_Price >= 0),
     Audience_ID    INT(15)       NOT NULL,
FOREIGN KEY (Concert_ID) REFERENCES Concert(Concert_ID),
FOREIGN KEY (Audience_ID) REFERENCES Audience(Audience_ID));


--it is a strong entity
CREATE TABLE Audience
    (Audience_ID INT(15) PRIMARY KEY,
     First_Name  VARCHAR2(30)   NOT NULL,
     Last_Name VARCHAR2(30)   NOT NULL,
    );
