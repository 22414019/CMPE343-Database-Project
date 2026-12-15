-- Q1: Lists each distinct concert date except 2027-06-15, sorted from earliest to latest.
SELECT DISTINCT Concert_Date
FROM Concert
WHERE Concert_Date <> DATE '2027-06-15'
ORDER BY Concert_Date ASC;


-- Q2: Finds artists whose last name has 'a' as its second letter and whose profession contains 'Rapper' (LIKE with _ and % wildcards).
SELECT Artist_ID,
       First_Name,
       Last_Name,
       Profession_Skills
FROM Artist
WHERE Last_Name LIKE '_a%'
  AND Profession_Skills LIKE '%Rapper%';


-- Q3: Shows tickets that are VIP or cost less than $40, skipping tickets with no price.
SELECT Concert_ID,
       Ticket_Number,
       Ticket_Type,
       Ticket_Price
FROM Ticket
WHERE Ticket_Price IS NOT NULL
  AND (Ticket_Type = 'VIP' OR Ticket_Price < 40.00)
ORDER BY Concert_ID, Ticket_Number;


-- Q4: Shows concerts that are NOT on stages 2 or 4 and whose ID is NOT between 3 and 7, ordered by date and start time.
SELECT Concert_ID,
       Concert_Name,
       Concert_Date,
       Stage_ID
FROM Concert
WHERE Stage_ID NOT IN (2, 4)
  AND Concert_ID NOT BETWEEN 3 AND 7
ORDER BY Concert_Date, Start_Time;


-- Q5: Formats the names of DJ artists: capitalises first and last name (UPPER, LOWER, SUBSTR, CONCAT), upper-cases the song title and lower-cases the profession.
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


-- Q6: Cleans and formats stage data: TRIM the name, REPLACE 'Festival Area' with 'Zone', zero-pad the capacity to 6 digits (LPAD),
-- build an 8-character preview code (RPAD) and count the name length (CHAR_LENGTH). Largest stage first.
SELECT Stage_ID,
       TRIM(BOTH ' ' FROM Stage_Name) AS Clean_Stage_Name,
       REPLACE(Location, 'Festival Area', 'Zone') AS Short_Location,
       LPAD(CAST(Capacity AS VARCHAR), 6, '0') AS Padded_Capacity,
       RPAD(SUBSTR(Stage_Name, 1, 8), 10, '.') AS Preview_Code,
       CHAR_LENGTH(Stage_Name) AS Name_Length
FROM Stage
ORDER BY Capacity DESC;


-- Q7: Calculates each ticket price with 7.5% tax, rounded (ROUND) and truncated (TRUNC) to 2 decimals, plus the ticket number parity (MOD: 0 = even, 1 = odd).
SELECT Concert_ID,
       Ticket_Number,
       Ticket_Price,
       ROUND(Ticket_Price * 1.075, 2) AS Rounded_With_Tax,
       TRUNC(Ticket_Price * 1.075, 2) AS Truncated_With_Tax,
       MOD(Ticket_Number, 2) AS Ticket_Parity
FROM Ticket
ORDER BY Concert_ID, Ticket_Number;


-- Q8: Date arithmetic on concerts: days from today until the concert, the date one week after it, and the concert duration in minutes.
SELECT Concert_ID,
       Concert_Name,
       Concert_Date,
       (Concert_Date - CURRENT_DATE) AS Days_Until_Concert,
       (Concert_Date + INTERVAL '7 day')::date AS One_Week_After_Concert,
       (EXTRACT(EPOCH FROM (End_Time - Start_Time)) / 60)::int AS Duration_Minutes
FROM Concert
ORDER BY Concert_Date, Start_Time;


-- Q9: Splits each concert date into year, month, day and week number (EXTRACT) and counts the days since June 1, 2027.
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


-- Q10: Calculates a preparation date 3 days before each concert, ordered from the earliest preparation date.
SELECT Concert_ID,
       Concert_Name,
       Concert_Date,
       Concert_Date - INTERVAL '3 days' AS Preparation_Date,
       Start_Time
FROM Concert
WHERE Concert_Date IS NOT NULL
ORDER BY Preparation_Date ASC;


-- Q11: Concert line-up: joins Concert, Artist and Stage to show who performs, which song and on which stage, ordered by date and time.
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


-- Q12: Joins Artist, Music_Company and Stage on Company_ID (JOIN ... USING) to show each artist with their company's stage and its capacity.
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


-- Q13: Shows which audience member holds which ticket, using NATURAL JOIN on the common column Audience_ID.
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


-- Q14: Joins Ticket, Audience, Concert, Artist and Stage to list tickets that cost $50 or more with a formatted price ($ and thousands separator), the attendee, the concert, the headliner and the stage.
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


-- Q15: Builds a stage tag for each artist from the first 6 letters of the last name plus the song title with underscores, in upper case, and shows the song title length.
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


-- Q16: Lists VIP and Student tickets priced between $30 and $150 and adds a $15 service fee, sorted by the highest total first.
SELECT Concert_ID,
       Ticket_Number,
       Ticket_Type AS Ticket_Category,
       Ticket_Price + 15.00 AS Total_With_Fee
FROM Ticket
WHERE Ticket_Type IN ('VIP', 'Student')
  AND Ticket_Price BETWEEN 30.00 AND 150.00
ORDER BY Total_With_Fee DESC, Concert_ID ASC;


-- Q17: Shows tickets priced above the overall average ticket price.
SELECT Concert_ID,
       Ticket_Number,
       Ticket_Type,
       Ticket_Price
FROM   Ticket
WHERE  Ticket_Price >
       (SELECT AVG(Ticket_Price)
        FROM   Ticket);
