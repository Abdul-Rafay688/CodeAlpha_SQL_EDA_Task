-- WHAT THIS FILE DOES
--   Asks: "Can I trust this data?"
--   Part A looks at the RAW data (what was wrong).
--   Part B checks the CLEAN data (is it now sensible?).

-- A1. How many duplicate rows were there?

SELECT COUNT(*) AS all_rows FROM stg_employment_raw;

SELECT COUNT(*) AS rows_without_duplicates
FROM (SELECT DISTINCT * FROM stg_employment_raw) AS unique_rows;

-- A2. How many '-' placeholders ("no value") are in each column?

SELECT
    SUM(CASE WHEN total  = '-' THEN 1 ELSE 0 END) AS dashes_in_total,
    SUM(CASE WHEN male   = '-' THEN 1 ELSE 0 END) AS dashes_in_male,
    SUM(CASE WHEN female = '-' THEN 1 ELSE 0 END) AS dashes_in_female
FROM stg_employment_raw;

-- A3. Which rows have a typo with two dots, like '56..0'?

SELECT district, indicator, area_type, total, male, female
FROM stg_employment_raw
WHERE total LIKE '%..%' OR male LIKE '%..%' OR female LIKE '%..%';

-- A4. Which names have a double space inside them?

SELECT DISTINCT indicator
FROM stg_employment_raw
WHERE indicator LIKE '%  %';


-- B1. How many values are missing for each indicator?

SELECT
    indicator,
    COUNT(*)                   AS total_rows,
    COUNT(*) - COUNT(total)    AS missing_total,
    COUNT(*) - COUNT(male)     AS missing_male,
    COUNT(*) - COUNT(female)   AS missing_female
FROM employment_clean
GROUP BY indicator
ORDER BY missing_female DESC;

-- B2. Does every district have the same number of rows?

SELECT rows_per_district, COUNT(*) AS number_of_districts
FROM (
    SELECT district, COUNT(*) AS rows_per_district
    FROM employment_clean
    GROUP BY district
) AS counts
GROUP BY rows_per_district;

-- B3. Do the numbers add up? Male + Female should be about equal to Total.

SELECT
    COUNT(*) AS rows_checked,
    ROUND(100.0 * SUM(CASE WHEN ABS(male + female - total) <= 0.05 * total THEN 1 ELSE 0 END)
          / COUNT(*), 1) AS percent_that_add_up
FROM employment_clean
WHERE unit = 'count'
  AND total > 0
  AND male IS NOT NULL
  AND female IS NOT NULL;

-- B4. Employed + Unemployed should be about equal to the Labour Force.

SELECT
    COUNT(*) AS rows_checked,
    ROUND(100.0 * SUM(CASE WHEN ABS(employed_total + unemployed_total - labour_force_total)
                                 <= 0.05 * labour_force_total THEN 1 ELSE 0 END)
          / COUNT(*), 1) AS percent_that_add_up
FROM district_area
WHERE employed_total IS NOT NULL
  AND unemployed_total IS NOT NULL
  AND labour_force_total > 0;


SELECT province, district, area_type,
       labour_force_total, employed_total, unemployed_total,
       ROUND(100.0 * ABS(employed_total + unemployed_total - labour_force_total)
             / labour_force_total, 1) AS percent_off
FROM district_area
WHERE employed_total IS NOT NULL
  AND unemployed_total IS NOT NULL
  AND labour_force_total > 0
ORDER BY percent_off DESC
LIMIT 5;

-- B6. A percentage must be between 0 and 100.

SELECT district, area_type, indicator, total, male, female
FROM employment_clean
WHERE unit = 'percent'
  AND (total NOT BETWEEN 0 AND 100
    OR male NOT BETWEEN 0 AND 100
    OR female NOT BETWEEN 0 AND 100);

-- B7. Suspicious values: female unemployment of 50% or more.

SELECT province, district, area_type,
       unemployment_rate_female, labour_force_female
FROM district_area
WHERE unemployment_rate_female >= 50
ORDER BY unemployment_rate_female DESC;
