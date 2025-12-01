CREATE DATABASE healthDB;
USE healthDB;

-- SQL Analysis
-- Count total Good, Average & Poor health status
SELECT health_status, COUNT(*) AS total_people
FROM health_tracker
GROUP BY health_status;
-- People who walk more than 8000 steps (more active)
SELECT COUNT(*) AS active_people
FROM health_tracker
WHERE steps > 8000;
-- People with high stress leve
SELECT COUNT(*) AS high_stress
FROM health_tracker
WHERE stress_level = 'High';
-- Categorize sleep hours: Low, Medium, High
SELECT
  CASE
    WHEN sleep_hours < 5 THEN 'Low'
    WHEN sleep_hours BETWEEN 5 AND 7 THEN 'Medium'
    ELSE 'High'
  END AS sleep_category,
  COUNT(*) AS total_people
FROM health_tracker
GROUP BY sleep_category;
-- Compare average steps by health status
SELECT health_status, AVG(steps) AS avg_steps
FROM health_tracker
GROUP BY health_status;
-- Check for missing values
SELECT COUNT(*)
FROM health_tracker
WHERE water_intake IS NULL;
-- People with high stress but low sleep
SELECT id_num, stress_level, sleep_hours
FROM health_tracker
WHERE stress_level='High'
AND sleep_hours < (
   SELECT AVG(sleep_hours) FROM health_tracker
);
-- Total workout minutes grouped by health status
SELECT health_status, SUM(workout_minutes) AS total_workout
FROM health_tracker
GROUP BY health_status;
-- Person with highest steps (most active)
SELECT id_num, steps
FROM health_tracker
ORDER BY steps DESC
LIMIT 1;
-- Rank people by workout minutes (Window Function)
SELECT 
 id_num,
 workout_minutes,
 DENSE_RANK() OVER (ORDER BY workout_minutes DESC) AS rank_workout
FROM health_tracker;





