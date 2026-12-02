-- WHAT THIS FILE DOES
--   Reshapes the data so that ONE ROW = ONE DISTRICT in ONE AREA
--   (Rural or Urban), with one column per measure.

CREATE OR REPLACE VIEW district_area AS
SELECT
    province,
    division,
    district,
    area_type,

    -- people counts

    MAX(CASE WHEN indicator = 'Labour Force' THEN total  END) AS labour_force_total,
    MAX(CASE WHEN indicator = 'Labour Force' THEN female END) AS labour_force_female,
    MAX(CASE WHEN indicator = 'Employed'     THEN total  END) AS employed_total,
    MAX(CASE WHEN indicator = 'Unemployed'   THEN total  END) AS unemployed_total,
    MAX(CASE WHEN indicator = 'Unemployed'   THEN female END) AS unemployed_female,

    -- unemployment rate (%)

    MAX(CASE WHEN indicator = 'Unemployment Rate (%)' THEN total  END) AS unemployment_rate_total,
    MAX(CASE WHEN indicator = 'Unemployment Rate (%)' THEN male   END) AS unemployment_rate_male,
    MAX(CASE WHEN indicator = 'Unemployment Rate (%)' THEN female END) AS unemployment_rate_female,

    -- participation rate (%): share of working-age people in the labour force

    MAX(CASE WHEN indicator = 'Refined Participation Rate (%)' THEN total  END) AS participation_total,
    MAX(CASE WHEN indicator = 'Refined Participation Rate (%)' THEN male   END) AS participation_male,
    MAX(CASE WHEN indicator = 'Refined Participation Rate (%)' THEN female END) AS participation_female,

    -- literacy rate (%)

    MAX(CASE WHEN indicator = 'Literacy Rate (%)' THEN total  END) AS literacy_total,
    MAX(CASE WHEN indicator = 'Literacy Rate (%)' THEN female END) AS literacy_female,

    -- other measures (%)

    MAX(CASE WHEN indicator = 'Underemployment Rate (%)' THEN total END) AS underemployment_total,
    MAX(CASE WHEN indicator = 'Agriculture Employee (%)' THEN total END) AS agriculture_share_total,
    MAX(CASE WHEN indicator = 'Industry Employee (%)'    THEN total END) AS industry_share_total,
    MAX(CASE WHEN indicator = 'Services Employee (%)'    THEN total END) AS services_share_total,
    MAX(CASE WHEN indicator = 'Informal Activity (%)'    THEN total END) AS informal_share_total

FROM employment_clean
WHERE area_type IN ('Rural', 'Urban')      -- 'All Areas' rows have no rural/urban split
GROUP BY province, division, district, area_type;

SELECT COUNT(*) AS rows, COUNT(DISTINCT district) AS districts FROM district_area;
