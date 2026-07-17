-- Manufacturing Operations Dashboard
-- SQL Server / T-SQL starter queries
-- A staging table named ManufacturingOperations is assumed.

-- 1. Review records
SELECT TOP 20 *
FROM ManufacturingOperations
ORDER BY [Date] DESC, Line, Shift;

-- 2. Validate row count
SELECT COUNT(*) AS RecordCount
FROM ManufacturingOperations;

-- 3. Validate date range
SELECT
    MIN([Date]) AS FirstProductionDate,
    MAX([Date]) AS LastProductionDate
FROM ManufacturingOperations;

-- 4. Overall production summary
SELECT
    SUM(PlannedUnits) AS TotalPlannedUnits,
    SUM(ActualUnits) AS TotalActualUnits,
    SUM(ActualUnits) - SUM(PlannedUnits) AS OutputVariance,
    1.0 * SUM(ActualUnits) / NULLIF(SUM(PlannedUnits), 0)
        AS TargetAchievementRate
FROM ManufacturingOperations;

-- 5. Performance by production line
SELECT
    Line,
    SUM(PlannedUnits) AS PlannedUnits,
    SUM(ActualUnits) AS ActualUnits,
    SUM(ActualUnits) - SUM(PlannedUnits) AS OutputVariance,
    1.0 * SUM(ActualUnits) / NULLIF(SUM(PlannedUnits), 0)
        AS AchievementRate
FROM ManufacturingOperations
GROUP BY Line
ORDER BY AchievementRate DESC;

-- 6. Performance by shift
SELECT
    Shift,
    SUM(ActualUnits) AS ActualUnits,
    SUM(DowntimeMinutes) AS DowntimeMinutes,
    SUM(Defects) AS Defects,
    1.0 * SUM(Defects) / NULLIF(SUM(ActualUnits), 0)
        AS DefectRate
FROM ManufacturingOperations
GROUP BY Shift;

-- 7. Downtime by cause
SELECT
    DowntimeCause,
    COUNT(*) AS NumberOfRecords,
    SUM(DowntimeMinutes) AS TotalDowntimeMinutes,
    AVG(1.0 * DowntimeMinutes) AS AverageDowntimeMinutes
FROM ManufacturingOperations
GROUP BY DowntimeCause
ORDER BY TotalDowntimeMinutes DESC;

-- 8. Quality by product
SELECT
    Product,
    SUM(ActualUnits) AS ActualUnits,
    SUM(Defects) AS Defects,
    1.0 * SUM(Defects) / NULLIF(SUM(ActualUnits), 0)
        AS DefectRate,
    1.0 * (SUM(ActualUnits) - SUM(Defects))
        / NULLIF(SUM(ActualUnits), 0) AS YieldRate
FROM ManufacturingOperations
GROUP BY Product
ORDER BY DefectRate DESC;

-- 9. Energy efficiency by line
SELECT
    Line,
    SUM(EnergyKWh) AS TotalEnergyKWh,
    SUM(ActualUnits - Defects) AS GoodUnits,
    SUM(EnergyKWh)
        / NULLIF(SUM(ActualUnits - Defects), 0) AS EnergyPerGoodUnit
FROM ManufacturingOperations
GROUP BY Line
ORDER BY EnergyPerGoodUnit;

-- 10. Monthly production trend
SELECT
    YEAR([Date]) AS ProductionYear,
    MONTH([Date]) AS ProductionMonth,
    SUM(PlannedUnits) AS PlannedUnits,
    SUM(ActualUnits) AS ActualUnits,
    SUM(DowntimeMinutes) AS DowntimeMinutes,
    SUM(Defects) AS Defects
FROM ManufacturingOperations
GROUP BY YEAR([Date]), MONTH([Date])
ORDER BY ProductionYear, ProductionMonth;

-- 11. Records requiring quality review
SELECT *
FROM ManufacturingOperations
WHERE QualityStatus = 'Review'
ORDER BY [Date], Line, Shift;

-- 12. Rank production lines by output
WITH LinePerformance AS (
    SELECT
        Line,
        SUM(ActualUnits) AS ActualUnits
    FROM ManufacturingOperations
    GROUP BY Line
)
SELECT
    Line,
    ActualUnits,
    DENSE_RANK() OVER (ORDER BY ActualUnits DESC) AS OutputRank
FROM LinePerformance
ORDER BY OutputRank;

-- 13. Running monthly actual output
WITH MonthlyOutput AS (
    SELECT
        DATEFROMPARTS(YEAR([Date]), MONTH([Date]), 1) AS MonthStart,
        SUM(ActualUnits) AS ActualUnits
    FROM ManufacturingOperations
    GROUP BY YEAR([Date]), MONTH([Date])
)
SELECT
    MonthStart,
    ActualUnits,
    SUM(ActualUnits) OVER (
        ORDER BY MonthStart
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningActualUnits
FROM MonthlyOutput
ORDER BY MonthStart;

-- 14. Find line and shift combinations below 90% achievement
SELECT
    Line,
    Shift,
    SUM(PlannedUnits) AS PlannedUnits,
    SUM(ActualUnits) AS ActualUnits,
    1.0 * SUM(ActualUnits) / NULLIF(SUM(PlannedUnits), 0)
        AS AchievementRate
FROM ManufacturingOperations
GROUP BY Line, Shift
HAVING 1.0 * SUM(ActualUnits) / NULLIF(SUM(PlannedUnits), 0) < 0.90
ORDER BY AchievementRate;

-- Add additional queries during the eight-week study plan.
