create table #Recon (
		ReconID		bigint identity(1,1) not null,
		FinancialYear	int				null,
		ScenarioSub		nvarchar(20)	null,
		NumberOfRows	bigint			default 0,
		Amount			decimal(28,2)	default 0,
		Actual			decimal(28,2)	default 0,
		Budget			decimal(28,2)	default 0,
		Forecast			decimal(28,2)	default 0
		)


insert into #Recon
		(FinancialYear, ScenarioSub, NumberOfRows, Amount, Actual, Budget, Forecast)
select FinancialYear, Worksheet, count(*) NumberOfRows, sum(AMount) AmountTotal, Sum(Actual) ActualTotal, Sum(Budget) BudgetTotal, sum(Forecast) ForecastTotal
from fact.CoalPerformance (nolock)
Where FinancialYear = 2026
and Scenario = 'Forecast'
group by FinancialYear, WorkSheet
order by right(cast(replace(WorkSheet,'FC',0) as nvarchar(3)),2) Desc

insert into #Recon
		(FinancialYear, ScenarioSub, NumberOfRows, Amount, Actual, Budget, Forecast)
select FinancialYear, concat('AC',cast(right(cast(replace(ScenarioSub,'Forecast_',0) as nvarchar(3)),2) as nvarchar(2))), count(*) NumberOfRows, sum(AMount) AmountTotal, Sum(Actual) ActualTotal, Sum(Budget) BudgetTotal, sum(Forecast) ForecastTotal
from fact.CoalPerformance (nolock)
Where FinancialYear = 2026
and Scenario = 'Actual'
group by FinancialYear, ScenarioSub
order by right(cast(replace(ScenarioSub,'Forecast_',0) as nvarchar(3)),2) Desc

insert into #Recon
		(FinancialYear, ScenarioSub, NumberOfRows, Amount, Actual, Budget, Forecast)
select FinancialYear, Worksheet, count(*) NumberOfRows, sum(AMount) AmountTotal, Sum(Actual) ActualTotal, Sum(Budget) BudgetTotal, sum(Forecast) ForecastTotal
from fact.CoalPerformance (nolock)
Where FinancialYear = 2026
and Scenario = 'Budget'
and ScenarioSub = 'Forecast_10'
group by FinancialYear, WorkSheet
order by right(cast(replace(WorkSheet,'FC',0) as nvarchar(3)),2) Desc

insert into #Recon
		(FinancialYear, ScenarioSub, NumberOfRows, Amount, Actual, Budget, Forecast)
select FinancialYear, ScenarioSub, count(*) NumberOfRows, sum(AMount) AmountTotal, Sum(Actual) ActualTotal, Sum(Budget) BudgetTotal, sum(Forecast) ForecastTotal
from fact.CoalPerformance (nolock)
Where FinancialYear = 2025
and Scenario = 'Actual'
and ScenarioSub = 'Actual'
group by FinancialYear, ScenarioSub

insert into #Recon
		(FinancialYear, ScenarioSub, NumberOfRows, Amount, Actual, Budget, Forecast)
select FinancialYear, ScenarioSub, count(*) NumberOfRows, sum(AMount) AmountTotal, Sum(Actual) ActualTotal, Sum(Budget) BudgetTotal, sum(Forecast) ForecastTotal
from fact.CoalPerformance (nolock)
Where FinancialYear = 2025
and Scenario = 'Budget'
and ScenarioSub = 'Budget'
group by FinancialYear, ScenarioSub

insert into #Recon
		(FinancialYear, ScenarioSub, NumberOfRows, Amount, Actual, Budget, Forecast)
select FinancialYear, ScenarioSub, count(*) NumberOfRows, sum(AMount) AmountTotal, Sum(Actual) ActualTotal, Sum(Budget) BudgetTotal, sum(Forecast) ForecastTotal
from fact.CoalPerformance (nolock)
Where FinancialYear = 2024
and Scenario = 'Actual'
and ScenarioSub = 'Actual'
group by FinancialYear, ScenarioSub

select * from #Recon