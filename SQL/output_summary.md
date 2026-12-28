# Sakila SQL – Query Results

Executed using MySQL Community Server 8.4.8 on Oracle’s Sakila sample data (version 1.5). The CSV files contain every returned row and every selected column. For public sharing, customer names and email local parts in questions 1, 3, 9, and 14 are masked; customer IDs, row counts, and all other result values are preserved. The SQL statements are unchanged. The tables below are previews for larger results. SQL NULL values are recorded as `NULL`.

## Question 1
Get all customers whose first name starts with 'J' and who are active.

```sql
SELECT *
FROM customer
WHERE first_name LIKE 'J%'
  AND active = 1
ORDER BY customer_id;
```

**Rows returned:** 63 | [Complete CSV output](outputs/Q01_active_customers_j.csv)

| customer_id | first_name | last_name | active |
| --- | --- | --- | --- |
| 6 | J***R | D***S | 1 |
| 26 | J***A | H***L | 1 |
| 45 | J***T | P***S | 1 |
| 49 | J***E | E***S | 1 |
| 52 | J***E | S***Z | 1 |

Showing first 5 of 63 rows; see the CSV for the full result.

## Question 2
Find all films where the title contains the word 'ACTION' or the description contains 'WAR'.

```sql
SELECT *
FROM film
WHERE title LIKE '%ACTION%'
   OR description LIKE '%WAR%'
ORDER BY film_id;
```

**Rows returned:** 4 | [Complete CSV output](outputs/Q02_action_or_war_films.csv)

| film_id | title | rental_rate | rating |
| --- | --- | --- | --- |
| 45 | ATTRACTION NEWTON | 4.99 | PG-13 |
| 287 | ENTRAPMENT SATISFACTION | 0.99 | R |
| 763 | SATISFACTION CONFIDENTIAL | 4.99 | G |
| 881 | TEMPLE ATTRACTION | 4.99 | PG |

Note: `LIKE '%ACTION%'` treats ACTION as a contained substring (the standard pattern-matching interpretation).

## Question 3
List all customers whose last name is not 'SMITH' and whose first name ends with 'a'.

```sql
SELECT *
FROM customer
WHERE last_name <> 'SMITH'
  AND first_name LIKE '%a'
ORDER BY customer_id;
```

**Rows returned:** 96 | [Complete CSV output](outputs/Q03_not_smith_names_a.csv)

| customer_id | first_name | last_name |
| --- | --- | --- |
| 2 | P***A | J***N |
| 3 | L***A | W***S |
| 4 | B***A | J***S |
| 7 | M***A | M***R |
| 11 | L***A | A***N |

Showing first 5 of 96 rows; see the CSV for the full result.

## Question 4
Get all films where the rental rate is greater than 3.0 and the replacement cost is not null.

```sql
SELECT *
FROM film
WHERE rental_rate > 3.0
  AND replacement_cost IS NOT NULL
ORDER BY film_id;
```

**Rows returned:** 336 | [Complete CSV output](outputs/Q04_high_rental_rate_films.csv)

| film_id | title | rental_rate | replacement_cost |
| --- | --- | --- | --- |
| 2 | ACE GOLDFINGER | 4.99 | 12.99 |
| 7 | AIRPLANE SIERRA | 4.99 | 28.99 |
| 8 | AIRPORT POLLOCK | 4.99 | 15.99 |
| 10 | ALADDIN CALENDAR | 4.99 | 24.99 |
| 13 | ALI FOREVER | 4.99 | 21.99 |

Showing first 5 of 336 rows; see the CSV for the full result.

## Question 5
Count how many customers exist in each store who have active status = 1.

```sql
SELECT store_id, COUNT(*) AS active_customer_count
FROM customer
WHERE active = 1
GROUP BY store_id
ORDER BY store_id;
```

**Rows returned:** 2 | [Complete CSV output](outputs/Q05_active_customers_per_store.csv)

| store_id | active_customer_count |
| --- | --- |
| 1 | 318 |
| 2 | 266 |

## Question 6
Show distinct film ratings available in the film table.

```sql
SELECT DISTINCT rating
FROM film
ORDER BY rating;
```

**Rows returned:** 5 | [Complete CSV output](outputs/Q06_distinct_film_ratings.csv)

| rating |
| --- |
| G |
| PG |
| PG-13 |
| R |
| NC-17 |

## Question 7
Find the number of films for each rental duration where the average length is more than 100 minutes.

```sql
SELECT rental_duration,
       COUNT(*) AS film_count,
       ROUND(AVG(length), 2) AS average_length
FROM film
GROUP BY rental_duration
HAVING AVG(length) > 100
ORDER BY rental_duration;
```

**Rows returned:** 5 | [Complete CSV output](outputs/Q07_films_per_rental_duration.csv)

| rental_duration | film_count | average_length |
| --- | --- | --- |
| 3 | 203 | 112.91 |
| 4 | 203 | 111.23 |
| 5 | 191 | 116.56 |
| 6 | 212 | 117.04 |
| 7 | 191 | 118.83 |

## Question 8
List payment dates and total amount paid per date, but only include days where more than 100 payments were made.

```sql
SELECT DATE(payment_date) AS payment_day,
       SUM(amount) AS total_amount,
       COUNT(*) AS payment_count
FROM payment
GROUP BY DATE(payment_date)
HAVING COUNT(*) > 100
ORDER BY payment_day;
```

**Rows returned:** 36 | [Complete CSV output](outputs/Q08_daily_payments.csv)

| payment_day | total_amount | payment_count |
| --- | --- | --- |
| 2005-05-25 | 573.63 | 137 |
| 2005-05-26 | 754.26 | 174 |
| 2005-05-27 | 684.34 | 166 |
| 2005-05-28 | 804.04 | 196 |
| 2005-05-29 | 648.46 | 154 |

Showing first 5 of 36 rows; see the CSV for the full result.

## Question 9
Find customers whose email address is null or ends with '.org'.

```sql
SELECT *
FROM customer
WHERE email IS NULL
   OR email LIKE '%.org'
ORDER BY customer_id;
```

**Rows returned:** 599 | [Complete CSV output](outputs/Q09_null_or_org_email.csv)

| customer_id | first_name | last_name | email |
| --- | --- | --- | --- |
| 1 | M***Y | S***H | ***@sakilacustomer.org |
| 2 | P***A | J***N | ***@sakilacustomer.org |
| 3 | L***A | W***S | ***@sakilacustomer.org |
| 4 | B***A | J***S | ***@sakilacustomer.org |
| 5 | E***H | B***N | ***@sakilacustomer.org |

Showing first 5 of 599 rows; see the CSV for the full result.

Note: All 599 customers have a matching `.org` email in the sample data.

## Question 10
List all films with rating 'PG' or 'G', and order them by rental rate in descending order.

```sql
SELECT *
FROM film
WHERE rating IN ('PG', 'G')
ORDER BY rental_rate DESC, film_id;
```

**Rows returned:** 372 | [Complete CSV output](outputs/Q10_pg_g_films.csv)

| film_id | title | rating | rental_rate |
| --- | --- | --- | --- |
| 2 | ACE GOLDFINGER | G | 4.99 |
| 13 | ALI FOREVER | PG | 4.99 |
| 46 | AUTUMN CROW | G | 4.99 |
| 61 | BEAUTY GREASE | G | 4.99 |
| 65 | BEHAVIOR RUNAWAY | PG | 4.99 |

Showing first 5 of 372 rows; see the CSV for the full result.

## Question 11
Count how many films exist for each length where the film title starts with 'T' and the count is more than 5.

```sql
SELECT length, COUNT(*) AS film_count
FROM film
WHERE title LIKE 'T%'
GROUP BY length
HAVING COUNT(*) > 5
ORDER BY length;
```

**Rows returned:** 0 | [Complete CSV output](outputs/Q11_t_films_per_length.csv)

No rows matched the filter. The CSV contains the column headers only.

Note: No length group for films beginning with T has more than five films.

## Question 12
List all actors who have appeared in more than 10 films.

```sql
SELECT a.actor_id, a.first_name, a.last_name,
       COUNT(fa.film_id) AS film_count
FROM actor AS a
INNER JOIN film_actor AS fa
    ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(fa.film_id) > 10
ORDER BY a.actor_id;
```

**Rows returned:** 200 | [Complete CSV output](outputs/Q12_actors_more_than_10_films.csv)

| actor_id | first_name | last_name | film_count |
| --- | --- | --- | --- |
| 1 | PENELOPE | GUINESS | 19 |
| 2 | NICK | WAHLBERG | 25 |
| 3 | ED | CHASE | 22 |
| 4 | JENNIFER | DAVIS | 22 |
| 5 | JOHNNY | LOLLOBRIGIDA | 29 |

Showing first 5 of 200 rows; see the CSV for the full result.

## Question 13
Find the top 5 films with the highest rental rates and longest lengths combined, ordering by rental rate first and length second.

```sql
SELECT film_id, title, rental_rate, length
FROM film
ORDER BY rental_rate DESC, length DESC, film_id
LIMIT 5;
```

**Rows returned:** 5 | [Complete CSV output](outputs/Q13_top_5_rate_and_length.csv)

| film_id | title | rental_rate | length |
| --- | --- | --- | --- |
| 141 | CHICAGO NORTH | 4.99 | 185 |
| 182 | CONTROL ANTHEM | 4.99 | 185 |
| 212 | DARN FORRESTER | 4.99 | 185 |
| 426 | HOME PITY | 4.99 | 185 |
| 817 | SOLDIERS EVOLUTION | 4.99 | 185 |

## Question 14
Show all customers along with the total number of rentals they have made, ordered from most to least rentals.

```sql
SELECT c.customer_id, c.first_name, c.last_name,
       COUNT(r.rental_id) AS total_rentals
FROM customer AS c
LEFT JOIN rental AS r
    ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_rentals DESC, c.customer_id;
```

**Rows returned:** 599 | [Complete CSV output](outputs/Q14_customer_rental_counts.csv)

| customer_id | first_name | last_name | total_rentals |
| --- | --- | --- | --- |
| 148 | E***R | H***T | 46 |
| 526 | K***L | S***L | 45 |
| 144 | C***A | S***W | 42 |
| 236 | M***A | D***N | 42 |
| 75 | T***Y | S***S | 41 |

Showing first 5 of 599 rows; see the CSV for the full result.

## Question 15
List the film titles that have never been rented.

```sql
SELECT f.title
FROM film AS f
WHERE NOT EXISTS (
    SELECT 1
    FROM inventory AS i
    INNER JOIN rental AS r
        ON i.inventory_id = r.inventory_id
    WHERE i.film_id = f.film_id
)
ORDER BY f.title;
```

**Rows returned:** 42 | [Complete CSV output](outputs/Q15_films_never_rented.csv)

| title |
| --- |
| ALICE FANTASIA |
| APOLLO TEEN |
| ARGONAUTS TOWN |
| ARK RIDGEMONT |
| ARSENIC INDEPENDENCE |

Showing first 5 of 42 rows; see the CSV for the full result.
