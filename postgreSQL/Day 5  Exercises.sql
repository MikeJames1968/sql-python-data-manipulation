--Exercise 1

WITH spend_per_customer_cte AS
 (SELECT c.customer_id, c.first_name || ' ' || c.last_name AS customer_name, SUM(p.amount) AS total_spend,
         COUNT(p.payment_id) AS total_payments, ROUND(AVG(p.amount),2) AS average_spend, MAX(p.payment_date)::date AS last_payment
  FROM customer c
  JOIN payment p USING (customer_id)
  GROUP BY c.customer_id
  HAVING COUNT(p.payment_id) > 19)
SELECT customer_id, customer_name, total_spend, total_payments, average_spend, last_payment
 FROM spend_per_customer_cte
 ORDER BY total_spend DESC
 LIMIT 10;

--Exercise 2
SELECT EXTRACT(YEAR FROM rental_date) AS year, EXTRACT(MONTH FROM rental_date) AS month,
       COUNT(rental_id) AS total_rentals, COUNT(DISTINCT customer_id) AS customers, 
       ROUND(AVG(EXTRACT(EPOCH FROM(return_date - rental_date))/86400),3) AS average_rental_days
 FROM rental
 WHERE return_date IS NOT NULL
 GROUP BY year, month
 ORDER BY year, month;

--Exercise 3
SELECT f.film_id, f.title, COUNT(r.rental_id) AS rentals,
       CASE WHEN COUNT(r.rental_id) > 24 THEN 'Popular'
            WHEN COUNT(r.rental_id) > 9 THEN 'Moderate'
       ELSE 'Unpopular'
       END AS Performance
 FROM film f
 LEFT JOIN inventory USING (film_id)
 LEFT JOIN rental r USING (inventory_id)
 GROUP BY f.film_id
 ORDER BY rentals DESC, f.title ASC
 LIMIT 10;

--Exercise 4
WITH rentals_by_cat_cte AS
(SELECT c.category_id, c.name AS category, f.film_id, f.length, f.rental_rate, f.title AS film, COUNT(r.rental_id) AS rentals,
       ROW_NUMBER() OVER (PARTITION BY c.category_id ORDER BY COUNT(r.rental_id) DESC, f.title ASC) AS row_num
 FROM category c
 JOIN film_category fc USING (category_id)
 JOIN film f USING (film_id)
 LEFT JOIN inventory USING (film_id)
 LEFT JOIN rental r USING (inventory_id)
 GROUP BY c.category_id, f.film_id)
SELECT category, film, rentals AS top_rentals, length, rental_rate
 FROM rentals_by_cat_cte
 WHERE row_num = 1
 ORDER BY category;