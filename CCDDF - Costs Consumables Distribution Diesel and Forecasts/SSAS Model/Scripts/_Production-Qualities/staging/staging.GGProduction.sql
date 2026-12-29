set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[GGProduction]
create table [staging].[GGProduction](
	[StgGGProductionID]		bigint identity(1,1) primary key,
	[MeasureID]					bigint			null,
	[PeriodStart]				datetime			null,
	[IntervalType]				nvarchar(50)	null,
	[Version]					nvarchar(100)	null,
	[Scenario]					nvarchar(100)	null,
	[DisplayName_L1]			nvarchar(500)	null,
	[DisplayName_L3]			nvarchar(500)	null,
	[KPI]							nvarchar(255)	null,
	[KPI_L1]						nvarchar(255)	null,
	[KPI_L2]						nvarchar(255)	null,
	[KPI_L3]						nvarchar(255)	null,
	[KPI_L4]						float				null,
	[KPI_L5]						nvarchar(255)	null,
	[Location]					nvarchar(255)	null,
	[LOC_L1]						nvarchar(255)	null,
	[LOC_L2]						nvarchar(255)	null,
	[LOC_L3]						nvarchar(255)	null,
	[LOC_L4]						nvarchar(255)	null,
	[LOC_L5]						nvarchar(255)	null,
	[Value]						float				default 0,
	[LimitLowLow]				float				default 0,
	[LimitLow]					float				default 0,
	[LimitHigh]					float				default 0,
	[LimitHighHigh]			float				default 0,
	[LastUpdate]				datetime			null,
	[LoadDateTime]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_ggproduction_unique_stgggproductionid 
on [staging].[GGProduction] ([StgGGProductionID])

create nonclustered index ncidx_ggproduction_measureid
on [staging].[GGProduction] ([MeasureID])

create nonclustered index ncidx_ggproduction_periodstart
on [staging].[GGProduction] ([PeriodStart])

create nonclustered index ncidx_ggproduction_displayname_l1
on [staging].[GGProduction] ([DisplayName_L1])

create nonclustered index ncidx_ggproduction_version
on [staging].[GGProduction] ([Version])

create nonclustered index ncidx_ggproduction_scenario
on [staging].[GGProduction] ([Scenario])

create nonclustered index ncidx_ggproduction_intervaltype
on [staging].[GGProduction] ([IntervalType])

create nonclustered index ncidx_ggproduction_displayname_l3
on [staging].[GGProduction] ([DisplayName_L3])

create nonclustered index ncidx_ggproduction_kpi
on [staging].[GGProduction] ([KPI])

create nonclustered index ncidx_ggproduction_kpi_l1
on [staging].[GGProduction] ([KPI_L1])

create nonclustered index ncidx_ggproduction_kpi_l2
on [staging].[GGProduction] ([KPI_L2])

create nonclustered index ncidx_ggproduction_kpi_l3
on [staging].[GGProduction] ([KPI_L3])

create nonclustered index ncidx_ggproduction_kpi_l4
on [staging].[GGProduction] ([KPI_L4])

create nonclustered index ncidx_ggproduction_kpi_l5
on [staging].[GGProduction] ([KPI_L5])

create nonclustered index ncidx_ggproduction_location
on [staging].[GGProduction] ([Location])

create nonclustered index ncidx_ggproduction_loc_l1
on [staging].[GGProduction] ([LOC_L1])

create nonclustered index ncidx_ggproduction_loc_l2
on [staging].[GGProduction] ([LOC_L2])

create nonclustered index ncidx_ggproduction_loc_l3
on [staging].[GGProduction] ([LOC_L3])

create nonclustered index ncidx_ggproduction_loc_l4
on [staging].[GGProduction] ([LOC_L4])

create nonclustered index ncidx_ggproduction_loc_l5
on [staging].[GGProduction] ([LOC_L5])


--select		 [MeasureID]			
--				,[PeriodStart]		
--				,[IntervalType]		
--				,[Version]			
--				,case when [Version] = '18MRF' then 'Forecast'
--						when [Version] = 'Actual' then 'Recon-Actual'
--						when [Version] = 'RECON-ACTUAL' then 'Recon-Actual'
--						when [Version] = 'BUDGET' then 'Budget'
--						when [Version] = 'PLAN' then 'Plan'
--						else [Version] end				[Scenario]			
--				,[DisplayName_L1]	
--				,[DisplayName_L3]	
--				,[KPI]					
--				,[KPI_L1]				
--				,[KPI_L2]				
--				,[KPI_L3]				
--				,[KPI_L4]				
--				,[KPI_L5]				
--				,[Location]			
--				,[LOC_L1]				
--				,[LOC_L2]				
--				,[LOC_L3]				
--				,[LOC_L4]				
--				,[LOC_L5]				
--				,isnull([Value],0)			[Value]				
--				,isnull([LimitLowLow],0)	[LimitLowLow]		
--				,isnull([LimitLow],0)		[LimitLow]			
--				,isnull([LimitHigh],0)		[LimitHigh]			
--				,isnull([LimitHighHigh],0) [LimitHighHigh]	
--				,[LastUpdate]		
--				,getdate() [LoadDateTime]	
--into			#GGProd				
--FROM			[staging].[GGProduction] (nolock)

--insert into [staging].[GGProduction] 
--				([MeasureID]				
--				,[PeriodStart]			
--				,[IntervalType]			
--				,[Version]				
--				,[Scenario]				
--				,[DisplayName_L1]		
--				,[DisplayName_L3]		
--				,[KPI]						
--				,[KPI_L1]					
--				,[KPI_L2]					
--				,[KPI_L3]					
--				,[KPI_L4]					
--				,[KPI_L5]					
--				,[Location]				
--				,[LOC_L1]					
--				,[LOC_L2]					
--				,[LOC_L3]					
--				,[LOC_L4]					
--				,[LOC_L5]					
--				,[Value]					
--				,[LimitLowLow]			
--				,[LimitLow]				
--				,[LimitHigh]				
--				,[LimitHighHigh]		
--				,[LastUpdate]			
--				,[LoadDateTime])
--select		[MeasureID]				
--				,[PeriodStart]			
--				,[IntervalType]			
--				,[Version]				
--				,[Scenario]				
--				,[DisplayName_L1]		
--				,[DisplayName_L3]		
--				,[KPI]						
--				,[KPI_L1]					
--				,[KPI_L2]					
--				,[KPI_L3]					
--				,[KPI_L4]					
--				,[KPI_L5]					
--				,[Location]				
--				,[LOC_L1]					
--				,[LOC_L2]					
--				,[LOC_L3]					
--				,[LOC_L4]					
--				,[LOC_L5]					
--				,[Value]					
--				,[LimitLowLow]			
--				,[LimitLow]				
--				,[LimitHigh]				
--				,[LimitHighHigh]		
--				,[LastUpdate]			
--				,[LoadDateTime]	
--from			#GGProd		

