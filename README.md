# Sakila SQL Assignment

15 SQL practice questions covering filtering, aggregates, sorting, joins, and subqueries. Each query was executed against the official Sakila sample data in MySQL Community Server 8.4.8.

## Assignment 2

- [Assignment 2 — queries, results and instructions](SQL/assignment_2/README.md): seven additional questions on duplicates, text functions, payment rollups, leap years, year-end dates and quarters.

## Assignment 1 files

- [SQL/assignment_queries.sql](SQL/assignment_queries.sql) — all 15 questions and answers in one Workbench-ready script.
- [SQL/output_summary.md](SQL/output_summary.md) — each query, result row count, and preview.
- [SQL/outputs/](SQL/outputs/) — 15 complete CSV result files (customer names and email local parts masked in Q1, Q3, Q9, and Q14 for public sharing).
- [SAKILA-NOTICE.txt](SAKILA-NOTICE.txt) — attribution and redistribution terms for the sample data.

## Run in MySQL Workbench

1. Start MySQL Server and open its connection in MySQL Workbench.
2. Make sure the Sakila schema is installed. If needed, import the official [Sakila sample database](https://downloads.mysql.com/docs/sakila-db.zip): run `sakila-schema.sql` first, then `sakila-data.sql`.
3. Select File > Open SQL Script and open `SQL/assignment_queries.sql`.
4. Click the lightning-bolt Execute button to run the script, or highlight a single question and execute it.
5. Open the Result Grid to view the returned rows. The supplied CSV files contain the complete results for comparison.

The script uses `USE sakila;` and read-only SELECT queries, so it does not change the data. Results can differ if your local Sakila data or collation has been modified.

## Output index

| Question | CSV result | Rows |
|---:|---|---:|
| 1 | [Q01_active_customers_j.csv](SQL/outputs/Q01_active_customers_j.csv) | 63 |
| 2 | [Q02_action_or_war_films.csv](SQL/outputs/Q02_action_or_war_films.csv) | 4 |
| 3 | [Q03_not_smith_names_a.csv](SQL/outputs/Q03_not_smith_names_a.csv) | 96 |
| 4 | [Q04_high_rental_rate_films.csv](SQL/outputs/Q04_high_rental_rate_films.csv) | 336 |
| 5 | [Q05_active_customers_per_store.csv](SQL/outputs/Q05_active_customers_per_store.csv) | 2 |
| 6 | [Q06_distinct_film_ratings.csv](SQL/outputs/Q06_distinct_film_ratings.csv) | 5 |
| 7 | [Q07_films_per_rental_duration.csv](SQL/outputs/Q07_films_per_rental_duration.csv) | 5 |
| 8 | [Q08_daily_payments.csv](SQL/outputs/Q08_daily_payments.csv) | 36 |
| 9 | [Q09_null_or_org_email.csv](SQL/outputs/Q09_null_or_org_email.csv) | 599 |
| 10 | [Q10_pg_g_films.csv](SQL/outputs/Q10_pg_g_films.csv) | 372 |
| 11 | [Q11_t_films_per_length.csv](SQL/outputs/Q11_t_films_per_length.csv) | 0 |
| 12 | [Q12_actors_more_than_10_films.csv](SQL/outputs/Q12_actors_more_than_10_films.csv) | 200 |
| 13 | [Q13_top_5_rate_and_length.csv](SQL/outputs/Q13_top_5_rate_and_length.csv) | 5 |
| 14 | [Q14_customer_rental_counts.csv](SQL/outputs/Q14_customer_rental_counts.csv) | 599 |
| 15 | [Q15_films_never_rented.csv](SQL/outputs/Q15_films_never_rented.csv) | 42 |

Question 11 has a valid empty result (0 rows). Question 2 uses LIKE substring matching. Where rows tie, a stable identifier makes the ordering repeatable.

## Validation

- Database: Oracle Sakila sample database, version 1.5.
- Engine: MySQL Community Server 8.4.8.
- All 15 query statements ran successfully. For validation, the official schema tables and all rows from the seven referenced data tables were loaded into an isolated MySQL instance. The recorded results were exported directly by MySQL; Workbench itself was not used to capture screenshots.
- Data table counts: customer 599; film 1,000; actor 200; film_actor 5,462; inventory 4,581; payment 16,044; rental 16,044.
- The exported CSVs use a header row and the literal `NULL` for SQL NULL values. Customer names are shown with only their first and last letters, and email local parts are masked; the underlying query logic, row counts, and numeric results are unchanged.
