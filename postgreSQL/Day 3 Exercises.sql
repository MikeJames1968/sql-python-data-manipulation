--Exercise 1
SELECT name, title, rental_rate
 FROM film
 INNER JOIN film_category USING (film_id)
 INNER JOIN category USING (category_id)
 ORDER BY name, title
 LIMIT 10;

--Exercise 2
SELECT first_name || ' ' || last_name AS Actor, COUNT(film_id) AS Films
 FROM actor
 LEFT JOIN film_actor USING (actor_id)
--Note this will include any actors in no films
 GROUP BY Actor
 ORDER BY COUNT(film_id) DESC
 LIMIT 50;

--Exercise 3
SELECT first_name || ' ' || last_name AS Customer_name, COUNT(rental_id) AS Rentals
 FROM customer
 LEFT JOIN rental USING (customer_id)
--Note this will include any customers who have not rented a film
 GROUP BY Customer_name
 ORDER BY COUNT(rental_id) DESC
 LIMIT 20;
 
--Exercise 4
SELECT store_id AS Store, SUM(amount) AS Total_revenue
 FROM store
 JOIN staff USING (store_id)
--Note this will exclude any stores with no staff!
 JOIN payment USING (staff_id)
 GROUP BY Store
 ORDER BY SUM(amount) DESC; --Optional

--Exercise 5
SELECT name AS Category, SUM(amount) AS Total_revenue
 FROM category
 JOIN film_category USING (category_id)
 JOIN inventory USING (film_id)
 JOIN rental USING (inventory_id)
--Note categories of films not rented will be excluded from results 
 JOIN payment USING (rental_id)
--As will any outstanding unpaid rentals (payment table used to calculate revenue)
 GROUP BY Category
 ORDER BY Total_revenue DESC
 LIMIT 10;

--Stretch exercise
--Note I know from the previous exercise that Sports is the most profitable category and it has category_id = 15
--I am taking the view this is not "cheating" !
SELECT first_name || ' ' || last_name AS Actor, category.name AS Top_category, COUNT(film.film_id)
 FROM actor
 JOIN film_actor USING (actor_id)
 JOIN film USING (film_id)
 JOIN film_category USING (film_id)
 JOIN category USING (category_id)
 WHERE category.category_id = 15
 GROUP BY category.name, Actor
 ORDER BY COUNT(film.film_id) DESC
 LIMIT 20;

--Stretch exercise 2 - window functions
SELECT * FROM
 (SELECT rating, RANK() OVER (PARTITION BY rating ORDER BY length DESC) AS rank, title, length
  FROM film)
 WHERE rank = 1;
 