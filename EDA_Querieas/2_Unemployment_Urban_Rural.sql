-- Q2. Is unemployment higher in urban areas than in rural areas?
-- Median unemployment rate, Rural vs Urban (all districts).
-- In how many districts is the urban rate higher than the rural rate?


SELECT
    area_type,
    COUNT(unemployment_rate_total)  AS districts,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY unemployment_rate_total)::numeric, 1)
                                    AS median_unemployment_pct
FROM district_area
GROUP BY area_type;

WITH rural_vs_urban AS (
    SELECT
        district,
        MAX(CASE WHEN area_type = 'Rural' THEN unemployment_rate_total END) AS rural_rate,
        MAX(CASE WHEN area_type = 'Urban' THEN unemployment_rate_total END) AS urban_rate
    FROM district_area
    GROUP BY district
)
SELECT
    COUNT(*)                                                  AS districts_with_both_rates,
    SUM(CASE WHEN urban_rate > rural_rate THEN 1 ELSE 0 END)  AS urban_higher_in,
    ROUND(100.0 * SUM(CASE WHEN urban_rate > rural_rate THEN 1 ELSE 0 END) / COUNT(*), 0)
                                                              AS percent_of_districts
FROM rural_vs_urban
WHERE rural_rate IS NOT NULL
  AND urban_rate IS NOT NULL;
