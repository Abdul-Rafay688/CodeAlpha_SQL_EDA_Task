-- 01_create_staging.sql

-- WHAT THIS FILE DOES
--   Copies the raw CSV into a database table, exactly as it is.

-- WHY EVERY COLUMN IS TEXT
--   The raw numbers contain '-' and typos like '56..0'. A number column
--   would reject them, so we load everything as text and clean later.

-- INPUT : data/raw/GenderBasedEmploymentInPakistan2023.csv
-- OUTPUT: table stg_employment_raw   (4,730 rows)

DROP TABLE IF EXISTS stg_employment_raw;

CREATE TABLE stg_employment_raw (
    province   TEXT,
    division   TEXT,
    district   TEXT,
    indicator  TEXT,
    area_type  TEXT,
    total      TEXT,
    male       TEXT,
    female     TEXT
);

-- Load the CSV file into the table (run this from the repository root).
-- Using pgAdmin? \copy does not work there. Instead: right-click the table
-- > Import/Export Data > pick the CSV > turn on "Header".
\copy stg_employment_raw FROM 'data/raw/GenderBasedEmploymentInPakistan2023.csv' WITH (FORMAT csv, HEADER true)

-- Check: you should see 4730
SELECT COUNT(*) AS raw_rows FROM stg_employment_raw;
