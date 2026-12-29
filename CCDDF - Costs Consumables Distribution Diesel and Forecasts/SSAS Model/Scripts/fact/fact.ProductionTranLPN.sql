set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[ProductionTranLPN]
create table [fact].[ProductionTranLPN](
	[ProductionTranLPNID]	bigint identity(1,1) primary key,
	[TranDate]				datetime				not null,
	[CapturedDate]			date					not null,
	[PeriodStart]			date					not null,
	[PeriodEnd]				date					not null,
	[PeriodID]				bigint				not null,
	[CompanyID]				bigint				not null,
	[BusinessUnitID]		bigint				not null,
	[ScenarioID]			bigint				not null,
	[UnitOfMeasureID]		bigint				not null,
	[ThemeID]				bigint				not null,
	[RegionID]				bigint				not null,
	[KPIID]					bigint				null,
	[KPIL1ID]				bigint				null,
	[KPIL2ID]				bigint				null,
	[Amount]					decimal(18, 2)		default 0,
	[Quantity]				decimal(18, 2)		default 0,
	[LoadDateTime]			datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_productiontranlpn_unique_productiontranlpnid
on [fact].[ProductionTranLPN] ([ProductionTranLPNID])

create nonclustered index incx_productiontranlpn_trandate
on [fact].[ProductionTranLPN] ([TranDate])

create nonclustered index incx_productiontranlpn_capturedate
on [fact].[ProductionTranLPN] ([CapturedDate])

create nonclustered index incx_productiontranlpn_periodstart
on [fact].[ProductionTranLPN] ([PeriodStart])

create nonclustered index incx_productiontranlpn_periodend
on [fact].[ProductionTranLPN] ([PeriodEnd])

create nonclustered index incx_productiontranlpn_periodid
on [fact].[ProductionTranLPN] ([PeriodID])

create nonclustered index incx_productiontranlpn_companyid
on [fact].[ProductionTranLPN] ([CompanyID])

create nonclustered index incx_productiontranlpn_businessunitid
on [fact].[ProductionTranLPN] ([BusinessUnitID])

create nonclustered index incx_productiontranlpn_scenarioid
on [fact].[ProductionTranLPN] ([ScenarioID])

create nonclustered index incx_productiontranlpn_unitofmeasureid
on [fact].[ProductionTranLPN] ([UnitOfMeasureID])

create nonclustered index incx_productiontranlpn_themeid
on [fact].[ProductionTranLPN] ([ThemeID])

create nonclustered index incx_productiontranlpn_regionid
on [fact].[ProductionTranLPN] ([RegionID])

create nonclustered index incx_productiontranlpn_kpiid
on [fact].[ProductionTranLPN] ([KPIID])

create nonclustered index incx_productiontranlpn_kpil1id
on [fact].[ProductionTranLPN] ([KPIL1ID])

create nonclustered index incx_productiontranlpn_kpil2id
on [fact].[ProductionTranLPN] ([KPIL2ID])


--select			[PeriodStart] [TranDate]			
--					,[CapturedDate]		
--					,[PeriodStart]		
--					,[PeriodEnd]			
--					,[PeriodID]			
--					,[CompanyID]			
--					,[BusinessUnitID]	
--					,[ScenarioID]		
--					,[UnitOfMeasureID]	
--					,[ThemeID]			
--					,[RegionID]			
--					,[KPIID]				
--					,[KPIL1ID]			
--					,[KPIL2ID]			
--					,[Amount]				
--					,[Quantity]			
--					,[LoadDateTime]	
--into				#ProdLPN					
--from				[fact].[ProductionTranLPN]
--order by CapturedDate



--insert into fact.ProductionTranLPN (
--[TranDate]			
--					,[CapturedDate]		
--					,[PeriodStart]		
--					,[PeriodEnd]			
--					,[PeriodID]			
--					,[CompanyID]			
--					,[BusinessUnitID]	
--					,[ScenarioID]		
--					,[UnitOfMeasureID]	
--					,[ThemeID]			
--					,[RegionID]			
--					,[KPIID]				
--					,[KPIL1ID]			
--					,[KPIL2ID]			
--					,[Amount]				
--					,[Quantity]			
--					,[LoadDateTime]	)
--select [TranDate]			
--					,[CapturedDate]		
--					,[PeriodStart]		
--					,[PeriodEnd]			
--					,[PeriodID]			
--					,[CompanyID]			
--					,[BusinessUnitID]	
--					,[ScenarioID]		
--					,[UnitOfMeasureID]	
--					,[ThemeID]			
--					,[RegionID]			
--					,[KPIID]				
--					,[KPIL1ID]			
--					,[KPIL2ID]			
--					,[Amount]				
--					,[Quantity]			
--					,[LoadDateTime]
--from		#ProdLPN	
















--select [CompanyID]			
--	   ,[BusinessUnitID]	
--	   ,[CapturedDate]		
--	   ,[PeriodStart]		
--	   ,[PeriodEnd]			
--	   ,[PeriodID]			
--	   ,[ScenarioID]		
--	   ,[UnitOfMeasureID]	
--	   ,[ThemeID]			
--	   ,[RegionID]			
--	   ,[KPIID]				
--	   ,[KPIL1ID]			
--	   ,[KPIL2ID]			
--	   ,[Amount]			
--	   ,0 [Quantity]			
--	   ,[LoadDateTime]		
--into #ProdLPN
--from [fact].[ProductionTranLPN]

--insert into [fact].[ProductionTranLPN] (
--		[CompanyID]			
--	   ,[BusinessUnitID]	
--	   ,[CapturedDate]		
--	   ,[PeriodStart]		
--	   ,[PeriodEnd]			
--	   ,[PeriodID]			
--	   ,[ScenarioID]		
--	   ,[UnitOfMeasureID]	
--	   ,[ThemeID]			
--	   ,[RegionID]			
--	   ,[KPIID]				
--	   ,[KPIL1ID]			
--	   ,[KPIL2ID]			
--	   ,[Amount]			
--	   ,[Quantity]			
--	   ,[LoadDateTime])
--select [CompanyID]			
--	   ,[BusinessUnitID]	
--	   ,[CapturedDate]		
--	   ,[PeriodStart]		
--	   ,[PeriodEnd]			
--	   ,[PeriodID]			
--	   ,[ScenarioID]		
--	   ,[UnitOfMeasureID]	
--	   ,[ThemeID]			
--	   ,[RegionID]			
--	   ,[KPIID]				
--	   ,[KPIL1ID]			
--	   ,[KPIL2ID]			
--	   ,[Amount]			
--	   ,[Quantity]			
--	   ,[LoadDateTime]
--from #ProdLPN