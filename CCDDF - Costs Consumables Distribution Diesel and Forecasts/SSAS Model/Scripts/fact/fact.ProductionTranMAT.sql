set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[ProductionTranMAT]
create table [fact].[ProductionTranMAT](
	[ProductionTranMATID]	bigint identity(1,1) primary key,
	[TranDate]					datetime			null,
	[ProductionDate]			datetime			null,
	[CompanyID]					bigint			null,
	[BusinessUnitID]			bigint			null,
	[MineID]						bigint			null,
	[Tonnes]						decimal(38, 2)	default 0,
	[Budget]						decimal(28, 2)	default 0,
	[Forecast]					decimal(28, 2)	default 0,
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_productiontranmat_unique_productiontranmatid
on [fact].[ProductionTranMAT] ([ProductionTranMATID])

create nonclustered index incx_productiontranmat_trandate
on [fact].[ProductionTranMAT] ([TranDate])

create nonclustered index incx_productiontranmat_productiondate
on [fact].[ProductionTranMAT] ([ProductionDate])

create nonclustered index incx_productiontranmat_companyid
on [fact].[ProductionTranMAT] ([CompanyID])

create nonclustered index incx_productiontranmat_businessunitid
on [fact].[ProductionTranMAT] ([BusinessUnitID])

create nonclustered index incx_productiontranmat_mineid
on [fact].[ProductionTranMAT] ([MineID])


--select	[ProductionDate] [TranDate]			
--			,[ProductionDate]	
--			,[CompanyID]			
--			,[BusinessUnitID]	
--			,[MineID]				
--			,[Tonnes]				
--			,[Budget]				
--			,[Forecast]			
--			,[LoadDate]		
--into #ProdMAT
--from 		[fact].[ProductionTranMAT] 	


--insert into [fact].[ProductionTranMAT](
--			[TranDate]			
--			,[ProductionDate]	
--			,[CompanyID]			
--			,[BusinessUnitID]	
--			,[MineID]				
--			,[Tonnes]				
--			,[Budget]				
--			,[Forecast]			
--			,[LoadDate])	
--select [TranDate]			
--			,[ProductionDate]	
--			,[CompanyID]			
--			,[BusinessUnitID]	
--			,[MineID]				
--			,[Tonnes]				
--			,[Budget]				
--			,[Forecast]			
--			,[LoadDate]		
--from #ProdMAT			