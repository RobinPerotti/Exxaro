set ansi_nulls on
go

set quoted_identifier on
go
--drop table [pending].[ProductionTranBEL]
create table [pending].[ProductionTranBEL](
	[ProductionTranBELID]	bigint identity(1,1) primary key,
	[TranDate]					datetime				not null,
	[CompanyID]					bigint				not null,
	[BusinessUnitID]			bigint				not null,
	[ScenarioID]				bigint				not null,
	[UnitOfMeasureID]			bigint				not null,
	[KPIID]						bigint				not null,
	[CategoryID]				bigint				null,
	[ReconValue]				decimal(28, 2)		default 0,
	[Amount]						decimal(28, 2)		default 0,
	[Quantity]					decimal(28, 2)		default 0,
	[SourceInsertDate]		datetime				null,
	[LoadDate]					datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_productiontranbel_unique_productiontranbelid
on [pending].[ProductionTranBEL] ([ProductionTranBELID])

create nonclustered index inpx_productiontranbel_trandate
on [pending].[ProductionTranBEL] ([TranDate])

create nonclustered index inpx_productiontranbel_companyid
on [pending].[ProductionTranBEL] ([CompanyID])

create nonclustered index inpx_productiontranbel_businessunitid
on [pending].[ProductionTranBEL] ([BusinessUnitID])

create nonclustered index inpx_productiontranbel_scenarioid
on [pending].[ProductionTranBEL] ([ScenarioID])

create nonclustered index inpx_productiontranbel_unitofmeasureid
on [pending].[ProductionTranBEL] ([UnitOfMeasureID])

create nonclustered index inpx_productiontranbel_kpiid
on [pending].[ProductionTranBEL] ([KPIID])

create nonclustered index inpx_productiontranbel_categoryid
on [pending].[ProductionTranBEL] ([CategoryID])

create nonclustered index inpx_productiontranbel_sourceinsertdate
on [pending].[ProductionTranBEL] ([SourceInsertDate])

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
--into			#ProdGG
--from			[pending].[ProductionTranBEL]


--insert into pending.ProductionTranBEL(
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
--from			#ProdGG