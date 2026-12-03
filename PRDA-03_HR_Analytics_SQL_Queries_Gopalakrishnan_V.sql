-- HR Analytics Capstone | Project ID: PRDA-03 | Gopalakrishnan V
-- DataMites Certified Data Analyst
-- Validation and initial analysis queries on the HR table (MySQL)

USE project_hr_analytics;

SHOW TABLES;
SELECT *
FROM HR
LIMIT 10;
SELECT COUNT(*) AS total_records
FROM HR;
DESCRIBE HR;

SELECT id, COUNT(*) AS duplicate_count
FROM HR
GROUP BY id
HAVING COUNT(*) > 1;

SELECT
    SUM(id IS NULL) AS missing_id,
    SUM(gender IS NULL) AS missing_gender,
    SUM(Age IS NULL) AS missing_age,
    SUM(department IS NULL) AS missing_department,
    SUM(jobtitle IS NULL) AS missing_jobtitle,
    SUM(location IS NULL) AS missing_location,
    SUM(hire_date IS NULL) AS missing_hire_date,
    SUM(termdate IS NULL) AS missing_termdate
FROM HR;

SELECT gender, COUNT(*) AS employee_count
FROM HR
GROUP BY gender;

SELECT location, COUNT(*) AS employee_count
FROM HR
GROUP BY location;

-- 1. Average age
SELECT ROUND(AVG(Age), 2) AS average_age
FROM HR;

-- 2. Work location percentages
SELECT
    location,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM HR), 2) AS percentage
FROM HR
GROUP BY location;

-- 3. Employees by year of hire
SELECT
    YEAR(STR_TO_DATE(hire_date, '%d-%m-%Y')) AS hire_year,
    COUNT(*) AS employees_hired
FROM HR
GROUP BY YEAR(STR_TO_DATE(hire_date, '%d-%m-%Y'))
ORDER BY hire_year;

-- 4. Employees by department
SELECT
    department,
    COUNT(*) AS employee_count
FROM HR
GROUP BY department
ORDER BY employee_count DESC;

-- 5. Employees by state
SELECT
    location_state,
    COUNT(*) AS employee_count
FROM HR
GROUP BY location_state
ORDER BY employee_count DESC;

-- 6. Employees by race
SELECT
    race,
    COUNT(*) AS employee_count
FROM HR
GROUP BY race
ORDER BY employee_count DESC;

-- Additional feature analysis
-- 7. Top 10 job titles
SELECT jobtitle, COUNT(*) AS employee_count
FROM HR
GROUP BY jobtitle
ORDER BY employee_count DESC
LIMIT 10;

-- 8. Employees by city
SELECT location_city, COUNT(*) AS employee_count
FROM HR
GROUP BY location_city
ORDER BY employee_count DESC;

-- 9. Employees with and without a termination date
SELECT
    CASE WHEN termdate IS NULL OR termdate = '' THEN 'No termdate'
         ELSE 'Has termdate' END AS status,
    COUNT(*) AS employee_count
FROM HR
GROUP BY status;

-- 10. Age groups
SELECT
    CASE WHEN Age < 25 THEN 'Under 25'
         WHEN Age BETWEEN 25 AND 34 THEN '25-34'
         WHEN Age BETWEEN 35 AND 44 THEN '35-44'
         WHEN Age BETWEEN 45 AND 54 THEN '45-54'
         ELSE '55 and over' END AS age_group,
    COUNT(*) AS employee_count
FROM HR
GROUP BY age_group
ORDER BY MIN(Age);
