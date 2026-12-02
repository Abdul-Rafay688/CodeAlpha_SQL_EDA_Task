-- Q4. Do districts with more literate women have more women working?

SELECT
    COUNT(*)                                                     AS rows_used,
    ROUND(corr(literacy_female, participation_female)::numeric, 2) AS correlation
FROM district_area
WHERE literacy_female IS NOT NULL
  AND participation_female IS NOT NULL;

SELECT
    area_type,
    COUNT(*)                                                     AS rows_used,
    ROUND(corr(literacy_female, participation_female)::numeric, 2) AS correlation
FROM district_area
WHERE literacy_female IS NOT NULL
  AND participation_female IS NOT NULL
GROUP BY area_type;