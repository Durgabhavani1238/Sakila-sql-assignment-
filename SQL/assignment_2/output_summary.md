# Assignment 2 — Query Answers and Outputs

Executed on MySQL Community Server 8.4.8 with Sakila sample data. Each CSV includes all returned rows; previews below show the first five rows for large results. Numbered CSV parts together form a complete result. SQL NULL values are written as `NULL`. No customer names or email addresses are exposed in these outputs.

## Question 01A
Identify duplicate customers without using customer_id.

```sql
SELECT first_name,
       last_name,
       email,
       COUNT(*) AS duplicate_count
FROM customer
GROUP BY first_name, last_name, email
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC, first_name, last_name, email;
```

**Rows returned:** 0

CSV: [Q01A_duplicate_customers.csv](outputs/Q01A_duplicate_customers.csv) (0 rows)

No duplicate groups matched. This is a valid empty result.

**Note:** Customer identity is defined as the same first name, last name and email. No ID is used to detect duplicates. If no groups match, there are also no exact duplicates across all non-ID columns.

## Question 01B
Count duplicate groups (a single-row confirmation of Question 1).

```sql
SELECT COUNT(*) AS duplicate_groups
FROM (
    SELECT first_name, last_name, email
    FROM customer
    GROUP BY first_name, last_name, email
    HAVING COUNT(*) > 1
) AS duplicate_customers;
```

**Rows returned:** 1

CSV: [Q01B_duplicate_group_count.csv](outputs/Q01B_duplicate_group_count.csv) (1 rows)

| duplicate_groups |
| --- |
| 0 |

## Question 02A
Count all occurrences of letter 'a' across all film descriptions.

```sql
SELECT COALESCE(SUM(
        CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'a', ''))
    ), 0) AS a_count
FROM film;
```

**Rows returned:** 1

CSV: [Q02A_letter_a_total.csv](outputs/Q02A_letter_a_total.csv) (1 rows)

| a_count |
| --- |
| 11492 |

**Note:** Case-insensitive count; uppercase A and lowercase a are both included.

## Question 02B
Count occurrences of letter 'a' in each film description.

```sql
SELECT film_id, title,
       CHAR_LENGTH(LOWER(COALESCE(description, '')))
         - CHAR_LENGTH(REPLACE(LOWER(COALESCE(description, '')), 'a', '')) AS a_count
FROM film
ORDER BY film_id;
```

**Rows returned:** 1,000

CSV: [Q02B_letter_a_by_film.csv](outputs/Q02B_letter_a_by_film.csv) (1,000 rows)

| film_id | title | a_count |
| --- | --- | --- |
| 1 | ACADEMY DINOSAUR | 13 |
| 2 | ACE GOLDFINGER | 14 |
| 3 | ADAPTATION HOLES | 12 |
| 4 | AFFAIR PREJUDICE | 12 |
| 5 | AFRICAN EGG | 9 |

Showing the first 5 of 1,000 rows. See the CSV files for the full result.

## Question 03A
Count the total occurrences of each vowel (a, e, i, o, u) across the film descriptions.

```sql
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
```

**Rows returned:** 1

CSV: [Q03A_vowels_total.csv](outputs/Q03A_vowels_total.csv) (1 rows)

| a_count | e_count | i_count | o_count | u_count |
| --- | --- | --- | --- | --- |
| 11492 | 5944 | 4938 | 5915 | 3191 |

**Note:** Case-insensitive; y is not included as a vowel.

## Question 03B
Count each vowel separately for every film description.

```sql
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
```

**Rows returned:** 1,000

CSV: [Q03B_vowels_by_film.csv](outputs/Q03B_vowels_by_film.csv) (1,000 rows)

| film_id | title | a_count | e_count | i_count | o_count | u_count |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | ACADEMY DINOSAUR | 13 | 8 | 8 | 3 | 1 |
| 2 | ACE GOLDFINGER | 14 | 6 | 8 | 5 | 2 |
| 3 | ADAPTATION HOLES | 12 | 4 | 4 | 7 | 4 |
| 4 | AFFAIR PREJUDICE | 12 | 6 | 3 | 4 | 4 |
| 5 | AFRICAN EGG | 9 | 8 | 5 | 8 | 5 |

Showing the first 5 of 1,000 rows. See the CSV files for the full result.

## Question 04A
Show total payments made by each customer, month-wise.

```sql
SELECT customer_id,
       YEAR(payment_date) AS payment_year,
       MONTH(payment_date) AS payment_month,
       COUNT(*) AS payment_count,
       SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id, YEAR(payment_date), MONTH(payment_date)
ORDER BY customer_id, payment_year, payment_month;
```

**Rows returned:** 2,466

CSV: [Q04A_customer_payments_monthly.csv](outputs/Q04A_customer_payments_monthly.csv) (2,466 rows)

| customer_id | payment_year | payment_month | payment_count | total_amount |
| --- | --- | --- | --- | --- |
| 1 | 2005 | 5 | 2 | 3.98 |
| 1 | 2005 | 6 | 7 | 31.93 |
| 1 | 2005 | 7 | 12 | 50.88 |
| 1 | 2005 | 8 | 11 | 31.89 |
| 2 | 2005 | 5 | 1 | 4.99 |

Showing the first 5 of 2,466 rows. See the CSV files for the full result.

**Note:** Months are grouped by both year and month so different years are not combined. Only periods with a payment are shown.

## Question 04B
Show total payments made by each customer, year-wise.

```sql
SELECT customer_id,
       YEAR(payment_date) AS payment_year,
       COUNT(*) AS payment_count,
       SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id, YEAR(payment_date)
ORDER BY customer_id, payment_year;
```

**Rows returned:** 757

CSV: [Q04B_customer_payments_yearly.csv](outputs/Q04B_customer_payments_yearly.csv) (757 rows)

| customer_id | payment_year | payment_count | total_amount |
| --- | --- | --- | --- |
| 1 | 2005 | 32 | 118.68 |
| 2 | 2005 | 27 | 128.73 |
| 3 | 2005 | 26 | 135.74 |
| 4 | 2005 | 22 | 81.78 |
| 5 | 2005 | 37 | 143.63 |

Showing the first 5 of 757 rows. See the CSV files for the full result.

## Question 04C
Show total payments made by each customer, week-wise.

```sql
SELECT customer_id,
       YEARWEEK(payment_date, 3) AS iso_year_week,
       DATE_SUB(DATE(payment_date),
                INTERVAL WEEKDAY(payment_date) DAY) AS week_start,
       COUNT(*) AS payment_count,
       SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id, iso_year_week, week_start
ORDER BY customer_id, iso_year_week;
```

**Rows returned:** 5,124

CSV: [Q04C_customer_payments_weekly_part_01.csv](outputs/Q04C_customer_payments_weekly_part_01.csv) (2,000 rows), [Q04C_customer_payments_weekly_part_02.csv](outputs/Q04C_customer_payments_weekly_part_02.csv) (2,000 rows), [Q04C_customer_payments_weekly_part_03.csv](outputs/Q04C_customer_payments_weekly_part_03.csv) (1,124 rows)

| customer_id | iso_year_week | week_start | payment_count | total_amount |
| --- | --- | --- | --- | --- |
| 1 | 200521 | 2005-05-23 | 2 | 3.98 |
| 1 | 200524 | 2005-06-13 | 6 | 27.94 |
| 1 | 200525 | 2005-06-20 | 1 | 3.99 |
| 1 | 200527 | 2005-07-04 | 4 | 21.96 |
| 1 | 200528 | 2005-07-11 | 1 | 7.99 |

Showing the first 5 of 5,124 rows. See the CSV files for the full result.

**Note:** ISO weeks begin on Monday. The ISO week-year is kept with the week number; week_start is the corresponding Monday.

## Question 05
Check whether a given year is a leap year using a hardcoded date, without a Sakila table.

```sql
SELECT '2024-01-01' AS given_date,
       YEAR('2024-01-01') AS given_year,
       CASE
           WHEN MOD(YEAR('2024-01-01'), 400) = 0
             OR (MOD(YEAR('2024-01-01'), 4) = 0
                 AND MOD(YEAR('2024-01-01'), 100) <> 0)
           THEN 'Leap Year'
           ELSE 'Not a Leap Year'
       END AS leap_year_status;
```

**Rows returned:** 1

CSV: [Q05_leap_year.csv](outputs/Q05_leap_year.csv) (1 rows)

| given_date | given_year | leap_year_status |
| --- | --- | --- |
| 2024-01-01 | 2024 | Leap Year |

**Note:** Change the hardcoded date in all occurrences to test another year. Years divisible by 400 are leap years; otherwise a year must be divisible by 4 but not 100.

## Question 06
Display the number of days remaining in the current year from today.

```sql
SELECT CURDATE() AS today,
       CONCAT(YEAR(CURDATE()), '-12-31') AS year_end,
       DATEDIFF(CONCAT(YEAR(CURDATE()), '-12-31'),
                CURDATE()) AS days_remaining;
```

**Rows returned:** 1

CSV: [Q06_days_remaining.csv](outputs/Q06_days_remaining.csv) (1 rows)

| today | year_end | days_remaining |
| --- | --- | --- |
| 2026-12-30 | 2026-12-31 | 1 |

**Note:** Remaining days excludes today; the result changes on the date when the query is executed.

## Question 07
Display quarter number (Q1, Q2, Q3, Q4) for the payment dates in the payment table.

```sql
SELECT payment_id,
       payment_date,
       CONCAT('Q', QUARTER(payment_date)) AS payment_quarter
FROM payment
ORDER BY payment_id;
```

**Rows returned:** 16,044

CSV: [Q07_payment_quarters_part_01.csv](outputs/Q07_payment_quarters_part_01.csv) (2,000 rows), [Q07_payment_quarters_part_02.csv](outputs/Q07_payment_quarters_part_02.csv) (2,000 rows), [Q07_payment_quarters_part_03.csv](outputs/Q07_payment_quarters_part_03.csv) (2,000 rows), [Q07_payment_quarters_part_04.csv](outputs/Q07_payment_quarters_part_04.csv) (2,000 rows), [Q07_payment_quarters_part_05.csv](outputs/Q07_payment_quarters_part_05.csv) (2,000 rows), [Q07_payment_quarters_part_06.csv](outputs/Q07_payment_quarters_part_06.csv) (2,000 rows), [Q07_payment_quarters_part_07.csv](outputs/Q07_payment_quarters_part_07.csv) (2,000 rows), [Q07_payment_quarters_part_08.csv](outputs/Q07_payment_quarters_part_08.csv) (2,000 rows), [Q07_payment_quarters_part_09.csv](outputs/Q07_payment_quarters_part_09.csv) (44 rows)

| payment_id | payment_date | payment_quarter |
| --- | --- | --- |
| 1 | 2005-05-25 11:30:37 | Q2 |
| 2 | 2005-05-28 10:35:23 | Q2 |
| 3 | 2005-06-15 00:54:12 | Q2 |
| 4 | 2005-06-15 18:02:53 | Q2 |
| 5 | 2005-06-15 21:08:46 | Q2 |

Showing the first 5 of 16,044 rows. See the CSV files for the full result.

**Note:** Each payment is displayed; Q1 = Jan–Mar, Q2 = Apr–Jun, Q3 = Jul–Sep, Q4 = Oct–Dec.

