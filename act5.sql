-- SQL Aggregate Functions
-- Activity: Zoo Explorer
-- ==================================================

-- ---- PART 1: Build and Explore the Table ----

CREATE TABLE IF NOT EXISTS zoo_animal (
    animal_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    species TEXT NOT NULL,
    age_years INTEGER NOT NULL,
    weight_kg REAL NOT NULL
);

INSERT INTO zoo_animal VALUES (1, 'Lion', 'Big Cat', 5, 190.0);
INSERT INTO zoo_animal VALUES (2, 'Tiger', 'Big Cat', 3, 220.0);
INSERT INTO zoo_animal VALUES (3, 'Elephant', 'Pachyderm', 12, 4500.0);
INSERT INTO zoo_animal VALUES (4, 'Giraffe', 'Ungulate', 7, 800.0);
INSERT INTO zoo_animal VALUES (5, 'Penguin', 'Bird', 2, 5.0);
INSERT INTO zoo_animal VALUES (6, 'Panda', 'Bear', 6, 95.0);
INSERT INTO zoo_animal VALUES (7, 'Cheetah', 'Big Cat', 4, 55.0);
INSERT INTO zoo_animal VALUES (8, 'Rhino', 'Pachyderm', 9, 2300.0);

SELECT * FROM zoo_animal;

-- ---- PART 2: SELECT DISTINCT ----

SELECT DISTINCT species
FROM zoo_animal;

-- ---- PART 3: COUNT() ----

-- Count all animals
SELECT COUNT(*) AS total_animals
FROM zoo_animal;

-- Count animals older than 5 years
SELECT COUNT(*) AS animals_older_than_5
FROM zoo_animal
WHERE age_years > 5;

-- ---- PART 4: SUM() and AVG() ----

-- Total weight of all animals
SELECT SUM(weight_kg) AS total_weight
FROM zoo_animal;

-- Average age of all animals
SELECT AVG(age_years) AS average_age
FROM zoo_animal;

-- ---- PART 5: Zoo Summary ----

SELECT
    COUNT(*) AS total_animals,
    SUM(weight_kg) AS total_weight,
    AVG(age_years) AS average_age,
    AVG(weight_kg) AS average_weight
FROM zoo_animal;













