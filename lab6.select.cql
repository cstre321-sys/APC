// APC 410
// Lab 6
// Cassie Stremkowski

USE lab6_cycling;

/*
SELECT * FROM birthday_list;
SELECT * FROM cyclist_base;
SELECT * FROM cyclist_career_teams;
SELECT * FROM cyclist_category;
SELECT * FROM cyclist_expenses;
SELECT * FROM cyclist_id;
SELECT * FROM cyclist_name;
SELECT * FROM cyclist_races;
SELECT * FROM cyclist_stats;
SELECT * FROM cyclist_teams;
SELECT * FROM popular_count;
SELECT * FROM race_times;
SELECT * FROM race_winners;
SELECT * FROM rank_by_year_and_name;
SELECT * FROM team_average;
SELECT * FROM upcoming_calendar;
SELECT * FROM comments;
SELECT * FROM events;
SELECT * FROM calendar;
SELECT * FROM country_flag; 
*/

// Q1: List the 2017 road cycling races starting between March 1st, 2017 and April 1st, 2017
// Write your SELECT statement below this line to answer the query Q1

SELECT 
Year,
Discipline,
Start_Month,
	Start_Day,
	Race
FROM events
WHERE Year = 2017 AND Discipline = 'Road'
	AND (Start_Month, Start_Day) < (4, 1)
	AND (Start_Month, Start_Day) > (3, 1);


// Q2: List the top 2 cyclists for each race in 2015
// Write your SELECT statement below this line to answer the query Q2

SELECT race_year,
race_name,
rank,
cyclist_name
 FROM rank_by_year_and_name
 WHERE race_year = 2015
 AND rank <= 2
 ALLOW FILTERING;

// Q3: List the top 2 cyclist for each race in each year
// Write your SELECT statement below this line to answer the query Q3

SELECT race_year,
race_name,
rank,
cyclist_name
 FROM rank_by_year_and_name
 WHERE rank <= 2
 ALLOW FILTERING;


// Q4: List the cyclists whose nation is "NETHERLANDS"
// Write your SELECT statement below this line to answer the query Q4

SELECT cyclist_name,
blist_
FROM birthday_list
WHERE blist_nation='NETHERLANDS';

// Q5: List the lastnames of the cyclists whose category is "One-day-races"
// Write your SELECT statement below this line to answer the query Q5

SELECT 
category,
lastname
FROM cyclist_category
WHERE category = 'One-day-races';


// Q6: List the average spent amount by the cyclist "Paolo TIRALONGO"
// Write your SELECT statement below this line to answer the query Q6

SELECT 
cyclist_name,
AVG(amount) AS "average spent amount"
FROM cyclist_expenses
WHERE cyclist_name = 'Paolo TIRALONGO';

// Q7: List the total points of cyclists whose category is "Time-trial"
// Write your SELECT statement below this line to answer the query Q7

SELECT
category,
    SUM(points) AS "total points"
FROM cyclist_category
WHERE category = 'Time-trial'
GROUP BY category;

// Q8: List the number of cyclists in France
// Write your SELECT statement below this line to answer the query Q8

SELECT
    COUNT(*) AS "number of cyclists"
FROM birthday_list
WHERE blist_nation = 'FRANCE';