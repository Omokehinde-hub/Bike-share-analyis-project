/****************************************************************************************
Author      : Azeez Kehinde
Project     : Bike Share Revenue & Profit Analysis
Purpose     : 
    - Combine bike share datasets across two years
    - Join operational data with cost information
    - Calculate revenue and profit metrics for analysis and visualization
Last Updated: 2026-01-09
****************************************************************************************/

-- =========================
-- Step 1: Combine yearly datasets
-- =========================
-- This Common Table Expression (CTE) merges bike share data
-- from two different years into a single unified dataset.

WITH cte AS (
    SELECT *
    FROM bike_share_yr_0
    
    UNION
    
    SELECT *
    FROM bike_share_yr_1
)

-- =========================
-- Step 2: Revenue & Profit Analysis
-- =========================
-- This query:
-- 1. Selects key operational dimensions (date, time, season, rider type)
-- 2. Joins the combined bike share data with cost information
-- 3. Calculates revenue and profit at a granular level

SELECT 
    dteday,                 -- Ride date
    season,                 -- Season of the year
    a.yr,                   -- Year indicator
    weekday,                -- Day of the week
    hr,                     -- Hour of the day
    rider_type,             -- Type of rider (e.g., casual or registered)
    riders,                 -- Number of riders
    price,                  -- Price per ride
    COGS,                   -- Cost of goods sold per ride
    
    -- Revenue calculation
    riders * price AS revenue,
    
    -- Profit calculation
    (riders * price) - (riders * COGS) AS profit

FROM cte a

-- Join cost data to attach pricing and cost information
LEFT JOIN cost_table b
    ON a.yr = b.yr;
