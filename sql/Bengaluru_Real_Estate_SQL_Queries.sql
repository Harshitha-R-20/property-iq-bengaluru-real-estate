-- Bengaluru Real Estate Analytics
-- SQL Business Analysis
-- Database: SQLite

-- Database tables
SELECT name AS table_name
FROM sqlite_master
WHERE type = 'table'
ORDER BY name;

-- Listing counts
SELECT
    'Rental' AS listing_type,
    COUNT(*) AS total_listings
FROM rentals

UNION ALL

SELECT
    'Sale' AS listing_type,
    COUNT(*) AS total_listings
FROM sales;

-- Rental prices by locality
SELECT
    locality,
    COUNT(*) AS property_count,
    ROUND(AVG(monthly_rent_inr), 2) AS average_rent,
    MIN(monthly_rent_inr) AS minimum_rent,
    MAX(monthly_rent_inr) AS maximum_rent
FROM rental_apartments
GROUP BY locality
ORDER BY average_rent DESC;

-- Affordable rentals
SELECT
    locality,
    society,
    area_sq_ft,
    furnishing,
    monthly_rent_inr,
    rent_per_sq_ft
FROM rental_apartments
WHERE monthly_rent_inr <= 30000
AND area_sq_ft >= 900
ORDER BY monthly_rent_inr ASC;

-- Affordable sale properties
SELECT
    locality,
    society,
    area_sq_ft,
    sale_price_lakh,
    sale_price_per_sq_ft
FROM sale_apartments
WHERE sale_price_inr <= 10000000
ORDER BY sale_price_per_sq_ft ASC;

-- Rental market segmentation
SELECT
    locality,
    CASE
        WHEN monthly_rent_inr < 25000
            THEN 'Budget'
        WHEN monthly_rent_inr < 40000
            THEN 'Mid-range'
        WHEN monthly_rent_inr < 60000
            THEN 'Premium'
        ELSE 'Luxury'
    END AS market_segment,
    COUNT(*) AS property_count
FROM rental_apartments
GROUP BY locality, market_segment
ORDER BY locality, property_count DESC;

-- Furnishing analysis
SELECT
    locality,
    furnishing,
    COUNT(*) AS property_count,
    ROUND(AVG(monthly_rent_inr), 2)
        AS average_rent,
    ROUND(AVG(rent_per_sq_ft), 2)
        AS average_rent_per_sqft
FROM rental_apartments
GROUP BY locality, furnishing
HAVING COUNT(*) >= 3
ORDER BY locality, average_rent DESC;

-- Rental and sale market join
WITH rental_stats AS (
    SELECT
        locality,
        COUNT(*) AS rental_count,
        AVG(monthly_rent_inr) AS avg_rent
    FROM rental_apartments
    GROUP BY locality
),

sale_stats AS (
    SELECT
        locality,
        COUNT(*) AS sale_count,
        AVG(sale_price_inr) AS avg_sale_price
    FROM sale_apartments
    GROUP BY locality
)

SELECT
    r.locality,
    r.rental_count,
    s.sale_count,
    ROUND(r.avg_rent, 2) AS average_rent,
    ROUND(s.avg_sale_price / 100000, 2)
        AS average_sale_price_lakh,
    ROUND(
        r.avg_rent * 12.0 /
        NULLIF(s.avg_sale_price, 0) * 100,
        2
    ) AS estimated_mean_yield_pct
FROM rental_stats r
INNER JOIN sale_stats s
    ON r.locality = s.locality
ORDER BY estimated_mean_yield_pct DESC;

-- Rental yield ranking
SELECT
    locality,
    median_rent,
    median_price_lakh,
    area_adjusted_yield_pct,
    sample_quality,
    DENSE_RANK() OVER (
        ORDER BY area_adjusted_yield_pct DESC
    ) AS yield_rank
FROM investment_summary
ORDER BY yield_rank;

-- Top three affordable apartments
WITH ranked_properties AS (
    SELECT
        locality,
        society,
        listing_id,
        area_sq_ft,
        monthly_rent_inr,
        ROW_NUMBER() OVER (
            PARTITION BY locality
            ORDER BY monthly_rent_inr ASC,
                     listing_id
        ) AS property_rank
    FROM rental_apartments
)

SELECT *
FROM ranked_properties
WHERE property_rank <= 3
ORDER BY locality, property_rank;

-- Rental price benchmarking
WITH property_benchmark AS (
    SELECT
        locality,
        society,
        monthly_rent_inr,
        rent_per_sq_ft,
        AVG(rent_per_sq_ft) OVER (
            PARTITION BY locality
        ) AS locality_avg
    FROM rental_apartments
)

SELECT
    locality,
    society,
    monthly_rent_inr,
    ROUND(rent_per_sq_ft, 2) AS rent_per_sqft,
    ROUND(locality_avg, 2) AS locality_avg,
    ROUND(
        (rent_per_sq_ft - locality_avg) /
        NULLIF(locality_avg, 0) * 100,
        2
    ) AS deviation_pct
FROM property_benchmark
ORDER BY deviation_pct ASC;

-- Rental listing share
SELECT
    locality,
    COUNT(*) AS property_count,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS listing_share_pct
FROM rental_apartments
GROUP BY locality
ORDER BY listing_share_pct DESC;

-- Historical capital growth
WITH historical_comparison AS (
    SELECT
        period,
        period_order,
        submarket,
        segment,
        range_midpoint,
        LAG(range_midpoint) OVER (
            PARTITION BY submarket, segment
            ORDER BY period_order
        ) AS previous_value,
        LAG(period) OVER (
            PARTITION BY submarket, segment
            ORDER BY period_order
        ) AS previous_period
    FROM historical_capital
    WHERE range_midpoint IS NOT NULL
    AND period_order IS NOT NULL
)

SELECT
    submarket,
    segment,
    previous_period,
    period,
    previous_value,
    range_midpoint AS current_value,
    ROUND(
        (range_midpoint - previous_value) /
        NULLIF(previous_value, 0) * 100,
        2
    ) AS price_change_pct
FROM historical_comparison
WHERE previous_value IS NOT NULL
ORDER BY submarket, segment, period_order;

-- Metro development analysis
SELECT
    metro_line,
    metro_status,
    COUNT(*) AS station_records
FROM metro_stations
GROUP BY metro_line, metro_status
ORDER BY metro_line, station_records DESC;

-- Relative affordability and yield
SELECT
    locality,
    median_price_lakh,
    median_rent,
    area_adjusted_yield_pct,
    sample_quality
FROM investment_summary
WHERE median_price_lakh < (
    SELECT AVG(median_price_lakh)
    FROM investment_summary
)
AND area_adjusted_yield_pct > (
    SELECT AVG(area_adjusted_yield_pct)
    FROM investment_summary
)
ORDER BY area_adjusted_yield_pct DESC;

-- Dashboard view
SELECT *
FROM locality_market_dashboard;
