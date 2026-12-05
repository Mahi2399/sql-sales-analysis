-- Database Setup (Select the Maven Movies database,Display all tables available in the database)

USE mavenmovies;

-- List every table in the database
SHOW TABLES;

-- Preview each table

SELECT * FROM actor;
SELECT * FROM actor_award;
SELECT * FROM address;
SELECT * FROM advisor;
SELECT * FROM category;
SELECT * FROM city;
SELECT * FROM country;
SELECT * FROM customer;
SELECT * FROM film;
SELECT * FROM film_actor;
SELECT * FROM film_category;
SELECT * FROM film_text;
SELECT * FROM inventory;
SELECT * FROM investor;
SELECT * FROM language;
SELECT * FROM payment;
SELECT * FROM rental;
SELECT * FROM staff;
SELECT * FROM store;

-- SELECT Query(Display all records from the film table,Display only three selected columns)

Select * From film;

Select title,
       rating,
       rental_rate
From film;

-- Filter Data Using WHERE(Column equal to a specific value: films rated 'PG-13', Numeric column greater than a value: films longer than 150 minutes,Numeric column between two values: replacement cost from 15 to 20)

Select film_id,
       title,
       rating
From film
Where rating = 'PG-13';


Select film_id,
       title,
       length
From film
Where length > 150;

Select film_id,
       title,
       replacement_cost
From film
Where replacement_cost Between 15 and 20;

-- Filter Data Using Multiple Conditions (AND) [Films rated 'R' AND with a rental rate of 4.99]

Select film_id,
       title,
       rating,
       rental_rate
From film
Where rating = 'R'
And rental_rate = 4.99;

-- Sort Data Using ORDER BY (Numeric column, highest to lowest: film length,Text column, A to Z: film title)

Select film_id,
       title,
       length
From film
Order By length DESC;

Select film_id,
       title
From film
Order By title ASC;

-- Combined SQL Query (Selected columns, two conditions (AND), sorted highest to lowest,PG films longer than 120 minutes, longest first)

Select title,
       rating,
       length,
       rental_rate,
       replacement_cost
From film
Where rating = 'PG'
And length > 120
Order By length DESC;
