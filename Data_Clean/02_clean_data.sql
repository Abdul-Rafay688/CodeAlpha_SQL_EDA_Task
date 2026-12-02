-- 02_clean_data.sql
--
-- WHAT THIS FILE DOES
--   Cleans the data in small, separate steps. Each step fixes ONE problem.
--
-- INPUT : stg_employment_raw   (raw text, 4,730 rows)
-- OUTPUT: employment_clean     (real numbers, 4,706 rows)
--
-- Missing values are NOT filled in. A '-' simply becomes NULL (= unknown).

-- STEP 1. Make a working copy and remove duplicate rows.
--         DISTINCT keeps only one copy of every identical row.

DROP TABLE IF EXISTS employment_text;
CREATE TABLE employment_text AS
SELECT DISTINCT * FROM stg_employment_raw;

-- STEP 2. Remove extra spaces at the start and end of every text value.

UPDATE employment_text
SET province  = TRIM(province),
    division  = TRIM(division),
    district  = TRIM(district),
    indicator = TRIM(indicator),
    area_type = TRIM(area_type),
    total     = TRIM(total),
    male      = TRIM(male),
    female    = TRIM(female);

-- STEP 3. Fix double spaces inside names

UPDATE employment_text
SET division  = REPLACE(division,  '  ', ' '),
    district  = REPLACE(district,  '  ', ' '),
    indicator = REPLACE(indicator, '  ', ' ');

-- STEP 4. Write the province name in full.

UPDATE employment_text SET province = 'Khyber Pakhtunkhwa' WHERE province = 'KPK';

-- STEP 5. Fix misspelled district names (only the ones I am sure about).

UPDATE employment_text SET district = 'Sialkot'           WHERE district = 'Sailkot';
UPDATE employment_text SET district = 'Gujrat'            WHERE district = 'Gujarat';
UPDATE employment_text SET district = 'Jacobabad'         WHERE district = 'Jacobadad';
UPDATE employment_text SET district = 'Matiari'           WHERE district = 'Matiri';
UPDATE employment_text SET district = 'Thatta'            WHERE district = 'Thattah';
UPDATE employment_text SET district = 'Loralai'           WHERE district = 'Lorali';
UPDATE employment_text SET district = 'Killa Saifullah'   WHERE district = 'Killah Saifullah';
UPDATE employment_text SET district = 'Killa Abdullah'    WHERE district = 'Qilla Abdullah';
UPDATE employment_text SET district = 'Qambar Shahdadkot' WHERE district = 'Kambar Sahahadad Kot';

-- STEP 6. Turn the placeholders '-' and '.' into NULL ("no value").

UPDATE employment_text SET total  = NULL WHERE total  IN ('-', '.');
UPDATE employment_text SET male   = NULL WHERE male   IN ('-', '.');
UPDATE employment_text SET female = NULL WHERE female IN ('-', '.');

-- STEP 7. Fix typos like '56..0' (two dots) -> '56.0'.

UPDATE employment_text SET total  = REPLACE(total,  '..', '.') WHERE total  LIKE '%..%';
UPDATE employment_text SET male   = REPLACE(male,   '..', '.') WHERE male   LIKE '%..%';
UPDATE employment_text SET female = REPLACE(female, '..', '.') WHERE female LIKE '%..%';

-- STEP 8. Build the final table, converting the text columns to real numbers.
--         We also add a 'unit' column, because one column mixes counts,
--         percentages and hours.

DROP VIEW  IF EXISTS district_area;        -- (it depends on employment_clean)
DROP TABLE IF EXISTS employment_clean;
CREATE TABLE employment_clean AS
SELECT
    province,
    division,
    district,
    indicator,
    area_type,
    CAST(total  AS NUMERIC) AS total,
    CAST(male   AS NUMERIC) AS male,
    CAST(female AS NUMERIC) AS female,
    CASE
        WHEN RIGHT(indicator, 3) = '(%)'   THEN 'percent'          -- names ending in (%)
        WHEN indicator LIKE 'Mean Hours%'  THEN 'hours_per_week'
        ELSE 'count'
    END AS unit
FROM employment_text;

DROP TABLE employment_text;   -- no longer needed


SELECT COUNT(*) AS clean_rows FROM employment_clean;

SELECT province, district, indicator, area_type, COUNT(*) AS copies
FROM employment_clean
GROUP BY province, district, indicator, area_type
HAVING COUNT(*) > 1;
