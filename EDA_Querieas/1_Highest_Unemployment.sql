-- Q1. Which provinces have the highest unemployment?
-- Also by Rural and Urban

SELECT
    province,
    SUM(unemployed_total)                                         AS unemployed_people,
    SUM(labour_force_total)                                       AS labour_force_people,
    ROUND(100.0 * SUM(unemployed_total) / SUM(labour_force_total), 1) AS unemployment_pct
FROM district_area
WHERE unemployed_total IS NOT NULL
  AND labour_force_total IS NOT NULL
GROUP BY province
ORDER BY unemployment_pct DESC;

-- split into Rural and Urban.

SELECT
    province,
    area_type,
    ROUND(100.0 * SUM(unemployed_total) / SUM(labour_force_total), 1) AS unemployment_pct
FROM district_area
WHERE unemployed_total IS NOT NULL
  AND labour_force_total IS NOT NULL
GROUP BY province, area_type
ORDER BY province, area_type;