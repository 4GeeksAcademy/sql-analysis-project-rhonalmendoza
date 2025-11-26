-- PLEASE READ THIS BEFORE RUNNING THE EXERCISE

-- ⚠️ IMPORTANT: This SQL file may crash due to two common issues: comments and missing semicolons.

-- ✅ Suggestions:
-- 1) Always end each SQL query with a semicolon `;`
-- 2) Ensure comments are well-formed:
--    - Use `--` for single-line comments only
--    - Avoid inline comments after queries
--    - Do not use `/* */` multi-line comments, as they may break execution

-- -----------------------------------------------
-- queries.sql
-- Complete each mission by writing your SQL query
-- directly below the corresponding instruction
-- -----------------------------------------------;

SELECT * FROM regions;
SELECT * FROM species;
SELECT * FROM observations;

-- MISSION 1
-- Your query here;
SELECT * FROM observations LIMIT 10;

-- MISSION 2
-- Your query here;
SELECT DISTINCT region_id FROM observations;

-- MISSION 3
-- Your query here;
SELECT COUNT(DISTINCT species_id) FROM observations;

-- MISSION 4
-- Your query here;
SELECT COUNT(*) FROM observations WHERE region_id = 2;

-- MISSION 5
-- Your query here;
SELECT * FROM observations WHERE observation_date = '1998-08-08';

-- MISSION 6
-- Your query here;
SELECT region_id, COUNT(*) AS cantidad FROM Observations GROUP BY region_id;

-- MISSION 7
-- Your query here;
SELECT species_id, COUNT(*) AS cantidad FROM Observations GROUP BY species_id ORDER BY cantidad DESC LIMIT 5;

-- MISSION 8
-- Your query here;
SELECT species_id, COUNT(*) AS cantidad FROM Observations GROUP BY species_id HAVING cantidad < 5;

-- MISSION 9
-- Your query here;
SELECT observer, COUNT(*) AS cantidad FROM Observations GROUP BY observer;

-- MISSION 10 
-- Your query here;
SELECT Observations.id, regions.name FROM Observations left JOIN regions on Observations.region_id = regions.id;

-- MISSION 11
-- Your query here;
SELECT Observations.id, species.scientific_name FROM Observations left JOIN species on Observations.species_id = species.id;

-- MISSION 12
-- Your query here;
SELECT regions.name AS region, species.scientific_name, COUNT(*) AS total
FROM observations
JOIN species ON observations.species_id = species.id
JOIN regions ON observations.region_id = regions.id
GROUP BY region, species.scientific_name
ORDER BY region, total DESC;