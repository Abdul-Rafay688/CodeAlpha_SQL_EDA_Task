-- Q5. What goes together with high unemployment?
-- a = only rural districts.
-- b = only urban districts.

SELECT
    ROUND(corr(unemployment_rate_total, services_share_total)::numeric, 2)    AS services_share,
    ROUND(corr(unemployment_rate_total, industry_share_total)::numeric, 2)    AS industry_share,
    ROUND(corr(unemployment_rate_total, agriculture_share_total)::numeric, 2) AS agriculture_share,
    ROUND(corr(unemployment_rate_total, informal_share_total)::numeric, 2)    AS informal_share,
    ROUND(corr(unemployment_rate_total, literacy_total)::numeric, 2)          AS literacy,
    ROUND(corr(unemployment_rate_total, participation_total)::numeric, 2)     AS participation,
    ROUND(corr(unemployment_rate_total, underemployment_total)::numeric, 2)   AS underemployment
FROM district_area;


SELECT
    ROUND(corr(unemployment_rate_total, services_share_total)::numeric, 2)    AS services_share,
    ROUND(corr(unemployment_rate_total, industry_share_total)::numeric, 2)    AS industry_share,
    ROUND(corr(unemployment_rate_total, agriculture_share_total)::numeric, 2) AS agriculture_share,
    ROUND(corr(unemployment_rate_total, informal_share_total)::numeric, 2)    AS informal_share,
    ROUND(corr(unemployment_rate_total, literacy_total)::numeric, 2)          AS literacy,
    ROUND(corr(unemployment_rate_total, participation_total)::numeric, 2)     AS participation,
    ROUND(corr(unemployment_rate_total, underemployment_total)::numeric, 2)   AS underemployment
FROM district_area
WHERE area_type = 'Rural';


SELECT
    ROUND(corr(unemployment_rate_total, services_share_total)::numeric, 2)    AS services_share,
    ROUND(corr(unemployment_rate_total, industry_share_total)::numeric, 2)    AS industry_share,
    ROUND(corr(unemployment_rate_total, agriculture_share_total)::numeric, 2) AS agriculture_share,
    ROUND(corr(unemployment_rate_total, informal_share_total)::numeric, 2)    AS informal_share,
    ROUND(corr(unemployment_rate_total, literacy_total)::numeric, 2)          AS literacy,
    ROUND(corr(unemployment_rate_total, participation_total)::numeric, 2)     AS participation,
    ROUND(corr(unemployment_rate_total, underemployment_total)::numeric, 2)   AS underemployment
FROM district_area
WHERE area_type = 'Urban';

