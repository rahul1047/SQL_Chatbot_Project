-- create database chatbot_db;

-- use chatbot_db;

-- CREATE TABLE user_submissions (
--     id BIGINT AUTO_INCREMENT PRIMARY KEY,
--     user_id BIGINT,
--     question_id INT,
--     points INT,
--     submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     username VARCHAR(50)
-- );

-- select * from user_submissions

-- --------------
-- My Solutions
-- --------------

-- select count(distinct username) from user_submissions;

-- Q.1 List all distinct users and their stats (return user_name, total_submissions, points earned)

-- SELECT
-- 	username,
--     COUNT(id) AS Total_Submission,
--     SUM(points) AS points_earned
-- FROM user_submissions
-- GROUP BY username
-- ORDER BY Total_Submission desc;

-- Q.2 Calculate the daily average points for each user.
-- > each day
-- > each user and their daily avg points
-- > group by day and user

-- select 
-- 	-- extract(day from submitted_at) as day,
--     DATE_FORMAT(submitted_at, '%d-%m') AS day,
--     username,
--     avg(points) as daily_avg_points
-- from user_submissions
-- GROUP BY day, username
-- order by username;

-- Q.3 Find the top 3 users with the most correct submissions for each day.
-- > each day
-- > most correct submissions

-- WITH daily_submissions AS (
--   SELECT 
--     DATE_FORMAT(submitted_at, '%d-%m') AS daily,
--     username,
--     SUM(CASE 
--       WHEN points > 0 THEN 1 ELSE 0
--     END) AS correct_submissions
--   FROM user_submissions
--   GROUP BY daily, username
-- ),
-- users_rank AS (
--   SELECT 
--     daily,
--     username,
--     correct_submissions,
--     DENSE_RANK() OVER (
--       PARTITION BY daily 
--       ORDER BY correct_submissions DESC
--     ) AS user_rank 
--   FROM daily_submissions
-- )
-- SELECT 
--   daily,
--   username,
--   correct_submissions
-- FROM users_rank
-- WHERE user_rank <= 3;

-- Q.4 Find the top 5 users with the highest number of incorrect submissions.

-- SELECT 
--     username,
--     SUM(CASE
--         WHEN points < 0 THEN 1 ELSE 0
--     END) AS incorrect_submissions,

--     SUM(CASE 
--         WHEN points > 0 THEN 1 ELSE 0
--     END) AS correct_submissions,

--     SUM(CASE 
--         WHEN points < 0 THEN points ELSE 0
--     END) AS incorrect_submission_points,

--     SUM(CASE 
--         WHEN points > 0 THEN points ELSE 0 
--     END) AS correct_submission_points,

--     SUM(points) AS points_earned

-- FROM user_submissions
-- GROUP BY username
-- ORDER BY incorrect_submissions DESC
-- LIMIT 5;

-- Q.5 Find the top 10 performers for each week.
-- select * from user_submissions

SELECT *
FROM (
    SELECT 
        WEEK(submitted_at) AS week_no,
        username,
        SUM(points) AS total_points_earned,
        DENSE_RANK() OVER (
            PARTITION BY WEEK(submitted_at)
            ORDER BY SUM(points) DESC
        ) AS user_rank  -- changed alias from 'rank' to 'user_rank'
    FROM user_submissions
    GROUP BY week_no, username
    ORDER BY week_no, user_rank
) AS weekly_ranks  -- added alias for the subquery
WHERE user_rank <= 10;



