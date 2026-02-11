SELECT f.film_id,
	f.title AS film_title,
	COUNT(r.rental_id) AS total_rentals
FROM sakila.film f
JOIN sakila.inventory i ON f.film_id = i.film_id
JOIN sakila.rental r ON i.inventory_id = r.inventory_id
GROUP BY f.title, f.film_id
ORDER BY total_rentals DESC
LIMIT 10;
