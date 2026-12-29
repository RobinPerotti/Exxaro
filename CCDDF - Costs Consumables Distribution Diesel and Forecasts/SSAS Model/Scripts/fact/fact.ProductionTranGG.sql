set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[ProductionTranGG]
create table [fact].[ProductionTranGG](
	[ProductionTranGGID]		bigint identity(1,1) primary key,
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

create unique index idx_productiontrangg_unique_productiontranggid 
on [fact].[ProductionTranGG] ([ProductionTranGGID])

create nonclustered index ncidx_productiontrangg_trandate
on [fact].[ProductionTranGG] ([TranDate])

create nonclustered index ncidx_productiontrangg_periodstart
on [fact].[ProductionTranGG] ([PeriodStart])

create nonclustered index ncidx_productiontrangg_companyid
on [fact].[ProductionTranGG] ([CompanyID])

create nonclustered index ncidx_productiontrangg_businessunitid
on [fact].[ProductionTranGG] ([BusinessUnitID])

create nonclustered index ncidx_productiontrangg_measureid
on [fact].[ProductionTranGG] ([MeasureID])

create nonclustered index ncidx_productiontrangg_scenarioid
on [fact].[ProductionTranGG] ([ScenarioID])

create nonclustered index ncidx_productiontrangg_intervaltype
on [fact].[ProductionTranGG] ([IntervalType])

create nonclustered index ncidx_productiontrangg_displaynameid
on [fact].[ProductionTranGG] ([DisplayNameIDL1])

create nonclustered index ncidx_productiontrangg_displaynameidl3
on [fact].[ProductionTranGG] ([DisplayNameIDL3])

create nonclustered index ncidx_productiontrangg_kpiid
on [fact].[ProductionTranGG] ([KPIID])

create nonclustered index ncidx_productiontrangg_kpil1id
on [fact].[ProductionTranGG] ([KPIL1ID])

create nonclustered index ncidx_productiontrangg_kpil2id
on [fact].[ProductionTranGG] ([KPIL2ID])

create nonclustered index ncidx_productiontrangg_kpil3id
on [fact].[ProductionTranGG] ([KPIL3ID])

create nonclustered index ncidx_productiontrangg_kpil4id
on [fact].[ProductionTranGG] ([KPIL4ID])

create nonclustered index ncidx_productiontrangg_kpil5id
on [fact].[ProductionTranGG] ([KPIL5ID])

create nonclustered index ncidx_ProductionTranGG_locationid
on [fact].[ProductionTranGG] ([LocationID])

create nonclustered index ncidx_ProductionTranGG_loc_l1id
on [fact].[ProductionTranGG] ([LOC_L1ID])

create nonclustered index ncidx_ProductionTranGG_loc_l2id
on [fact].[ProductionTranGG] ([LOC_L2ID])

create nonclustered index ncidx_ProductionTranGG_loc_l3id
on [fact].[ProductionTranGG] ([LOC_L3ID])

create nonclustered index ncidx_ProductionTranGG_loc_l4id
on [fact].[ProductionTranGG] ([LOC_L4ID])

create nonclustered index ncidx_ProductionTranGG_loc_l5id
on [fact].[ProductionTranGG] ([LOC_L5ID])

--insert into [fact].[ProductionTranGG] (
--[TranDate]					
--						,[PeriodStart]				
--						,[CompanyID]					
--						,[BusinessUnitID]			
--						,[MeasureID]					
--						,[IntervalType]				
--						,[ScenarioID]				
--						,[DisplayNameIDL1]			
--						,[DisplayNameIDL3]			
--						,[KPIID]						
--						,[KPIL1ID]					
--						,[KPIL2ID]					
--						,[KPIL3ID]					
--						,[KPIL4ID]					
--						,[KPIL5ID]					
--						,[LocationID]				
--						,[LOC_L1ID]					
--						,[LOC_L2ID]					
--						,[LOC_L3ID]					
--						,[LOC_L4ID]					
--						,[LOC_L5ID]					
--						,[Amount]						
--						,[Quantity]					
--						,[LimitLowLow]				
--						,[LimitLow]					
--						,[LimitHigh]					
--						,[LimitHighHigh]			
--						,[SourceLoadDateTime]		
--						,[LastUpdate]				
--						,[LoadDate]	)
--select 				 [TranDate]					
--						,[PeriodStart]				
--						,[CompanyID]					
--						,[BusinessUnitID]			
--						,[MeasureID]					
--						,[IntervalType]				
--						,[ScenarioID]				
--						,[DisplayNameIDL1]			
--						,[DisplayNameIDL3]			
--						,[KPIID]						
--						,[KPIL1ID]					
--						,[KPIL2ID]					
--						,[KPIL3ID]					
--						,[KPIL4ID]					
--						,[KPIL5ID]					
--						,[LocationID]				
--						,[LOC_L1ID]					
--						,[LOC_L2ID]					
--						,[LOC_L3ID]					
--						,[LOC_L4ID]					
--						,[LOC_L5ID]					
--						,[Amount]						
--						,[Quantity]					
--						,[LimitLowLow]				
--						,[LimitLow]					
--						,[LimitHigh]					
--						,[LimitHighHigh]			
--						,[SourceLoadDateTime]		
--						,[LastUpdate]				
--						,[LoadDate]							
--from					#ProdGG
--order by PeriodStart


----insert into [fact].[ProductionTranGG] (
----		CompanyID, 
----		BusinessUnitID, 
----		[MeasureID],			
----		[PeriodStart],		
----		[IntervalType],		
----		[ScenarioID],		
----		[DisplayNameIDL1],	
----		[DisplayNameIDL3],	
----		[KPIID],				
----		[KPIL1ID],			
----		[KPIL2ID],			
----		[KPIL3ID],			
----		[KPIL4ID],			
----		[KPIL5ID],			
----		[LastUpdate],		
----		[LocationID],		
----		[LOC_L1ID],			
----		[LOC_L2ID],			
----		[LOC_L3ID],			
----		[LOC_L4ID],			
----		[LOC_L5ID],			
----		[Amount],			
----		[Quantity],			
----		[LimitLowLow],		
----		[LimitLow],			
----		[LimitHigh],			
----		[LimitHighHigh],		
----		[SourceLoadDateTime],
----		[LoadDate])
----SELECT	CompanyID, 
----		BusinessUnitID, 
----		[MeasureID],			
----		[PeriodStart],		
----		[IntervalType],		
----		[ScenarioID],		
----		[DisplayNameIDL1],	
----		[DisplayNameIDL3],	
----		[KPIID],				
----		[KPIL1ID],			
----		[KPIL2ID],			
----		[KPIL3ID],			
----		[KPIL4ID],			
----		[KPIL5ID],			
----		[LastUpdate],		
----		[LocationID],		
----		[LOC_L1ID],			
----		[LOC_L2ID],			
----		[LOC_L3ID],			
----		[LOC_L4ID],			
----		[LOC_L5ID],			
----		[Amount],			
----		[Quantity],			
----		[LimitLowLow],		
----		[LimitLow],			
----		[LimitHigh],			
----		[LimitHighHigh],		
----		[SourceLoadDateTime],
----		[LoadDate]	
----from #ProdGG		


