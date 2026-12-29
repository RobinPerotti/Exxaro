set ansi_nulls on
go

set quoted_identifier on
go


alter view [dbo].[uvw_production_belfast] 
as
		select			Scenario,
						ReconValue, 
						Unit, 
						KPI, 
						LoadDateTime, 
						[Date], 
						SourceInsertDate, 
						Category, 
						isnull([Value],0) [Value],
						isnull([Value],0) Amount,
						case when KPI in ('Overburden', 'Waste', 'Topsoil & Softs', 'Dozing') then 'Waste/Overburden'
							 when KPI like '%ROM%' then 'ROM'
							 else null end [MiningKPI],
						case when KPI = 'Middlings' then 'RB4'
							 when KPI = 'Export (RB2)' then 'RB2'
							 when KPI = 'Crush & Stack' then 'RB3'
							 else null end [ProductKPI]
		from			[staging].[ProductionBelfast] (nolock)

go


