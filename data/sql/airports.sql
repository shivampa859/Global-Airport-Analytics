USE airport_communication_analysis;

SELECT COUNT(*) AS total_rows
FROM airports;

DESCRIBE airports;

SELECT *
FROM airports
LIMIT 10;

-- Check duplicate airport IDs
SELECT
    id,
    COUNT(*) AS occurrences
FROM airports
GROUP BY id
HAVING COUNT(*) > 1;

-- Check missing values in important columns
SELECT
    SUM(id IS NULL) AS missing_ids,
    SUM(name IS NULL OR TRIM(name) = '') AS missing_names,
    SUM(type IS NULL OR TRIM(type) = '') AS missing_types,
    SUM(iso_country IS NULL OR TRIM(iso_country) = '') AS missing_country_codes,
    SUM(latitude_deg IS NULL) AS missing_latitudes,
    SUM(longitude_deg IS NULL) AS missing_longitudes
FROM airports;

-- Analyse airport types and their counts
SELECT
    type,
    COUNT(*) AS airport_count
FROM airports
GROUP BY type
ORDER BY airport_count DESC;

-- Analyse scheduled service availability
SELECT
    scheduled_service,
    COUNT(*) AS airport_count
FROM airports
GROUP BY scheduled_service
ORDER BY airport_count DESC;

-- Check available continent codes
SELECT DISTINCT continent
FROM airports
ORDER BY continent;

-- Count available website links and keywords
SELECT
    SUM(home_link IS NOT NULL AND TRIM(home_link) <> '') AS airports_with_home_links,
    SUM(wikipedia_link IS NOT NULL AND TRIM(wikipedia_link) <> '') AS airports_with_wikipedia_links,
    SUM(keywords IS NOT NULL AND TRIM(keywords) <> '') AS airports_with_keywords
FROM airports;

-- Analyse airport distribution by country and type
SELECT
    iso_country,
    type,
    COUNT(*) AS total_airports
FROM airports
GROUP BY iso_country, type
ORDER BY iso_country, total_airports DESC;

-- Compare scheduled service across airport types
SELECT
    type,
    scheduled_service,
    COUNT(*) AS airport_count
FROM airports
GROUP BY type, scheduled_service
ORDER BY type, airport_count DESC;

-- Identify airports without any standard identifier codes
SELECT
    id,
    ident,
    name,
    type,
    iso_country,
    iata_code,
    icao_code,
    gps_code,
    local_code
FROM airports
WHERE (iata_code IS NULL OR TRIM(iata_code) = '')
  AND (icao_code IS NULL OR TRIM(icao_code) = '')
  AND (gps_code IS NULL OR TRIM(gps_code) = '')
  AND (local_code IS NULL OR TRIM(local_code) = '')
ORDER BY iso_country, type;

-- Analyse airport elevation by country
SELECT
    iso_country,
    COUNT(*) AS airports_with_elevation,
    ROUND(AVG(elevation_ft), 2) AS avg_elevation_ft,
    MIN(elevation_ft) AS lowest_elevation_ft,
    MAX(elevation_ft) AS highest_elevation_ft
FROM airports
WHERE elevation_ft IS NOT NULL
GROUP BY iso_country
HAVING COUNT(*) >= 10
ORDER BY avg_elevation_ft DESC;

-- Count missing values across all airport columns
SELECT
    COUNT(*) AS total_rows,
    SUM(id IS NULL) AS missing_id,
    SUM(ident IS NULL OR TRIM(ident) = '') AS missing_ident,
    SUM(type IS NULL OR TRIM(type) = '') AS missing_type,
    SUM(name IS NULL OR TRIM(name) = '') AS missing_name,
    SUM(latitude_deg IS NULL) AS missing_latitude_deg,
    SUM(longitude_deg IS NULL) AS missing_longitude_deg,
    SUM(elevation_ft IS NULL) AS missing_elevation_ft,
    SUM(continent IS NULL OR TRIM(continent) = '') AS missing_continent,
    SUM(iso_country IS NULL OR TRIM(iso_country) = '') AS missing_iso_country,
    SUM(iso_region IS NULL OR TRIM(iso_region) = '') AS missing_iso_region,
    SUM(municipality IS NULL OR TRIM(municipality) = '') AS missing_municipality,
    SUM(scheduled_service IS NULL OR TRIM(scheduled_service) = '') AS missing_scheduled_service,
    SUM(icao_code IS NULL OR TRIM(icao_code) = '') AS missing_icao_code,
    SUM(iata_code IS NULL OR TRIM(iata_code) = '') AS missing_iata_code,
    SUM(gps_code IS NULL OR TRIM(gps_code) = '') AS missing_gps_code,
    SUM(local_code IS NULL OR TRIM(local_code) = '') AS missing_local_code,
    SUM(home_link IS NULL OR TRIM(home_link) = '') AS missing_home_link,
    SUM(wikipedia_link IS NULL OR TRIM(wikipedia_link) = '') AS missing_wikipedia_link,
    SUM(keywords IS NULL OR TRIM(keywords) = '') AS missing_keywords
FROM airports;

-- Create the cleaned airport table
CREATE TABLE airports_clean AS
SELECT
    id,
    TRIM(ident) AS ident,
    TRIM(type) AS type,
    TRIM(name) AS name,
    latitude_deg,
    longitude_deg,
    elevation_ft,
    TRIM(continent) AS continent,
    TRIM(iso_country) AS iso_country,
    TRIM(iso_region) AS iso_region,
    TRIM(municipality) AS municipality,
    TRIM(scheduled_service) AS scheduled_service,
    TRIM(icao_code) AS icao_code,
    TRIM(iata_code) AS iata_code,
    TRIM(gps_code) AS gps_code,
    TRIM(local_code) AS local_code
FROM airports;

-- Validate cleaned row count and unique airport IDs
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT id) AS unique_airport_ids
FROM airports_clean;
