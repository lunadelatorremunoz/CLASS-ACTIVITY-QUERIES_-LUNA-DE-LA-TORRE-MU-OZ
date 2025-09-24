USE SAKILA;

SELECT COUNT(DISTINCT last_name) AS distinct_actor_lastnames
FROM actor;
 
SELECT COUNT(DISTINCT language_id) AS distinct_original_languages
FROM film;
 
SELECT COUNT(*) AS pg13_films
FROM film
WHERE rating = 'PG-13';
 
SELECT title, length
FROM film
WHERE release_year = 2006
ORDER BY length DESC
LIMIT 10;
 
SELECT DATEDIFF(MAX(rental_date), MIN(rental_date)) AS days_operating
FROM rental;
 
SELECT r.*,
       MONTH(r.rental_date) AS rental_month,
       DAYNAME(r.rental_date) AS rental_weekday
FROM rental r
LIMIT 20;
 
SELECT r.*,
       CASE 
         WHEN DAYOFWEEK(r.rental_date) IN (1,7) THEN 'weekend'
         ELSE 'workday'
       END AS day_type
FROM rental r
LIMIT 20;
 
SELECT COUNT(*) AS rentals_last_month
FROM rental
WHERE DATE_FORMAT(rental_date,'%Y-%m') = (
   SELECT DATE_FORMAT(MAX(rental_date),'%Y-%m')
   FROM rental
);
 
SELECT c.name AS category, COUNT(fc.film_id) AS film_count
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.name;
 
SELECT c.customer_id,
       CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       SUM(p.amount) AS total_payments
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id;
 
SELECT release_year, COUNT(*) AS films_per_year
FROM film
GROUP BY release_year;
 
SELECT f.title, COUNT(fa.actor_id) AS actor_count
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
GROUP BY f.title;
 
SELECT s.store_id, AVG(p.amount) AS avg_payment
FROM store s
JOIN staff st ON s.store_id = st.store_id
JOIN payment p ON st.staff_id = p.staff_id
GROUP BY s.store_id;
 
SELECT c.name AS category, COUNT(fc.film_id) AS film_count
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.name
HAVING COUNT(fc.film_id) > 10;
 
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       COUNT(p.payment_id) AS payments_count
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id
HAVING COUNT(p.payment_id) > 5;
 
SELECT YEAR(payment_date) AS payment_year,
       AVG(amount) AS avg_amount
FROM payment
GROUP BY YEAR(payment_date)
HAVING AVG(amount) > 20;
 
SELECT f.title, COUNT(fa.actor_id) AS actor_count
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
GROUP BY f.film_id
HAVING COUNT(fa.actor_id) > 3;
 
SELECT DISTINCT rating
FROM film;
 
SELECT DISTINCT release_year
FROM film;
 
SELECT *
FROM film
WHERE title LIKE '%ARMAGEDDON%';
 
SELECT *
FROM film
WHERE title LIKE '%APOLLO%';
 
SELECT *
FROM film
WHERE title LIKE '%APOLLO';
 
SELECT *
FROM film
WHERE title LIKE '%DATE%';
 
SELECT title, CHAR_LENGTH(title) AS title_length
FROM film
ORDER BY CHAR_LENGTH(title) DESC
LIMIT 10;
 
SELECT title, length
FROM film
ORDER BY length DESC
LIMIT 10;
 
SELECT COUNT(*) AS behind_the_scenes_count
FROM film
WHERE special_features LIKE '%Behind the Scenes%';
 
SELECT title, release_year
FROM film
ORDER BY release_year, title;