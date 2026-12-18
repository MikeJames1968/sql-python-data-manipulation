--Exercise 1
SELECT title Film, name Language
 FROM film
 INNER JOIN language USING (language_id)
 LIMIT 10;

--Exercise 2
SELECT first_name || ' ' || last_name AS Customer_Name, address || ', ' ||district AS Address
 FROM customer
 INNER JOIN address USING (address_id)
 LIMIT 10;

--Exercise 3
SELECT staff_id, first_name || ' ' || last_name AS Name, store_id, a.address || ', ' || a.district AS Store_address
 FROM staff
 INNER JOIN store USING (store_id)
 INNER JOIN address a ON store.address_id = a.address_id;

--Exercise 4
SELECT film_id, title AS Action_Films
 FROM film
 INNER JOIN film_category USING (film_id)
 INNER JOIN category USING (category_id)
 WHERE category.name = 'Action'
 LIMIT 10;

--Exercise 5
SELECT title AS Film, first_name || ' ' || last_name AS Actor_name
 FROM film
 INNER JOIN film_actor USING (film_id)
 INNER JOIN actor USING (actor_id)
 ORDER BY Film
 LIMIT 100;

--Stretch exercise
SELECT title AS Film, COUNT(*) AS Num_actors
 FROM film
 INNER JOIN film_actor USING (film_id)
 --Note filsm with no listed actors will be exluded!
 GROUP BY Film
 ORDER BY COUNT(*) DESC
 LIMIT 100;