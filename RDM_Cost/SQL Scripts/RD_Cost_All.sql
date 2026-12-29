set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[Costs_All](
			[CostsAllID]					bigint identity(1,1) primary key,
			[Ledger]						nvarchar(2)		null,												
			[ControllingArea]				nvarchar(4)		null,					
			[CompanyCode]					nvarchar(4)		null,					
			[CostCenter]					nvarchar(10)	null,													
			[CostCenterDescription]			nvarchar(40)	null,					
			[Level1]						nvarchar(256)	null,		
			[Level1_Description]			nvarchar(40)	null,		
			[Level2]						nvarchar(256)	null,		
			[Level2_Description]			nvarchar(40)	null,		
			[Level3]						nvarchar(256)	null,		
			[Level3_Description]			nvarchar(40)	null,		
			[Level4]						nvarchar(256)	null,		
			[Level4_Description]			nvarchar(40)	null,		
			[Level5]						nvarchar(256)	null,		
			[Level5_Description]			nvarchar(40)	null,		
			[Level6]						nvarchar(256)	null,		
			[Level6_Description]			nvarchar(40)	null,		
			[Level7]						nvarchar(256)	null,		
			[Level7_Description]			nvarchar(40)	null,		
			[Level8]						nvarchar(256)	null,		
			[Level8_Description]			nvarchar(40)	null,		
			[Level9]						nvarchar(256)	null,		
			[Level9_Description]			nvarchar(40)	null,		
			[Level10]						nvarchar(256)	null,		
			[Level10_Description]			nvarchar(40)	null,		
			[Level11]						nvarchar(256)	null,		
			[Level11_Description]			nvarchar(40)	null,				
			[CostElement]					nvarchar(10)	null,					
			[CostElementDesciption]			nvarchar(20)	null,					
			[CE_Level1]						nvarchar(30)	null,		
			[CE_Level1_Description]			nvarchar(40)	null,		
			[CE_Level2]						nvarchar(30)	null,		
			[CE_Level2_Description]			nvarchar(40)	null,		
			[CE_Level3]						nvarchar(30)	null,		
			[CE_Level3_Description]			nvarchar(40)	null,		
			[CE_Level4]						nvarchar(30)	null,		
			[CE_Level4_Description]			nvarchar(40)	null,		
			[CE_Level5]						nvarchar(30)	null,		
			[CE_Level5_Description]			nvarchar(40)	null,		
			[CE_Level6]						nvarchar(30)	null,		
			[CE_Level6_Description]			nvarchar(40)	null,		
			[CE_Level7]						nvarchar(30)	null,		
			[CE_Level7_Description]			nvarchar(40)	null,		
			[CE_Level8]						nvarchar(30)	null,		
			[CE_Level8_Description]			nvarchar(40)	null,		
			[CE_Level9]						nvarchar(30)	null,		
			[CE_Level9_Description]			nvarchar(40)	null,		
			[CE_Level10]					nvarchar(30)	null,		
			[CE_Level10_Description]		nvarchar(40)	null,																	
			[CE_Level11]					nvarchar(30)	null,		
			[CE_Level11_Description]		nvarchar(40)	null,			
			[Year]							nvarchar(4)		null,								
			[ValueType]						nvarchar(2)		null,		
			[Scenario]						nvarchar(8)		null,
			[Version]						nvarchar(3)		null,
			[ObjectNumber]					nvarchar(25)	null,
			[FunctionalArea]				nvarchar(16)	null,
			[Segment]						nvarchar(10)	null,
			[Fund]							nvarchar(10)	null,
			[Grant]							nvarchar(20)	null,
			[BudgetPeriod]					nvarchar(10)	null,
			[BusTran]						nvarchar(4)		null,
			[ValueTypeReporting]			nvarchar(3)		null,									
			[MeasureTypeReporting]			nvarchar(6)		null,						
			[ValueTypeDetailReporting]		nvarchar(2)		null,						
			[StatisticsID]					nvarchar(1)		null,						
			[ValuationView]					nvarchar(1)		null,						
			[DebitCredit]					nvarchar(1)		null,	
			[DebitType]						nvarchar(1)		null,
			[Currency]						nvarchar(5)		null,										
			[PeriodBlock]					nvarchar(3)		null,		
			[UnitOfMeasure]					nvarchar(3)		null,		
			[MonthShort]					nvarchar(3)		null,		
			[Month]							nvarchar(2)		null,		
			[Value]							numeric(28, 2)	default 0,																
			[TimeStamp]						numeric(28, 0)	null,													
			[LoadDate]						datetime		default getdate()
) on [PRIMARY]															
go

create unique index idx_Costs_All_unique_costsallid 
on [staging].[Costs_All] (CostsAllID)

create index idx_Costs_All_CELevel1
on [staging].[Costs_All] ([CE_Level1])

create index idx_Costs_All_CELevel2
on [staging].[Costs_All] ([CE_Level2])

create index idx_Costs_All_CELevel3
on [staging].[Costs_All] ([CE_Level3])

create index idx_Costs_All_CELevel4
on [staging].[Costs_All] ([CE_Level4])

create index idx_Costs_All_CELevel5
on [staging].[Costs_All] ([CE_Level5])

create index idx_Costs_All_CELevel6
on [staging].[Costs_All] ([CE_Level6])

create index idx_Costs_All_CELevel7
on [staging].[Costs_All] ([CE_Level7])

create index idx_Costs_All_CELevel8
on [staging].[Costs_All] ([CE_Level8])

create index idx_Costs_All_CELevel9
on [staging].[Costs_All] ([CE_Level9])

create index idx_Costs_All_CELevel10
on [staging].[Costs_All] ([CE_Level10])

create index idx_Costs_All_CELevel11
on [staging].[Costs_All] ([CE_Level11])

create index idx_Costs_All_Level1
on [staging].[Costs_All] ([Level1])

create index idx_Costs_All_Level2
on [staging].[Costs_All] ([Level2])

create index idx_Costs_All_Level3
on [staging].[Costs_All] ([Level3])

create index idx_Costs_All_Level4
on [staging].[Costs_All] ([Level4])

create index idx_Costs_All_Level5
on [staging].[Costs_All] ([Level5])

create index idx_Costs_All_Level6
on [staging].[Costs_All] ([Level6])

create index idx_Costs_All_Level7
on [staging].[Costs_All] ([Level7])

create index idx_Costs_All_Level8
on [staging].[Costs_All] ([Level8])

create index idx_Costs_AllLevel9
on [staging].[Costs_All] ([Level9])

create index idx_Costs_AllLevel10
on [staging].[Costs_All] ([Level10])

create index idx_Costs_All_Level11
on [staging].[Costs_All] ([Level11])

create index idx_Costs_All_controlling_area	
on [staging].[Costs_All] ([ControllingArea])	
	
create index idx_Costs_All_company_code	
on [staging].[Costs_All] ([CompanyCode])	
		
create index idx_Costs_All_cost_center	
on [staging].[Costs_All] ([CostCenter])	
		
create index idx_Costs_All_cost_center_description
on [staging].[Costs_All] ([CostCenterDescription])

create index idx_Costs_All_cost_element		
on [staging].[Costs_All] ([CostElement])		
	
create index idx_Costs_All_cost_element_desciption
on [staging].[Costs_All] ([CostElementDesciption])

create index idx_Costs_All_year
on [staging].[Costs_All] ([Year])					
					
create index idx_Costs_All_value_type
on [staging].[Costs_All] ([ValueType])				
				
create index idx_Costs_All_scenario	
on [staging].[Costs_All] ([Scenario])					
			
create index idx_Costs_All_object_number	
on [staging].[Costs_All] ([ObjectNumber])				
		
create index idx_Costs_All_functional_area
on [staging].[Costs_All] ([FunctionalArea])			
		
create index idx_Costs_All_month_short	
on [staging].[Costs_All] ([MonthShort])				

create index idx_Costs_All_month	
on [staging].[Costs_All] ([Month])						




		
				