select [Year], count(*) NumberOfRows, sum(Value) [Amount]
from ecc.RD_ActualBudgetCosts
group by [Year]
order by [Year]


select [Year], count(*) NumberOfRows, sum(Value) [Amount]
from dbo.RD_ActualBudgetCostsStg
group by [Year]
order by [Year]

select [Year], count(*) NumberOfRows, sum(Value) [Amount]
from ecc.RD_Cost_All
group by [Year]
order by [Year]