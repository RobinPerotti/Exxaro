select   ValueTypeCode, 
         DocumentNumber, 
         ObjectNumber, 
         CompanyCode, 
         BusinessUnitCode, 
         CostCentre, 
         CostElement, 
         FinancialYear, 
         FinancialPeriod, 
         DocumentDate, 
         CostTranDate, 
         Scenario, 
         sum(Amount) [Amount],
         case when ValueTypeCode = '01' then sum(Amount) else 0 end  [Budget],
         case when ValueTypeCode = '04' then sum(Amount) else 0 end  [Actual]
into     [staging].[CostDaySummary]
from     staging.CostRawData (nolock) R
where    CompanyCode       in    ('GG01', 'LP01', 'EMC1', 'BC01')
  and    CostElement       in    ('0000406105','0000406204', '0000418010')
group by ValueTypeCode, 
         DocumentNumber, 
         ObjectNumber, 
         CompanyCode, 
         BusinessUnitCode, 
         CostCentre, 
         CostElement, 
         FinancialYear, 
         FinancialPeriod, 
         DocumentDate, 
         CostTranDate, 
         Scenario


select ValueTypeCode, 
         DocumentNumber, 
         ObjectNumber, 
         CompanyCode, 
         BusinessUnitCode, 
         CostCentre, 
         CostElement,
         KTEXT CostElementName,
         FinancialYear, 
         FinancialPeriod, 
         DocumentDate, 
         CostTranDate, 
         Scenario, 
         [Amount],
         [Budget],
         [Actual] 
from [staging].[CostDaySummary] (nolock) S
left outer join   [staging].[CSKU] (nolock) CE
   on    S.CostElement = CE.KStar
where S.CompanyCode = 'GG01' 
  and FinancialYear = 2026