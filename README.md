# Music Festival & Concert Management

Group project for **CMPE343 – Database Management Systems and Programming I** (Cyprus International University, Fall 2026–2027).

The project designs and implements a relational database that manages a music festival: music companies, artists, stages, concerts, audience members and ticket sales.

## Database

- **Platform:** Supabase (cloud PostgreSQL)
- **Tables (6):** `Music_Company`, `Artist`, `Stage`, `Audience`, `Concert`, `Ticket`

| Table | Primary key | Foreign keys |
|---|---|---|
| Music_Company | Company_ID | – |
| Artist | Artist_ID | Company_ID → Music_Company |
| Stage | Stage_ID | Company_ID → Music_Company |
| Audience | Audience_ID | – |
| Concert | Concert_ID | Stage_ID → Stage, Artist_ID → Artist |
| Ticket | (Concert_ID, Ticket_Number) | Concert_ID → Concert, Audience_ID → Audience |

Constraints used: `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`, `DEFAULT`, `NOT NULL`.

## Repository contents

- `SQL/` – DDL (CREATE TABLE), DML (INSERT / UPDATE / DELETE) and the 16 SQL queries
- `README.md` – this file

## How to run

1. Create a project on [Supabase](https://supabase.com) and open the **SQL Editor**.
2. Run the DDL script first, then the DML script (parent tables are inserted before child tables).
3. Run the queries; each one is numbered (`-- Q1` … `-- Q17`) with a short explanation.

## Team

| Name | Student ID | Contribution |
|---|---|---|
| Ahmed Elhassan | 22412998 | SQL queries |
| Diaaldin Ahmed | 22313673 | Documentation |
| Ohida Almakashir | 22322804 | DML |
| Omar Gliwan | 22414019 |Tested the SQL code  and took the screenshots |
| Mohammed Hassan | 22327434 | DDL |

## AI usage

The project PowerPoint report was created with the help of an AI assistant (Claude, by Anthropic). The database design, SQL code and data were prepared by the team.
