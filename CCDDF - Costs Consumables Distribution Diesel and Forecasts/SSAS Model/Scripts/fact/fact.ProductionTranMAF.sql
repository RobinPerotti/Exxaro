set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[ProductionTranMAF]
create table [fact].[ProductionTranMAF](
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
on [fact].[ProductionTranMAF] ([ProductionTranMAFID])

create nonclustered index incx_productiontranmaf_trandate
on [fact].[ProductionTranMAF] ([TranDate])

create nonclustered index incx_productiontranmaf_reportdate
on [fact].[ProductionTranMAF] ([ReportDate])

create nonclustered index incx_productiontranmaf_companyid
on [fact].[ProductionTranMAF] ([CompanyID])

create nonclustered index incx_productiontranmaf_businessunitid
on [fact].[ProductionTranMAF] ([BusinessUnitID])

create nonclustered index incx_productiontranmaf_kpiid
on [fact].[ProductionTranMAF] ([KPIID])

create nonclustered index incx_productiontranmaf_productid
on [fact].[ProductionTranMAF] ([ProductID])

create nonclustered index incx_productiontranmaf_scenarioid
on [fact].[ProductionTranMAF] ([ScenarioID])

create nonclustered index incx_productiontranmaf_categoryid
on [fact].[ProductionTranMAF] ([CategoryID])

create nonclustered index incx_productiontranmaf_unitofmeasureid
on [fact].[ProductionTranMAF] ([UnitOfMeasureID])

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
--from [fact].[ProductionTranMAF]

--insert into [fact].[ProductionTranMAF] (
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
