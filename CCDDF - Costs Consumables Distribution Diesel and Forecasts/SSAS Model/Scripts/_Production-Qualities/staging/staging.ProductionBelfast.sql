set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[ProductionBelfast]
create table [staging].[ProductionBelfast](
	[ProductionBelfastID]	bigint identity(1,1) primary key,
	[Scenario]					nvarchar(100)	not null,
	[Version]					nvarchar(100)	not null,
	[ReconValue]				decimal(18, 2)	default 0,
	[Unit]						nvarchar(50)	not null,
	[KPI]							nvarchar(50)	not null,
	[LoadDateTime]				datetime			null,
	[Date]						datetime			not null,
	[SourceInsertDate]		datetime			null,
	[Category]					nvarchar(100)	null,
	[Value]						decimal(18, 2)	default 0,
) on [PRIMARY]
go

create unique index idx_productionbelfast_unique_productionbelfastid
on [staging].[ProductionBelfast] ([ProductionBelfastID])

create nonclustered index incx_productionbelfast_scenario
on [staging].[ProductionBelfast] ([Scenario])

create nonclustered index incx_productionbelfast_version
on [staging].[ProductionBelfast] ([Version])

create nonclustered index incx_productionbelfast_unit
on [staging].[ProductionBelfast] ([Unit])

create nonclustered index incx_productionbelfast_kpi
on [staging].[ProductionBelfast] ([KPI])

create nonclustered index incx_productionbelfast_date
on [staging].[ProductionBelfast] ([Date])

create nonclustered index incx_productionbelfast_sourceinsertdate
on [staging].[ProductionBelfast] ([SourceInsertDate])

create nonclustered index incx_productionbelfast_category
on [staging].[ProductionBelfast] ([Category])


--select  replace([Scenario],'Actual','Recon-Actual') [Scenario]
--		 ,[Scenario] [Version]			
--		 ,[ReconValue]		
--		 ,[Unit]				
--		 ,[KPI]					
--		 ,[LoadDateTime]		
--		 ,[Date]				
--		 ,[SourceInsertDate]
--		 ,[Category]			
--		 ,[Value]				
--into #ProdB
--from [staging].[ProductionBelfast]

--insert into [staging].[ProductionBelfast] (
--					[Scenario]
--		 ,[Version]			
--		 ,[ReconValue]		
--		 ,[Unit]				
--		 ,[KPI]					
--		 ,[LoadDateTime]		
--		 ,[Date]				
--		 ,[SourceInsertDate]
--		 ,[Category]			
--		 ,[Value])
--select [Scenario]
--		 ,[Version]			
--		 ,[ReconValue]		
--		 ,[Unit]				
--		 ,[KPI]					
--		 ,[LoadDateTime]		
--		 ,[Date]				
--		 ,[SourceInsertDate]
--		 ,[Category]			
--		 ,[Value]
--from #ProdB