USE [RDM_Finance]
GO

set ansi_nulls on
go
alter table [fact].[ForecastTran]
alter column [Version] nvarchar(20)		null
set quoted_identifier on
go
--drop table [fact].[ForecastTran]
create table [fact].[ForecastTran](
	[ForecastTranID]		bigint identity(1,1) primary key,
	[CompanyID]				bigint				null,
	[BusinessUnitID]		bigint				null,
	[ScenarioID]			bigint				null,
	[ScenarioDetID]		bigint				null,
	[Version]				nvarchar(20)		null,
	[CostCentreID]			bigint				null,
	[CostElementID]		bigint				null,
	[CC_CE_ID]				bigint				null,
	[CurrencyID]			bigint				null,
	[TranDate]				datetime				null,
	[ForecastDate]			datetime				null,
	[ForecastNumber]		int					null,
	[Amount]					decimal(28, 2)		default 0,
	[Scenario]				nvarchar(20)		null,
	[LoadDateTime]			datetime				default getdate(),
) on [PRIMARY] 
go

create unique index idx_forecasttran_unique_forecasttranid 
on [fact].[ForecastTran] ([ForecastTranID])

create nonclustered index incx_forecasttran_forecastnumber
on [fact].[ForecastTran] ([ForecastNumber])

create nonclustered index incx_forecasttran_companyid
on [fact].[ForecastTran] ([CompanyID])

create nonclustered index incx_forecasttran_businessunitid
on [fact].[ForecastTran] ([BusinessUnitID])

create nonclustered index incx_forecasttran_scenarioid
on [fact].[ForecastTran] ([ScenarioID])

create nonclustered index incx_forecasttran_costcentreid
on [fact].[ForecastTran] ([CostCentreID])

create nonclustered index incx_forecasttran_costelementid
on [fact].[ForecastTran] ([CostElementID])

create nonclustered index incx_forecasttran_cc_ce_id
on [fact].[ForecastTran] ([CC_CE_ID])

create nonclustered index incx_forecasttran_currencyid
on [fact].[ForecastTran] ([CurrencyID])

create nonclustered index incx_forecasttran_trandate
on [fact].[ForecastTran] ([TranDate])



--select [CompanyID]			
--		 ,[BusinessUnitID]	
--		 ,[ScenarioID]		
--		 ,[ScenarioDetID]	
--		 ,[Version]			
--		 ,[CostCentreID]		
--		 ,[CostElementID]	
--		 ,[CC_CE_ID]			
--		 ,[CurrencyID]		
--		 ,[ForecastDate] [TranDate]			
--		 ,[ForecastDate]		
--		 ,[ForecastNumber]	
--		 ,[Amount]				
--		 ,[Scenario]			
--		 ,[Load_date] [LoadDateTime]		
--into #FC
--from [fact].[ForecastTran]

--insert into fact.ForecastTran (
--				[CompanyID]			
--			,[BusinessUnitID]	
--			,[ScenarioID]		
--			,[ScenarioDetID]	
--			,[Version]			
--			,[CostCentreID]		
--			,[CostElementID]	
--			,[CC_CE_ID]			
--			,[CurrencyID]		
--			,[TranDate]			
--			,[ForecastDate]		
--			,[ForecastNumber]	
--			,[Amount]				
--			,[Scenario]			
--			,[LoadDateTime])
--select   [CompanyID]			
--			,[BusinessUnitID]	
--			,[ScenarioID]		
--			,[ScenarioDetID]	
--			,[Version]			
--			,[CostCentreID]		
--			,[CostElementID]	
--			,[CC_CE_ID]			
--			,[CurrencyID]		
--			,[TranDate]			
--			,[ForecastDate]		
--			,[ForecastNumber]	
--			,[Amount]				
--			,[Scenario]			
--			,[LoadDateTime]	
--from #FC			