  select 	[Year], [CompanyCode], ValueType, CostElement, [Month] MonthNo, ObjectNumber,	sum([Value]) Total	
  from      ecc.RD_ActualBudgetCostsStg
  where companycode in  ('BC01', 'GG01','EMC1','LP01')
  group by  ObjectNumber, [CompanyCode], [Year], ValueType, CostElement, [Month]
  order by  [CompanyCode], [Year], [Month], ValueType, CostElement, ObjectNumber

  select 	[Year], [CompanyCode], ValueType, CostElement, [Month] MonthNo, sum([Value]) Total	
  from      dbo.ActualBudgetCosts
   where companycode in  ('BC01', 'GG01','EMC1','LP01')
  group by  [CompanyCode], [Year], ValueType, CostElement, [Month]
  order by  [CompanyCode], [Year], [Month], ValueType, CostElement