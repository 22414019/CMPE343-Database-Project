SELECT Concert_ID,
       Ticket_Number,
       Ticket_Type AS Ticket_Category,
       Ticket_Price + 15.00 AS Total_With_Fee
FROM Ticket
WHERE Ticket_Type IN ('VIP', 'Student')
  AND Ticket_Price BETWEEN 30.00 AND 150.00
ORDER BY Total_With_Fee DESC, Concert_ID ASC;


SELECT DISTINCT Concert_Date
FROM Concert
WHERE Concert_Date <> DATE '2027-06-15'
ORDER BY Concert_Date ASC;


SELECT Artist_ID,
       First_Name,
       Last_Name,
       Profession_Skills
FROM Artist
WHERE Last_Name LIKE '_a%'
  AND Profession_Skills LIKE '%Rapper%';


SELECT Concert_ID,
       Ticket_Number,
       Ticket_Type,
       Ticket_Price
FROM Ticket
WHERE Ticket_Price IS NOT NULL
  AND (Ticket_Type = 'VIP' OR Ticket_Price < 40.00)
ORDER BY Concert_ID, Ticket_Number;


SELECT Concert_ID,
       Concert_Name,
       Concert_Date,
       Stage_ID
FROM Concert
WHERE Stage_ID NOT IN (2, 4)
  AND Concert_ID NOT BETWEEN 3 AND 7
ORDER BY Concert_Date, Start_Time;


SELECT Artist_ID,
       CONCAT(
           UPPER(SUBSTR(First_Name, 1, 1)),
           LOWER(SUBSTR(First_Name, 2)),
           ' ',
           UPPER(SUBSTR(Last_Name, 1, 1)),
           LOWER(SUBSTR(Last_Name, 2))
       ) AS Artist_Full_Name,
       UPPER(Song_Title) AS Loud_Song_Title,
       LOWER(Profession_Skills) AS Lower_Skills
FROM Artist
WHERE LOWER(Profession_Skills) LIKE '%dj%';


SELECT Stage_ID,
       TRIM(BOTH ' ' FROM Stage_Name) AS Clean_Stage_Name,
       REPLACE(Location, 'Festival Area', 'Zone') AS Short_Location,
       LPAD(CAST(Capacity AS CHAR), 6, '0') AS Padded_Capacity,
       RPAD(SUBSTR(Stage_Name, 1, 8), 10, '.') AS Preview_Code,
       CHAR_LENGTH(Stage_Name) AS Name_Length
FROM Stage
ORDER BY Capacity DESC;


SELECT Concert_ID,
       Ticket_Number,
       Ticket_Price,
       ROUND(Ticket_Price * 1.075, 2) AS Rounded_With_Tax,
       TRUNC(Ticket_Price * 1.075, 2) AS Truncated_With_Tax,
       MOD(Ticket_Number, 2) AS Ticket_Parity
FROM Ticket
ORDER BY Concert_ID, Ticket_Number;


SELECT Concert_ID,
       Concert_Name,
       Concert_Date,
       DATEDIFF(Concert_Date, CURDATE()) AS Days_Until_Concert,
       DATE_ADD(Concert_Date, INTERVAL 7 DAY) AS One_Week_After_Concert,
       TIMESTAMPDIFF(MINUTE, Start_Time, End_Time) AS Duration_Minutes
FROM Concert
ORDER BY Concert_Date, Start_Time;


SELECT Concert_ID,
       Concert_Name,
       Concert_Date,
       EXTRACT(YEAR  FROM Concert_Date)::INT AS Concert_Year,
       EXTRACT(MONTH FROM Concert_Date)::INT AS Concert_Month,
       EXTRACT(DAY   FROM Concert_Date)::INT AS Concert_Day,
       EXTRACT(WEEK  FROM Concert_Date)::INT AS Concert_Week,
       Concert_Date - DATE '2027-06-01'      AS Days_From_June_1
FROM Concert
ORDER BY Concert_Date;


SELECT Concert_ID,
       Concert_Name,
       Concert_Date,
       Concert_Date - INTERVAL '3 days' AS Preparation_Date,
       Start_Time
FROM Concert
WHERE Concert_Date IS NOT NULL
ORDER BY Preparation_Date ASC;


SELECT c.Concert_ID,
       c.Concert_Name,
       c.Concert_Date,
       c.Start_Time,
       CONCAT(a.First_Name, ' ', a.Last_Name) AS Artist_Name,
       a.Song_Title,
       s.Stage_Name,
       s.Capacity
FROM Concert c
INNER JOIN Artist a
    ON c.Artist_ID = a.Artist_ID
INNER JOIN Stage s
    ON c.Stage_ID = s.Stage_ID
ORDER BY c.Concert_Date, c.Start_Time;


SELECT Artist_ID,
       CONCAT(First_Name, ' ', Last_Name) AS Artist_Name,
       Company_ID,
       Company_Name,
       Stage_Name,
       Capacity
FROM Artist
INNER JOIN Music_Company
    USING (Company_ID)
INNER JOIN Stage
    USING (Company_ID)
ORDER BY Company_ID, Artist_ID;


SELECT Audience_ID,
       First_Name,
       Last_Name,
       Concert_ID,
       Ticket_Number,
       Ticket_Type,
       Ticket_Price
FROM Audience
NATURAL JOIN Ticket
ORDER BY Audience_ID, Concert_ID, Ticket_Number;


SELECT t.Concert_ID,
       t.Ticket_Number,
       UPPER(t.Ticket_Type) AS Ticket_Tier,
       CONCAT('$', TO_CHAR(t.Ticket_Price, 'FM999,999,990.00')) AS Formatted_Price,
       CONCAT(au.First_Name, ' ', au.Last_Name) AS Attendee_Name,
       c.Concert_Name,
       CONCAT(ar.First_Name, ' ', ar.Last_Name) AS Headliner,
       s.Stage_Name
FROM Ticket t
INNER JOIN Audience au  
    ON t.Audience_ID = au.Audience_ID
INNER JOIN Concert c
    ON t.Concert_ID = c.Concert_ID
INNER JOIN Artist ar
    ON c.Artist_ID = ar.Artist_ID
INNER JOIN Stage s
    ON c.Stage_ID = s.Stage_ID
WHERE t.Ticket_Price >= 50.00
ORDER BY t.Concert_ID, t.Ticket_Number;


SELECT Artist_ID,
       UPPER(
           CONCAT(
               SUBSTR(Last_Name, 1, 6),
               '_',
               REPLACE(Song_Title, ' ', '_')
           )
       ) AS Stage_Tag,
       CHAR_LENGTH(Song_Title) AS Song_Title_Length
FROM Artist
ORDER BY Artist_ID;
