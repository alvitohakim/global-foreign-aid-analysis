-- =========================================================================
-- PORTFOLIO PROJECT: GLOBAL FOREIGN AID & ODA ANALYSIS
-- Author: Pito
-- File: portfolio_queries.sql
-- Description: Kumpulan query SQL untuk mengekstrak wawasan (insights) 
--              dari dataset Foreign Aid berdasarkan hasil analisis data.
-- =========================================================================

-- 1. Total aid per year
-- Menghitung total bantuan (ODA) secara global setiap tahunnya.
SELECT 
    year, 
    SUM(oda_amount) AS total_aid_global
FROM foreign_aid_net
GROUP BY year
ORDER BY year ASC;

-- 2. Top 10 Donor Organizations
-- Menemukan 10 entitas atau organisasi penyumbang terbesar sepanjang masa.
SELECT 
    entity, 
    SUM(oda_amount) AS total_aid_given
FROM foreign_aid_net
GROUP BY entity
ORDER BY total_aid_given DESC
LIMIT 10;

-- 3. Growth Aid by Year
-- Melihat perbedaan (pertumbuhan) total bantuan dari tahun ke tahun.
WITH YearlyAid AS (
    SELECT year, SUM(oda_amount) AS total_aid
    FROM foreign_aid_net
    GROUP BY year
)
SELECT 
    year,
    total_aid,
    total_aid - LAG(total_aid) OVER(ORDER BY year) AS aid_growth
FROM YearlyAid;

-- 4. Highest Average Aid
-- Mencari entitas dengan rata-rata sumbangan tahunan tertinggi.
SELECT 
    entity, 
    AVG(oda_amount) AS avg_aid_per_year
FROM foreign_aid_net
GROUP BY entity
ORDER BY avg_aid_per_year DESC
LIMIT 10;

-- 5. Aid Growth Trend
-- Melihat persentase tren pertumbuhan (Growth Trend) bantuan per tahun.
WITH YearlyAid AS (
    SELECT year, SUM(oda_amount) AS total_aid
    FROM foreign_aid_net
    GROUP BY year
)
SELECT 
    year,
    total_aid,
    ROUND(((total_aid - LAG(total_aid) OVER(ORDER BY year)) / LAG(total_aid) OVER(ORDER BY year)) * 100, 2) AS growth_percentage
FROM YearlyAid;

-- 6. Organizations with Most Consistent Aid
-- Melihat organisasi yang paling konsisten menyumbang (berdasarkan frekuensi tahun).
SELECT 
    entity, 
    COUNT(DISTINCT year) AS years_active
FROM foreign_aid_net
GROUP BY entity
ORDER BY years_active DESC;

-- 7. Total Organizations
-- Menghitung jumlah total organisasi/entitas unik yang ada di dalam dataset.
SELECT 
    COUNT(DISTINCT entity) AS total_unique_organizations
FROM foreign_aid_net;

-- 8. Aid After 2020
-- Melihat total bantuan yang diberikan mulai dari tahun 2020 ke atas.
SELECT 
    entity, 
    SUM(oda_amount) AS total_aid_post_2020
FROM foreign_aid_net
WHERE year >= 2020
GROUP BY entity
ORDER BY total_aid_post_2020 DESC;

-- 9. Total Aid Worldwide
-- Menghitung akumulasi keseluruhan bantuan di seluruh dunia sepanjang waktu.
SELECT 
    SUM(oda_amount) AS total_historical_aid_worldwide
FROM foreign_aid_net;

-- 10. Organizations Starting From Highest Growth
-- Melihat organisasi berdasarkan selisih lonjakan bantuan terbesar mereka (Max vs Min).
SELECT 
    entity,
    MAX(oda_amount) AS max_aid_given,
    MIN(oda_amount) AS min_aid_given,
    (MAX(oda_amount) - MIN(oda_amount)) AS aid_growth_difference
FROM foreign_aid_net
GROUP BY entity
ORDER BY aid_growth_difference DESC;
