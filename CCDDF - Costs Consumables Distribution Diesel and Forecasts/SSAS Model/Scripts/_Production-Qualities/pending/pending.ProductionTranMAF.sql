set ansi_nulls on
go

set quoted_identifier on
go
--drop table [pending].[ProductionTranMAF]
create table [pending].[ProductionTranMAF](
	[ProductionTranMAFID]	bigint identity(1,1) primary key,
	[TranDate]					datetime			not null,
	[ReportDate]				datetime			not null,
	[CompanyID]					bigint			not null,
	[BusinessUnitID]			bigint			not null,
	[KPIID]						bigint			not null,
	[ProductID]					bigint			null,
	[ScenarioID]				bigint			null,
	[CategoryID]				bigint			null,
	[UnitOfMeasureID]			bigint			null,
	[Amount]						decimal(28, 4)	default 0,
	[Quantity]					decimal(28, 4)	default 0,
	[SourceLoadDate]			datetime			null,
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_productiontranmaf_unique_productiontranmafid
on [pending].[ProductionTranMAF] ([ProductionTranMAFID])

create nonclustered index incx_productiontranmaf_trandate
on [pending].[ProductionTranMAF] ([TranDate])

create nonclustered index incx_productiontranmaf_reportdate
on [pending].[ProductionTranMAF] ([ReportDate])

create nonclustered index incx_productiontranmaf_companyid
on [pending].[ProductionTranMAF] ([CompanyID])

create nonclustered index incx_productiontranmaf_businessunitid
on [pending].[ProductionTranMAF] ([BusinessUnitID])

create nonclustered index incx_productiontranmaf_kpiid
on [pending].[ProductionTranMAF] ([KPIID])

create nonclustered index incx_productiontranmaf_productid
on [pending].[ProductionTranMAF] ([ProductID])

create nonclustered index incx_productiontranmaf_scenarioid
on [pending].[ProductionTranMAF] ([ScenarioID])

create nonclustered index incx_productiontranmaf_categoryid
on [pending].[ProductionTranMAF] ([CategoryID])

create nonclustered index incx_productiontranmaf_unitofmeasureid
on [pending].[ProductionTranMAF] ([UnitOfMeasureID])


--select			[ReportDate] [TranDate]			
--					,[ReportDate]		
--					,[CompanyID]			
--					,[BusinessUnitID]	
--					,[KPIID]				
--					,[ProductID]			
--					,[ScenarioID]		
--					,[CategoryID]		
--					,[UnitOfMeasureID]	
--					,[Amount]				
--					,[Quantity]			
--					,[SourceLoadDate]	
--					,[LoadDate]	
--into		#ProdMAF
--from [pending].[ProductionTranMAF]

--insert into [pending].[ProductionTranMAF] (
--					[TranDate]			
--					,[ReportDate]		
--					,[CompanyID]			
--					,[BusinessUnitID]	
--					,[KPIID]				
--					,[ProductID]			
--					,[ScenarioID]		
--					,[CategoryID]		
--					,[UnitOfMeasureID]	
--					,[Amount]				
--					,[Quantity]			
--					,[SourceLoadDate]	
--					,[LoadDate]	)
--select			[TranDate]			
--					,[ReportDate]		
--					,[CompanyID]			
--					,[BusinessUnitID]	
--					,[KPIID]				
--					,[ProductID]			
--					,[ScenarioID]		
--					,[CategoryID]		
--					,[UnitOfMeasureID]	
--					,[Amount]				
--					,[Quantity]			
--					,[SourceLoadDate]	
--					,[LoadDate]	
--from #ProdMAF
