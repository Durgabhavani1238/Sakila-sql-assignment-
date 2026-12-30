-- Sakila SQL Practice Assignment 2 (Questions 1-7)
-- All statements are read-only. Run the script in MySQL Workbench.
USE sakila;

-- Question 01a
-- Identify duplicate customers without using customer_id.
-- Customer identity is defined as the same first name, last name and email. No ID is used to
-- detect duplicates. If no groups match, there are also no exact duplicates across all non-
-- ID columns.
SELECT first_name,
       last_name,
       email,
       COUNT(*) AS duplicate_count
FROM customer
GROUP BY first_name, last_name, email
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC, first_name, last_name, email;

-- Question 01b
-- Count duplicate groups (a single-row confirmation of Question 1).
SELECT COUNT(*) AS duplicate_groups
FROM (
    SELECT first_name, last_name, email
    FROM customer
    GROUP BY first_name, last_name, email
    HAVING COUNT(*) > 1
) AS duplicate_customers;

-- Question 02a
-- Count all occurrences of letter 'a' across all film descriptions.
-- Case-insensitive count; uppercase A and lowercase a are both included.
SELECT COALESCE(SUM(
        CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'a', ''))
    ), 0) AS a_count
FROM film;

-- Question 02b
-- Count occurrences of letter 'a' in each film description.
SELECT film_id, title,
       CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'a', '')) AS a_count
FROM film
ORDER BY film_id;

-- Question 03a
-- Count the total occurrences of each vowel (a, e, i, o, u) across the film descriptions.
-- Case-insensitive; y is not included as a vowel.
SELECT COALESCE(SUM(
        CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'a', ''))
    ), 0) AS a_count,
       COALESCE(SUM(
        CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'e', ''))
    ), 0) AS e_count,
       COALESCE(SUM(
        CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'i', ''))
    ), 0) AS i_count,
       COALESCE(SUM(
        CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'o', ''))
    ), 0) AS o_count,
       COALESCE(SUM(
        CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'u', ''))
    ), 0) AS u_count
FROM film;

-- Question 03b
-- Count each vowel separately for every film description.
SELECT film_id, title,
       CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'a', '')) AS a_count,
       CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'e', '')) AS e_count,
       CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'i', '')) AS i_count,
       CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'o', '')) AS o_count,
       CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'u', '')) AS u_count
FROM film
ORDER BY film_id;

-- Question 04a
-- Show total payments made by each customer, month-wise.
-- Months are grouped by both year and month so different years are not combined. Only
-- periods with a payment are shown.
SELECT customer_id,
       YEAR(payment_date) AS payment_year,
       MONTH(payment_date) AS payment_month,
       COUNT(*) AS payment_count,
       SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id, YEAR(payment_date), MONTH(payment_date)
ORDER BY customer_id, payment_year, payment_month;

-- Question 04b
-- Show total payments made by each customer, year-wise.
SELECT customer_id,
       YEAR(payment_date) AS payment_year,
       COUNT(*) AS payment_count,
       SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id, YEAR(payment_date)
ORDER BY customer_id, payment_year;

-- Question 04c
-- Show total payments made by each customer, week-wise.
-- ISO weeks begin on Monday. The ISO week-year is kept with the week number; week_start is
-- the corresponding Monday.
SELECT customer_id,
       YEARWEEK(payment_date, 3) AS iso_year_week,
       DATE_SUB(DATE(payment_date),
                INTERVAL WEEKDAY(payment_date) DAY) AS week_start,
       COUNT(*) AS payment_count,
       SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id, iso_year_week, week_start
ORDER BY customer_id, iso_year_week;

-- Question 05
-- Check whether a given year is a leap year using a hardcoded date, without a Sakila table.
-- Change the hardcoded date in all occurrences to test another year. Years divisible by 400
-- are leap years; otherwise a year must be divisible by 4 but not 100.
SELECT '2024-01-01' AS given_date,
       YEAR('2024-01-01') AS given_year,
       CASE
           WHEN MOD(YEAR('2024-01-01'), 400) = 0
             OR (MOD(YEAR('2024-01-01'), 4) = 0
                 AND MOD(YEAR('2024-01-01'), 100) <> 0)
           THEN 'Leap Year'
           ELSE 'Not a Leap Year'
       END AS leap_year_status;

-- Question 06
-- Display the number of days remaining in the current year from today.
-- Remaining days excludes today; the result changes on the date when the query is executed.
SELECT CURDATE() AS today,
       CONCAT(YEAR(CURDATE()), '-12-31') AS year_end,
       DATEDIFF(CONCAT(YEAR(CURDATE()), '-12-31'),
                CURDATE()) AS days_remaining;

-- Question 07
-- Display quarter number (Q1, Q2, Q3, Q4) for the payment dates in the payment table.
-- Each payment is displayed; Q1 = Jan–Mar, Q2 = Apr–Jun, Q3 = Jul–Sep, Q4 = Oct–Dec.
SELECT payment_id,
       payment_date,
       CONCAT('Q', QUARTER(payment_date)) AS payment_quarter
FROM payment
ORDER BY payment_id;

