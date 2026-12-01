USE airport_communication_analysis;
SHOW TABLES;
SELECT * FROM airport_frequencies;

SELECT id, COUNT(*) AS occurrences
FROM airport_frequencies
GROUP BY id
HAVING COUNT(*) > 1;

-- Check missing IDs, airport references, types, and invalid frequencies
SELECT
    SUM(id IS NULL) AS missing_ids,
    SUM(airport_ref IS NULL) AS missing_airport_refs,
    SUM(type IS NULL OR TRIM(type) = '') AS missing_types,
    SUM(frequency_mhz IS NULL OR frequency_mhz <= 0) AS invalid_frequencies
FROM airport_frequencies;

-- Check frequency records that do not match a cleaned airport
SELECT COUNT(*) AS unmatched_airport_records
FROM airport_frequencies f
LEFT JOIN airports_clean a
    ON f.airport_ref = a.id
WHERE a.id IS NULL;

-- Count records by communication frequency type
SELECT
    type,
    COUNT(*) AS total_records
FROM airport_frequencies
GROUP BY type
ORDER BY total_records DESC;

-- Create a cleaned airport frequencies table
CREATE TABLE airport_frequencies_clean AS
SELECT
    id,
    airport_ref,
    TRIM(airport_ident) AS airport_ident,
    TRIM(type) AS type,
    NULLIF(TRIM(description), '') AS description,
    frequency_mhz
FROM airport_frequencies;

-- Validate cleaned records and unique IDs
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT id) AS unique_ids,
    COUNT(DISTINCT airport_ref) AS airports_with_frequencies
FROM airport_frequencies_clean;