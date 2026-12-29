set ansi_nulls on
go

set quoted_identifier on
go
--drop table [pending].[ProductionTranLPN]
create table [pending].[ProductionTranLPN](
	[ProductionTranLPNID]	bigint identity(1,1) primary key,
	[TranDate]					datetime				not null,
	[CapturedDate]				date					not null,
	[PeriodStart]				date					not null,
	[PeriodEnd]					date					not null,
	[PeriodID]					bigint				not null,
	[CompanyID]					bigint				not null,
	[BusinessUnitID]			bigint				not null,
	[ScenarioID]				bigint				not null,
	[UnitOfMeasureID]			bigint				not null,
	[ThemeID]					bigint				not null,
	[RegionID]					bigint				not null,
	[KPIID]						bigint				null,
	[KPIL1ID]					bigint				null,
	[KPIL2ID]					bigint				null,
	[Amount]						decimal(18, 2)		default 0,
	[Quantity]					decimal(18, 2)		default 0,
	[LoadDateTime]				datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_productiontranlpn_unique_productiontranlpnid
on [pending].[ProductionTranLPN] ([ProductionTranLPNID])

create nonclustered index incx_productiontranlpn_trandate
on [pending].[ProductionTranLPN] ([TranDate])

create nonclustered index incx_productiontranlpn_capturedate
on [pending].[ProductionTranLPN] ([CapturedDate])

create nonclustered index incx_productiontranlpn_periodstart
on [pending].[ProductionTranLPN] ([PeriodStart])

create nonclustered index incx_productiontranlpn_periodend
on [pending].[ProductionTranLPN] ([PeriodEnd])

create nonclustered index incx_productiontranlpn_periodid
on [pending].[ProductionTranLPN] ([PeriodID])

create nonclustered index incx_productiontranlpn_companyid
on [pending].[ProductionTranLPN] ([CompanyID])

create nonclustered index incx_productiontranlpn_businessunitid
on [pending].[ProductionTranLPN] ([BusinessUnitID])

create nonclustered index incx_productiontranlpn_scenarioid
on [pending].[ProductionTranLPN] ([ScenarioID])

create nonclustered index incx_productiontranlpn_unitofmeasureid
on [pending].[ProductionTranLPN] ([UnitOfMeasureID])

create nonclustered index incx_productiontranlpn_themeid
on [pending].[ProductionTranLPN] ([ThemeID])

create nonclustered index incx_productiontranlpn_regionid
on [pending].[ProductionTranLPN] ([RegionID])

create nonclustered index incx_productiontranlpn_kpiid
on [pending].[ProductionTranLPN] ([KPIID])

create nonclustered index incx_productiontranlpn_kpil1id
on [pending].[ProductionTranLPN] ([KPIL1ID])

create nonclustered index incx_productiontranlpn_kpil2id
on [pending].[ProductionTranLPN] ([KPIL2ID])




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
--from				[pending].[ProductionTranLPN]
--order by CapturedDate



--insert into [pending].ProductionTranLPN (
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