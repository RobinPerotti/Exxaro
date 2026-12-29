set ansi_nulls on
go

set quoted_identifier on
go
--drop table [pending].[ProductionTranGG]
create table [pending].[ProductionTranGG](
	[PendingProdTranGGID]	bigint identity(1,1) primary key,
	[TranDate]					datetime			null,
	[PeriodStart]				datetime			null,
	[CompanyID]					bigint			not null, 
	[BusinessUnitID]			bigint			not null, 
	[MeasureID]					bigint			null,
	[IntervalType]				nvarchar(50)	null,
	[ScenarioID]				bigint			null,
	[DisplayNameIDL1]			bigint			null,
	[DisplayNameIDL3]			bigint			null,
	[KPIID]						bigint			null,
	[KPIL1ID]					bigint			null,
	[KPIL2ID]					bigint			null,
	[KPIL3ID]					bigint			null,
	[KPIL4ID]					bigint			null,
	[KPIL5ID]					bigint			null,
	[LocationID]				bigint			null,
	[LOC_L1ID]					bigint			null,
	[LOC_L2ID]					bigint			null,
	[LOC_L3ID]					bigint			null,
	[LOC_L4ID]					bigint			null,
	[LOC_L5ID]					bigint			null,
	[Amount]						decimal(28,2)	default 0,
	[Quantity]					decimal(28,2)	default 0,
	[LimitLowLow]				decimal(28,2)	default 0,
	[LimitLow]					decimal(28,2)	default 0,
	[LimitHigh]					decimal(28,2)	default 0,
	[LimitHighHigh]			decimal(28,2)	default 0,
	[SourceLoadDateTime]		datetime			default getdate(),
	[LastUpdate]				datetime			default getdate(),
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_productiontrangg_unique_pendingprodtranggid
on [pending].[ProductionTranGG] ([PendingProdTranGGID])

create nonclustered index ncidx_productiontrangg_trandate
on [pending].[ProductionTranGG] ([TranDate])

create nonclustered index ncidx_productiontrangg_periodstart
on [pending].[ProductionTranGG] ([PeriodStart])

create nonclustered index ncidx_productiontrangg_companyid
on [pending].[ProductionTranGG] ([CompanyID])

create nonclustered index ncidx_productiontrangg_businessunitid
on [pending].[ProductionTranGG] ([BusinessUnitID])

create nonclustered index ncidx_productiontrangg_measureid
on [pending].[ProductionTranGG] ([MeasureID])

create nonclustered index ncidx_productiontrangg_scenarioid
on [pending].[ProductionTranGG] ([ScenarioID])

create nonclustered index ncidx_productiontrangg_intervaltype
on [pending].[ProductionTranGG] ([IntervalType])

create nonclustered index ncidx_productiontrangg_displaynameid
on [pending].[ProductionTranGG] ([DisplayNameIDL1])

create nonclustered index ncidx_productiontrangg_displaynameidl3
on [pending].[ProductionTranGG] ([DisplayNameIDL3])

create nonclustered index ncidx_productiontrangg_kpiid
on [pending].[ProductionTranGG] ([KPIID])

create nonclustered index ncidx_productiontrangg_kpil1id
on [pending].[ProductionTranGG] ([KPIL1ID])

create nonclustered index ncidx_productiontrangg_kpil2id
on [pending].[ProductionTranGG] ([KPIL2ID])

create nonclustered index ncidx_productiontrangg_kpil3id
on [pending].[ProductionTranGG] ([KPIL3ID])

create nonclustered index ncidx_productiontrangg_kpil4id
on [pending].[ProductionTranGG] ([KPIL4ID])

create nonclustered index ncidx_productiontrangg_kpil5id
on [pending].[ProductionTranGG] ([KPIL5ID])

create nonclustered index ncidx_ProductionTranGG_locationid
on [pending].[ProductionTranGG] ([LocationID])

create nonclustered index ncidx_ProductionTranGG_loc_l1id
on [pending].[ProductionTranGG] ([LOC_L1ID])

create nonclustered index ncidx_ProductionTranGG_loc_l2id
on [pending].[ProductionTranGG] ([LOC_L2ID])

create nonclustered index ncidx_ProductionTranGG_loc_l3id
on [pending].[ProductionTranGG] ([LOC_L3ID])

create nonclustered index ncidx_ProductionTranGG_loc_l4id
on [pending].[ProductionTranGG] ([LOC_L4ID])

create nonclustered index ncidx_ProductionTranGG_loc_l5id
on [pending].[ProductionTranGG] ([LOC_L5ID])




--select [PeriodStart] [TranDate]				
--		,[PeriodStart]			
--		,[CompanyID]				
--		,[BusinessUnitID]		
--		,[MeasureID]				
--		,[IntervalType]			
--		,[ScenarioID]			
--		,[DisplayNameIDL1]		
--		,[DisplayNameIDL3]		
--		,[KPIID]					
--		,[KPIL1ID]				
--		,[KPIL2ID]				
--		,[KPIL3ID]				
--		,[KPIL4ID]				
--		,[KPIL5ID]				
--		,[LocationID]			
--		,[LOC_L1ID]				
--		,[LOC_L2ID]				
--		,[LOC_L3ID]				
--		,[LOC_L4ID]				
--		,[LOC_L5ID]				
--		,[Amount]					
--		,[Quantity]				
--		,[LimitLowLow]			
--		,[LimitLow]				
--		,[LimitHigh]				
--		,[LimitHighHigh]		
--		,[SourceLoadDateTime]	
--		,[LastUpdate]			
--		,[LoadDate]		
--into	#ProdG
--from pending.ProductionTranGG		


--insert into pending.ProductionTranGG	 (
--				 [TranDate]				
--		,[PeriodStart]			
--		,[CompanyID]				
--		,[BusinessUnitID]		
--		,[MeasureID]				
--		,[IntervalType]			
--		,[ScenarioID]			
--		,[DisplayNameIDL1]		
--		,[DisplayNameIDL3]		
--		,[KPIID]					
--		,[KPIL1ID]				
--		,[KPIL2ID]				
--		,[KPIL3ID]				
--		,[KPIL4ID]				
--		,[KPIL5ID]				
--		,[LocationID]			
--		,[LOC_L1ID]				
--		,[LOC_L2ID]				
--		,[LOC_L3ID]				
--		,[LOC_L4ID]				
--		,[LOC_L5ID]				
--		,[Amount]					
--		,[Quantity]				
--		,[LimitLowLow]			
--		,[LimitLow]				
--		,[LimitHigh]				
--		,[LimitHighHigh]		
--		,[SourceLoadDateTime]	
--		,[LastUpdate]			
--		,[LoadDate])
--select [TranDate]				
--		,[PeriodStart]			
--		,[CompanyID]				
--		,[BusinessUnitID]		
--		,[MeasureID]				
--		,[IntervalType]			
--		,[ScenarioID]			
--		,[DisplayNameIDL1]		
--		,[DisplayNameIDL3]		
--		,[KPIID]					
--		,[KPIL1ID]				
--		,[KPIL2ID]				
--		,[KPIL3ID]				
--		,[KPIL4ID]				
--		,[KPIL5ID]				
--		,[LocationID]			
--		,[LOC_L1ID]				
--		,[LOC_L2ID]				
--		,[LOC_L3ID]				
--		,[LOC_L4ID]				
--		,[LOC_L5ID]				
--		,[Amount]					
--		,[Quantity]				
--		,[LimitLowLow]			
--		,[LimitLow]				
--		,[LimitHigh]				
--		,[LimitHighHigh]		
--		,[SourceLoadDateTime]	
--		,[LastUpdate]			
--		,[LoadDate]
--from #ProdG
