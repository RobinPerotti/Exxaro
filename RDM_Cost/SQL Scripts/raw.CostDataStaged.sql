--drop table [raw].[CostDataStaged]
--select * from [raw].[CostDataStaged]


create table [raw].[CostDataStaged]
		([CostDataStaged_ID]		int identity(1,1)	not null,
		 [Ledger]					nvarchar(2)			null,					   -- Field [LEDNR]
		 [ObjectNumber]				nvarchar(22)		null,					   -- Field [OBJNR]
		 [OBJNO_Prefix]				nvarchar(2)			null,					   -- Field [OBJNR] - left 2
		 [OBJNO_Prefix1]			nvarchar(4)			null,					   -- Field [OBJNR] - characters from 3 to 7
		 [OBJNO_Prefix2]			nvarchar(2)			null,					   -- Field [OBJNR] - characters from 7 to 9
		 [OBJNO_Suffix]				nvarchar(14)		null,					   -- Field [OBJNR] - The rest of thr number
		 [CompanyCode]				nvarchar(4)			null,					   -- Field [BUKRS]
		 [YearTxt]					nvarchar(4)			null,					   -- Field [GJAHR]
		 [YearInt]					int					null,					   -- Field [GJAHR]
		 [ValueType]				nvarchar(2)			default '00',			   -- Field [WRTTP]
		 [Scenario]					nvarchar(8)			default 'Other',		   -- Field [WRTTP] - Changed to Description.
		 [Version]					nvarchar(3)			null,					   -- Field [VERSN]
		 [CostElement]				nvarchar(10)		null,					   -- Field [KSTAR]
		 [BusTran]					nvarchar(4)			null,					   -- Field [VRGNG]
		 [ValueTypeReporting]		nvarchar(3)			null,					   -- From COSP_VTYPE	- VTYPE_BIW
		 [MeasureTypeReporting]		nvarchar(6)			null,					   -- From COSP_VTYPE	- MEASTYPE_BIW
		 [ValueTypeDetailReporting]	nvarchar(2)			null,					   -- From COSP_VTYPE	- VTDETAIL_BIW
		 [StatisticsID]				nvarchar(1)			null,					   -- From COSP_VTYPE	- VTSTAT_BIW
		 [ValuationView]			nvarchar(1)			null,					   -- From TKA09		- VALUTYP
		 [DebitCredit]				nvarchar(1)			null,					   -- Field [BEKNZ]
		 [Currency]					nvarchar(5)			null,					   -- Field [TWAER]
		 [PeriodBlock]				nvarchar(3)			null,					   -- Field [PERBL]
		 [UnitOfMeasure]			nvarchar(3)			null,					   -- Field [MEINH]
		 [DebitType]				nvarchar(1)			null,					   -- Field [BELTP]
		 [TimeStamp]				decimal(28,0)		null,					   -- Field [TIMESTMP]
		 [FunctionalArea]			nvarchar(16)		null,					   -- Field [FKBER] 
		 [Segment]					nvarchar(10)		null,					   -- Field [SEGMENT]
		 [Fund]						nvarchar(10)		null,					   -- Field [GEBER]
		 [GrantNumber]				nvarchar(10)		null,					   -- Field [GRANT_NBR]
		 [BudgetPeriod]				nvarchar(10)		null,					   -- Field [BUDGET_PD]
		 [Jan]						decimal(28,2)		default 0,				   -- Field [WTG001]
		 [Feb]						decimal(28,2)		default 0,				   -- Field [WTG002]
		 [Mar]						decimal(28,2)		default 0,				   -- Field [WTG003]
		 [Apr]						decimal(28,2)		default 0,				   -- Field [WTG004]
		 [May]						decimal(28,2)		default 0,				   -- Field [WTG005]
		 [Jun]						decimal(28,2)		default 0,				   -- Field [WTG006]
		 [Jul]						decimal(28,2)		default 0,				   -- Field [WTG007]
		 [Aug]						decimal(28,2)		default 0,				   -- Field [WTG008]
		 [Sep]						decimal(28,2)		default 0,				   -- Field [WTG009]
		 [Oct]						decimal(28,2)		default 0,				   -- Field [WTG010]
		 [Nov]						decimal(28,2)		default 0,				   -- Field [WTG011]
		 [Dec]						decimal(28,2)		default 0,				   -- Field [WTG012]
		 [Total]					decimal(28,2)		default 0,				   -- Sum of WTG FIelds from 01 - 12
		 [SourceTable]				nvarchar(50)		null,					   -- Text on insert to determine Source Table.
		 [LoadDate]					datetime			default getdate(),		   -- Date/Time of Data Load.
primary key clustered 
(
	[CostDataStaged_ID] asc
)with (pad_index = off, statistics_norecompute = off, ignore_dup_key = off, allow_row_locks = on, allow_page_locks = on, optimize_for_sequential_key = off) on [PRIMARY]
) on [PRIMARY]
go

create unique index idx_CostDataStaged_unique_CostDataStaged_id 
on [raw].[CostDataStaged] (CostDataStaged_ID)

create index idx_CostDataStaged_company_code
on [raw].[CostDataStaged] ([CompanyCode])

create index idx_CostDataStaged_cost_element
on [raw].[CostDataStaged] ([CostElement])

create index idx_CostDataStaged_transaction_Version
on [raw].[CostDataStaged] ([Version])

create index idx_CostDataStaged_transaction_type
on [raw].[CostDataStaged] ([ValueType])

create index idx_CostDataStaged_financial_year
on [raw].[CostDataStaged] ([YearTxt])

create index idx_CostDataStaged_object_number
on [raw].[CostDataStaged] ([ObjectNumber])

create index idx_CostDataStaged_ledger_number
on [raw].[CostDataStaged] ([Ledger])		 