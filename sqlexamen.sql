

SELECT *
FROM staff;




SELECT c.city_id, c.city
FROM city c




SELECT *
FROM customer
WHERE active = 1;




SELECT *
FROM payment
WHERE payment_date LIKE "2005-07-%%";




SELECT *
FROM rental r 
ORDER BY r.rental_date DESC
LIMIT 15;




SELECT *
FROM customer c
ORDER BY c.last_name ASC, c.first_name ASC
LIMIT 20;




INSERT INTO language (name) VALUES
("Russian");




INSERT INTO language (name) VALUES
("Dutch"),
("Spanish");




SELECT c.first_name, c.last_name, ci.city
FROM customer c
LEFT JOIN address a ON c.address_id = a.address_id
LEFT JOIN city ci ON a.city_id = ci.city_id;




SELECT s.store_id, sta.first_name, sta.last_name, a.address
FROM address a
LEFT JOIN store s ON a.address_id = s.address_id
LEFT JOIN staff sta ON s.store_id = sta.store_id;




SELECT s.store_id, count(r.rental_id) as aantal
FROM store s
LEFT JOIN inventory i ON s.store_id = i.store_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_date LIKE "2005%"
GROUP BY s.store_id
ORDER BY aantal DESC;




SELECT c.customer_id, sum(p.amount) as totale_betaalde_bedrag
FROM customer c
LEFT JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id
HAVING totale_betaalde_bedrag > 100
ORDER BY totale_betaalde_bedrag DESC;




CREATE VIEW city_customer_count
AS
SELECT ci.city_id, ci.city, count(c.customer_id) as customer_count
FROM city ci
LEFT JOIN address a ON ci.city_id = a.city_id
LEFT JOIN customer c ON a.address_id = c.address_id
GROUP BY ci.city_id, ci.city




DROP PROCEDURE IF EXISTS aantal_films_gehuurd_door_een_klant;
DELIMITER //
CREATE PROCEDURE aantal_films_gehuurd_door_een_klant(IN first_name VARCHAR(255), IN last_name VARCHAR(255), OUT aantal_films SMALLINT)
BEGIN
	SELECT count(r.rental_id) INTO aantal_films
	FROM customer c
	LEFT JOIN rental r ON c.customer_id = r.customer_id
	WHERE c.first_name = first_name AND c.last_name = last_name;
END //

DELIMITER ;







CREATE DATABASE IF NOT EXISTS devs_db;
USE devs_db;

CREATE TABLE developer (  
  developer_id	INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,  
  first_name	VARCHAR(120) NOT NULL,  
  last_name		VARCHAR(120) NOT NULL,
  email			VARCHAR(255) NOT NULL
);

CREATE TABLE project (  
  project_id    INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,  
  name		    VARCHAR(120) NOT NULL  
);

CREATE TABLE project_developer (  
  developer_id	INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,  
  project_id	VARCHAR(120) NOT NULL,  
  role			VARCHAR(50) NOT NULL,
    CONSTRAINT uq_project_developer UNIQUE (developer_id, project_id),  
    CONSTRAINT fk_pd_developer  
    FOREIGN KEY (developer_id)  
    REFERENCES developer(developer_id)  
    ON UPDATE RESTRICT  
    ON DELETE RESTRICT,  
    CONSTRAINT fk_pd_project  
    FOREIGN KEY (project_id)  
    REFERENCES project(project_id)  
    ON UPDATE RESTRICT  
    ON DELETE RESTRICT
);



