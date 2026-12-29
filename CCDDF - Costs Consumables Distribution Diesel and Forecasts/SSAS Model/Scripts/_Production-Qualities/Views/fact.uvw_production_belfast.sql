set ansi_nulls on
go

set quoted_identifier on
go


alter view [fact].[uvw_production_belfast] 
as
		select				Co.CompanyCode,
							Co.CompanyName Company,
							Bu.BusinessUnit BusinessUnitCode,
							Bu.BusinessUnitName BusinessUnit,
							S.Scenario,
							B.ReconValue, 
							U.UnitOfMeasureCode Unit, 
							K.KPI, 
							B.LoadDate LoadDateTime, 
							B.TranDate [Date], 
							B.SourceInsertDate, 
							C.CategoryName Category, 
							isnull([Amount],0) [Value],
							isnull([Amount],0) Amount,
							case when K.KPI in ('Overburden', 'Waste', 'Topsoil & Softs', 'Dozing') then 'Waste/Overburden'
								 when K.KPI like '%ROM%' then 'ROM'
								 else null end [MiningKPI],
							case when K.KPI = 'Middlings' then 'RB4'
								 when K.KPI = 'Export (RB2)' then 'RB2'
								 when K.KPI = 'Crush & Stack' then 'RB3'
								 else null end [ProductKPI]
		from				[fact].[ProductionTranBEL] B (nolock)
		left outer join		[dim].[Scenario] S (nolock)
			on				B.ScenarioID = S.ScenarioID
		left outer join		[dim].[UnitOfMeasure] U (nolock)
			on				B.UnitOfMeasureID = U.UnitOfMeasureID
		left outer join		[dim].[ProductionKPI] K (nolock)
			on				B.KPIID = K.[KPIID]
		left outer join		[dim].[Category] C (nolock)
			on				B.CategoryID = C.CategoryID
		left outer join		[dim].[Company] Co (nolock)
			on				B.CompanyID = Co.CompanyID
		left outer join		[dim].[BusinessUnit] Bu (nolock)
			on				B.BusinessUnitID = Bu.BusinessUnitID
		union all 
		select				Co.CompanyCode,
							Co.CompanyName Company,
							Bu.BusinessUnit BusinessUnitCode,
							Bu.BusinessUnitName BusinessUnit,
							S.Scenario,
							B.ReconValue, 
							U.UnitOfMeasureCode Unit, 
							K.KPI, 
							B.LoadDate LoadDateTime, 
							B.TranDate [Date], 
							B.SourceInsertDate, 
							C.CategoryName Category, 
							isnull([Amount],0) [Value],
							isnull([Amount],0) Amount,
							case when K.KPI in ('Overburden', 'Waste', 'Topsoil & Softs', 'Dozing') then 'Waste/Overburden'
								 when K.KPI like '%ROM%' then 'ROM'
								 else null end [MiningKPI],
							case when K.KPI = 'Middlings' then 'RB4'
								 when K.KPI = 'Export (RB2)' then 'RB2'
								 when K.KPI = 'Crush & Stack' then 'RB3'
								 else null end [ProductKPI]
		from				[pending].[ProductionTranBEL] B (nolock)
		left outer join		[dim].[Scenario] S (nolock)
			on				B.ScenarioID = S.ScenarioID
		left outer join		[dim].[UnitOfMeasure] U (nolock)
			on				B.UnitOfMeasureID = U.UnitOfMeasureID
		left outer join		[dim].[ProductionKPI] K (nolock)
			on				B.KPIID = K.[KPIID]
		left outer join		[dim].[Category] C (nolock)
			on				B.CategoryID = C.CategoryID
		left outer join		[dim].[Company] Co (nolock)
			on				B.CompanyID = Co.CompanyID
		left outer join		[dim].[BusinessUnit] Bu (nolock)
			on				B.BusinessUnitID = Bu.BusinessUnitID

GO


