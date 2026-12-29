truncate table [fact].[ProductionTranBEL]

insert into [fact].[ProductionTranBEL](
				[CompanyID],
				[BusinessUnitID],
				ScenarioID,
				ReconValue,
				[UnitOfMeasureID],
				KPIID,
				LoadDate,
				TranDate,
				SourceInsertDate,
				CategoryID,
				[Amount])
SELECT		1 [CompanyID],
				1 [BusinessUnitID],
				S.ScenarioID, 
				B.ReconValue, 
				U.[UnitOfMeasureID], 
				K.KPIID,
				B.LoadDateTime,
				B.[Date], 
				B.SourceInsertDate, 
				C.CategoryID, 
				isnull(B.[Value],0)
FROM			staging.ProductionBelfast B
left outer join	[dim].[Scenario] S
	on			B.Scenario = S.Scenario
left outer join	[dim].[UnitOfMeasure] U
	on			B.Unit = U.UnitOfMeasure
left outer join [dim].[ProductionKPI] K
	on			B.KPI = K.KPI
left outer join [dim].[Category] C
	on			B.Category = C.[CategoryName]
where B.[Date] <= '2026-09-30'

truncate table [pending].[ProductionTranBEL]
insert into [pending].[ProductionTranBEL](
				[CompanyID],
				[BusinessUnitID],
				ScenarioID,
				ReconValue,
				[UnitOfMeasureID],
				KPIID,
				LoadDate,
				TranDate,
				SourceInsertDate,
				CategoryID,
				[Amount])
SELECT 		1 [CompanyID],
				1 [BusinessUnitID],
				S.ScenarioID, 
				B.ReconValue, 
				U.[UnitOfMeasureID], 
				K.KPIID,
				B.LoadDateTime,
				B.[Date], 
				B.SourceInsertDate, 
				C.CategoryID, 
				isnull(B.[Value],0)
FROM			staging.ProductionBelfast B --60008
left outer join	[dim].[Scenario] S
	on			B.Scenario = S.Scenario
left outer join	[dim].[UnitOfMeasure] U
	on			B.Unit = U.UnitOfMeasure
left outer join [dim].[ProductionKPI] K
	on			B.KPI = K.KPI
left outer join [dim].[Category] C
	on			B.Category = C.[CategoryName]
where B.[Date] > '2026-09-30'





truncate table [pending].[ProductionTranBEL]
truncate table [fact].[ProductionTranBEL]
truncate table staging.ProductionBelfast

select count(*)
from staging.ProductionBelfast
    

select sum(C1)
from (
select count(*) C1
from [pending].[ProductionTranBEL]
union all select count(*) C1
from[fact].[ProductionTranBEL]) P