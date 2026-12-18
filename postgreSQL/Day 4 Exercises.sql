--Exercise 1
SELECT title, length FROM
 FILM
 WHERE length > 
 (SELECT AVG(length)
  FROM film)
 LIMIT 10;

--Exercise 2
SELECT customer_id, first_name || ' ' || last_name AS customer_name, COUNT(rental_id) AS rentals
 FROM customer
 JOIN rental USING (customer_id)
 GROUP BY customer_id
 HAVING COUNT(rental_id) > 30
 ORDER BY COUNT(rental_id) DESC
 LIMIT 10;
 
--Exercise 3
SELECT DISTINCT f.title AS film --DISTINCT prevents duplicate films sharing multiple ategories with Academy Dinosuar
 FROM film f
 JOIN film_category fc USING (film_id)
 WHERE UPPER(f.title) != 'ACADEMY DINOSAUR'
 AND fc.category_id IN
 (SELECT fc2.category_id
  FROM film_category fc2
  WHERE fc2.film_id =
  (SELECT f2.film_id
   FROM film f2
   WHERE UPPER(f2.title) = 'ACADEMY DINOSAUR'))
 LIMIT 10;

--Exercise 4
WITH aggregate_spend_cte AS
 (SELECT c.customer_id, c.first_name || ' ' || c.last_name AS customer_name, SUM(p.amount) AS total_spend
  FROM customer c
  JOIN rental USING (customer_id)
  JOIN payment p USING (rental_id)
  GROUP BY c.customer_id)
SELECT customer_id, customer_name, total_spend
 FROM aggregate_spend_cte
 WHERE total_spend = (SELECT MAX(total_spend) FROM aggregate_spend_cte)
 LIMIT 10;

--Stretch exercise (note it asked for a CTE or subquery but this solution needs neither!)
SELECT customer_id, first_name || ' ' || last_name AS customer_name, MIN(rental_date) AS first_rental
 FROM customer
 JOIN rental USING (customer_id)
 GROUP BY customer_id;