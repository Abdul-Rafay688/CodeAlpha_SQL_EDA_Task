-- Q3. How big is the gap between men and women?
-- Median participation, men vs women, in each province and area.
-- Median UNEMPLOYMENT rate, men vs women.

SELECT
    province,
    area_type,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY participation_male)::numeric, 1)   AS median_men_pct,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY participation_female)::numeric, 1) AS median_women_pct
FROM district_area
WHERE participation_male IS NOT NULL
  AND participation_female IS NOT NULL
GROUP BY province, area_type
ORDER BY province, area_type;

SELECT
    COUNT(*) AS rows_used,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY unemployment_rate_male)::numeric, 1)   AS median_men_pct,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY unemployment_rate_female)::numeric, 1) AS median_women_pct
FROM district_area
WHERE unemployment_rate_male IS NOT NULL
  AND unemployment_rate_female IS NOT NULL;


SELECT province, district, area_type, participation_female, participation_male
FROM district_area
WHERE participation_female > 50
ORDER BY participation_female DESC;