CREATE TABLE W3Schools(
	S_no INT PRIMARY KEY,
	Title VARCHAR(100) NOT NULL,
	Path VARCHAR(100) NOT NULL,
	Score INT NOT NULL,
	Section VARCHAR(100) NOT NULL,
	CourseName VARCHAR(50) NOT NULL,
	Full_URL VARCHAR(200) NOT NULL

	
)
;


DROP TABLE W3Schools;

SELECT * FROM W3Schools;

---------BASIC Quries----------

--Q1. How many pages are there in total?

SELECT COUNT(*) FROM W3SChools;


--Q2. How many unique sections are there?

SELECT COUNT(DISTINCT(section)) FROM W3Schools;


--Q3. List all unique sections.

SELECT DISTINCT(section) FROM W3Schools;



---------Score Based Queries -----------

--Q1. What are the top 20 pages by Score?

SELECT Section, Title, Score, Full_URL FROM W3Schools ORDER BY score 
LIMIT 20;


--Q2. What is the average score for each section?

SELECT section, AVG(score) as avg_score FROM w3schools GROUP BY section
ORDER BY avg_Score DESC;


--Q3. What is the highest score in each section?

SELECT section, MAX(score) as max_score FROM w3schools GROUP BY section
ORDER BY max_Score DESC;


--Q3. What is the lowest score in each section?

SELECT section, MIN(score) as min_score FROM w3schools GROUP BY section
ORDER BY min_Score DESC;


--Q4. How many pages have a score >= 90?

SELECT COUNT(*) FROM w3schools WHERE score >= 90;


-------Title or URL-Based Queries------------

--Q1. Find all pages with "CSS" in the title.

SELECT * FROM W3Schools WHERE title LIKE '%CSS%';


--Q2. Find pages whose Full_URL contains "sql"

SELECT * FROM W3Schools WHERE Full_URL LIKE '%sql%';



---------Advanced Aggregation -----------------

--Q1. Find the section with the most pages.

SELECT Section, COUNT(section)as most_pages FROM W3Schools GROUP BY section ORDER BY most_pages DESC 
LIMIT 1;


--Q2. Find sections where the average score is below 70.

SELECT Section, AVG(Score) as avg_score FROM W3Schools GROUP BY section
HAVING AVG(Score) < 70;


--Q3. Find the top 5 pages in each section.

SELECT *
FROM (
    SELECT *,
        ROW_NUMBER() OVER (PARTITION BY Section ORDER BY Score DESC) AS rn
    FROM W3Schools
) sub
WHERE rn <= 5;


--Q4. Show total score per section.

SELECT Section, SUM(Score) as total_score FROM W3Schools GROUP BY Section ORDER BY total_score DESC ;


--Q5. Show score distribution (how many pages fall into score buckets)

SELECT
    CASE
        WHEN Score >= 90 THEN '90-100'
        WHEN Score >= 80 THEN '80-89'
        WHEN Score >= 70 THEN '70-79'
        ELSE 'Below 70'
    END AS Score_Range,
    COUNT(*) AS Count
FROM W3Schools
GROUP BY Score_Range;