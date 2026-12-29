SELECT		Scenario, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, FinancialYear, LoadDate,
			'Forecast_1' [View],
			[FinancialPeriod],
			[PeriodRef],
			[MonthName],
			[Amount]
FROM		staging.CoalPerformanceData
WHERE		(CoalPerformanceDataID between 1 and 12)

SELECT 
    CoalPerformanceDataID
    [Amount]
FROM 
    (SELECT CoalPerformanceDataID, [View] HeaderRow, [Amount] [Total] 
    FROM staging.CoalPerformanceData
    group by CoalPerformanceDataID) AS CoalData
PIVOT
    (
        SUM([Total]) -- 1. Choose your aggregation (SUM, MAX, COUNT, etc.)
        FOR HeaderRow IN ([Actual], [Budget], [Forecast_1], [Forecast_2], [Forecast_3], [Forecast_4], [Forecast_5], [Forecast_6],
                                           [Forecast_7], [Forecast_8], [Forecast_9], [Forecast_10], [Forecast_11], [Forecast_12]) -- 2. Define target row values
    ) AS CoalPivot;



SELECT DATEPART(quarter, getdate())
