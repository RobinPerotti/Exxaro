set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[ProductionTranBEL]
create table [fact].[ProductionTranBEL](
	[ProductionTranBELID]	bigint identity(1,1) primary key,
	[TranDate]					datetime			not null,
	[CompanyID]					bigint			not null,
	[BusinessUnitID]			bigint			not null,
	[ScenarioID]				bigint			not null,
	[UnitOfMeasureID]			bigint			not null,
	[KPIID]						bigint			not null,
	[CategoryID]				bigint			null,
	[ReconValue]				decimal(28, 2)	default 0,
	[Amount]						decimal(28, 2)	default 0,
	[Quantity]					decimal(28, 2)	default 0,
	[SourceInsertDate]		datetime			null,
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_productiontranbel_unique_productiontranbelid
on [fact].[ProductionTranBEL] ([ProductionTranBELID])

create nonclustered index incx_productiontranbel_trandate
on [fact].[ProductionTranBEL] ([TranDate])

create nonclustered index incx_productiontranbel_companyid
on [fact].[ProductionTranBEL] ([CompanyID])

create nonclustered index incx_productiontranbel_businessunitid
on [fact].[ProductionTranBEL] ([BusinessUnitID])

create nonclustered index incx_productiontranbel_scenarioid
on [fact].[ProductionTranBEL] ([ScenarioID])

create nonclustered index incx_productiontranbel_unitofmeasureid
on [fact].[ProductionTranBEL] ([UnitOfMeasureID])

create nonclustered index incx_productiontranbel_kpiid
on [fact].[ProductionTranBEL] ([KPIID])

create nonclustered index incx_productiontranbel_categoryid
on [fact].[ProductionTranBEL] ([CategoryID])

create nonclustered index incx_productiontranbel_sourceinsertdate
on [fact].[ProductionTranBEL] ([SourceInsertDate])



--select		[TranDate]			
--			  ,[CompanyID]			
--			  ,[BusinessUnitID]	
--			  ,[ScenarioID]		
--			  ,[UnitOfMeasureID]	
--			  ,[KPIID]				
--			  ,[CategoryID]		
--			  ,[ReconValue]		
--			  ,[Amount]				
--			  ,[Quantity]			
--			  ,[SourceInsertDate]
--			  ,[LoadDate]	
--into			#ProdGGF
--from			[fact].[ProductionTranBEL]


--insert into fact.ProductionTranBEL(
--				[TranDate]			
--			  ,[CompanyID]			
--			  ,[BusinessUnitID]	
--			  ,[ScenarioID]		
--			  ,[UnitOfMeasureID]	
--			  ,[KPIID]				
--			  ,[CategoryID]		
--			  ,[ReconValue]		
--			  ,[Amount]				
--			  ,[Quantity]			
--			  ,[SourceInsertDate]
--			  ,[LoadDate]	)
--select		[TranDate]			
--			  ,[CompanyID]			
--			  ,[BusinessUnitID]	
--			  ,[ScenarioID]		
--			  ,[UnitOfMeasureID]	
--			  ,[KPIID]				
--			  ,[CategoryID]		
--			  ,[ReconValue]		
--			  ,[Amount]				
--			  ,[Quantity]			
--			  ,[SourceInsertDate]
--			  ,[LoadDate]	
--from			#ProdGGF



--SELECT		TranDate, ScenarioID, UnitOfMeasureID, KPIID, CategoryID, Amount, ReconValue, SourceInsertDate, LoadDate
--into	#ProdBel
--FROM		fact.ProductionTranBEL


--insert into fact.ProductionTranBEL (
--	[CompanyID],
--	[BusinessUnitID],
--	[TranDate],
--	[ScenarioID],
--	[UnitOfMeasureID],
--	[KPIID],
--	[CategoryID],
--	[ReconValue],
--	[Amount],
--	[Quantity],
--	[SourceInsertDate],
--	[LoadDate])
--select 1 [CompanyID],
--	1 [BusinessUnitID],
--	[TranDate],
--	[ScenarioID],
--	[UnitOfMeasureID],
--	[KPIID],
--	[CategoryID],
--	[ReconValue],
--	[Amount],
--	0 [Quantity],
--	[SourceInsertDate],
--	[LoadDate]
--from #ProdBel