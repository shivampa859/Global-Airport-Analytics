CREATE DATABASE airport_communication_analysis;
USE airport_communication_analysis;

SELECT COUNT(*) AS total_rows
FROM countries;

DESCRIBE countries;

SELECT *
FROM countries
LIMIT 10;

-- Check duplicate country IDs
SELECT id, COUNT(*) AS occurrences
FROM countries
GROUP BY id
HAVING COUNT(*) > 1;

-- Check duplicate country codes
SELECT code, COUNT(*) AS occurrences
FROM countries
GROUP BY code
HAVING COUNT(*) > 1;

-- Check missing values in important columns
SELECT
    SUM(id IS NULL) AS missing_ids,
    SUM(code IS NULL OR TRIM(code) = '') AS missing_codes,
    SUM(name IS NULL OR TRIM(name) = '') AS missing_names,
    SUM(continent IS NULL OR TRIM(continent) = '') AS missing_continents
FROM countries;

-- Check distinct country codes
SELECT DISTINCT code
FROM countries
ORDER BY code;

-- Check distinct continent codes
SELECT DISTINCT continent
FROM countries
ORDER BY continent;

-- Count available Wikipedia links and keywords
SELECT
    SUM(wikipedia_link IS NOT NULL
        AND TRIM(wikipedia_link) <> '') AS countries_with_wikipedia_links,
    SUM(keywords IS NOT NULL
        AND TRIM(keywords) <> '') AS countries_with_keywords
FROM countries;

-- Create the cleaned country table
CREATE TABLE countries_clean AS
SELECT
    id,
    TRIM(code) AS code,
    TRIM(name) AS name,
    TRIM(continent) AS continent
FROM countries;

-- Validate cleaned row count
SELECT COUNT(*) AS total_rows
FROM countries_clean;

-- Validate unique country IDs and codes
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT code) AS unique_country_codes,
    COUNT(DISTINCT id) AS unique_country_ids
FROM countries_clean;

-- Preview cleaned country records
SELECT *
FROM countries_clean
LIMIT 10;