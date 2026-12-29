set ansi_nulls on
go

set quoted_identifier on
go
--drop table [pending].[ProductionTranMAT]
create table [pending].[ProductionTranMAT](
	[ProductionTranMATID]	bigint identity(1,1) primary key,
	[TranDate]					datetime			null,
	[ProductionDate]			datetime			null,
	[CompanyID]					bigint			null,
	[BusinessUnitID]			bigint			null,
	[MineID]						bigint			null,
	[Tonnes]						decimal(38, 2)	default 0,
	[Budget]						decimal(28, 2)	default 0,
	[Forecast]					decimal(28, 2)	default 0,
	[LoadDate]					datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_productiontranmat_unique_productiontranmatid
on [pending].[ProductionTranMAT] ([ProductionTranMATID])

create nonclustered index incx_productiontranmat_trandate
on [pending].[ProductionTranMAT] ([TranDate])

create nonclustered index incx_productiontranmat_productiondate
on [pending].[ProductionTranMAT] ([ProductionDate])

create nonclustered index incx_productiontranmat_companyid
on [pending].[ProductionTranMAT] ([CompanyID])

create nonclustered index incx_productiontranmat_businessunitid
on [pending].[ProductionTranMAT] ([BusinessUnitID])

create nonclustered index incx_productiontranmat_mineid
on [pending].[ProductionTranMAT] ([MineID])



--select [ProductionDate]	 [TranDate]			
--		 ,[ProductionDate]	
--		 ,[CompanyID]			
--		 ,[BusinessUnitID]	
--		 ,[MineID]				
--		 ,[Tonnes]				
--		 ,[Budget]				
--		 ,[Forecast]			
--		 ,[LoadDate]
--into		#ProdMT		 
--from		[pending].[ProductionTranMAT]		 



--insert into [pending].[ProductionTranMAT] (
--		[TranDate]			
--		 ,[ProductionDate]	
--		 ,[CompanyID]			
--		 ,[BusinessUnitID]	
--		 ,[MineID]				
--		 ,[Tonnes]				
--		 ,[Budget]				
--		 ,[Forecast]			
--		 ,[LoadDate])
--select [TraNDate]			
--		 ,[ProductionDate]	
--		 ,[CompanyID]			
--		 ,[BusinessUnitID]	
--		 ,[MineID]				
--		 ,[Tonnes]				
--		 ,[Budget]				
--		 ,[Forecast]			
--		 ,[LoadDate]
--from		#ProdMT