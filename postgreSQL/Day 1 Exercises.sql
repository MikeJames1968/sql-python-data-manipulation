-- Exercise 1
SELECT customer_id, first_name, last_name
 FROM customer
 LIMIT 10;

 -- Exercise 2
 SELECT customer_id, last_name
 FROM customer
 WHERE last_name LIKe 'S%'
 LIMIT 10;

 --Exercise 3
 SELECT title, rating, rental_rate
 FROM film
 WHERE rating = 'PG'
 LIMIT 10;

 --Exercise 4
 SELECT title, length
 FROM film
 WHERE length > 120
 LIMIT 10;

 --Exercise 5
 SELECT title
 FROM film
 WHERE UPPER(title) LIKE '%LOVE%'
 LIMIT 10;

 --Exercise 6
 SELECT COUNT(*) total_customers
 FROM customer;
 SELECT COUNT(*) total_films
 FROM film;
 SELECT COUNT(*) total_actors
 FROM actor;

 --Stretch exercise
 SELECT title oldest_film, release_year
 FROM film
 ORDER BY release_year ASC LIMIT 1;
 SELECT title newest_film, release_year
 FROM film
 ORDER BY release_year DESC LIMIT 1;