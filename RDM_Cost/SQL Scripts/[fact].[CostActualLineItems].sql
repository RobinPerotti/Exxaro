set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[CostActualLineItems](
			[CostActualLineItemsID]		bigint identity(1,1) primary key,
			[CostActualID]				bigint				not null,		--		Table ID from Header Row
			[ExxaroCode]				nvarchar(3)			not null,		--	*	[MANDT]	}			
			[ControllingArea]			nvarchar(4)			not null,		--	*	[KOKRS]	}	These three fields are the Primary Key
			[DocumentNumber]			nvarchar(10)		not null,		--	*	[BELNR]	}
			[ObjectNumber]				nvarchar(22)		null,			--		[OBJNR]
			[Ledger]					nvarchar(2)			null,			--		[LEDNR]
			[FunctionalArea]			nvarchar(16)		null,			--		[FKBER]
			[FinMonthShort]				nvarchar(3)			not null,		--		Month Short Name Derived from Period
			[FinMonthNo]				int					null,			--		Month Integer Derived from Period	
			[Scenario]					nvarchar(10)		not null,		--		Derived from [WRTTP] 
			[ValueTypeCode]				nvarchar(2)			null,			--		[WRTTP]
			[Version]					nvarchar(3)			null,			--		[VERSN]
			[BusinessTransaction]		nvarchar(4)			null,			--		[VRGNG]
			[ValueTypeReporting]		nvarchar(3)			null,			--		[VTYPE_BIW]	
			[MeasureTypeReporting]		nvarchar(6)			null,			--		[MEASTYPE_BIW]	
			[ValueTypeDetailReporting]	nvarchar(2)			null,			--		[VTDETAIL_BIW]	
			[StatisticsID]				nvarchar(1)			null,			--		[VTSTAT_BIW]	
			[ValuationView]				nvarchar(1)			null,			--		[VALUTYP]		
			[DebitCredit]				nvarchar(1)			null,			--		[BEKNZ]
			[DebitType]					nvarchar(1)			null,			--		[BELTP]
			[Segment]					nvarchar(10)		null,			--		[SEGMENT]	
			[Fund]						nvarchar(10)		null,			--		[GEBER]	
			[Grant]						nvarchar(20)		null,			--		[GRANT_NBR]
			[BudgetPeriod]				nvarchar(10)		null,			--		[BUDGET_PD]
			[PeriodBlock]				int					null,			--		Month ID
			[UnitOfMeasure]				nvarchar(3)			null,			--		[MEINH]
			[GLAccount]					nvarchar(10)		null,			--		[GKONT]
			[FinYear]					nvarchar(4)			null,			--		[GJAHR]
			[DocumentDate]				datetime			null,			--		[BLDAT]
			[DocumentYear]				nvarchar(4)			null,			--		Derived from [BLDAT]
			[DocumentMonthNo]			nvarchar(2)			null,			--		Derived from [BLDAT]
			[Currency]					nvarchar(5)			null,			--		[TWAER]
			[Amount]					decimal(28, 2)		default 0,		--		[WTGBTR]
			[Narration]					nvarchar(50)		null,			--		[SGTXT]
			[CompanyCode]				nvarchar(4)			null,			--		[BUKRS]
			[CostCenter]				nvarchar(10)		null,			--		[KOSTL]
			[CostElement]				nvarchar(10)		null,			--		[KSTAR]
			[COEPTimeStamp]				decimal(28, 0)		null,			--		[TIMESTMP]
			[IsDocumentDateValid]		bit					not null default 0,
			[LoadDate]					datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_costactuallineitems_unique_costactuallineitemsid 
on [fact].[CostActualLineItems] ([CostActualLineItemsID])

create unique index idx_costactuallineitems_costactualid 
on [fact].[CostActualLineItems] ([CostActualID])	

create unique index idx_costactuallineitems_exxarocode
on [fact].[CostActualLineItems] ([ExxaroCode])	

create unique index idx_costactuallineitems_controllingarea
on [fact].[CostActualLineItems] ([ControllingArea])	

create unique index idx_costactuallineitems_documentnumber
on [fact].[CostActualLineItems] ([DocumentNumber])	

create unique index idx_costactuallineitems_objectnumber
on [fact].[CostActualLineItems] ([ObjectNumber])

create unique index idx_costactuallineitems_finmonthshort
on [fact].[CostActualLineItems] ([FinMonthShort])

create unique index idx_costactuallineitems_finmonthno
on [fact].[CostActualLineItems] ([FinMonthNo])	

create unique index idx_costactuallineitems_glaccount
on [fact].[CostActualLineItems] ([GLAccount])		

create unique index idx_costactuallineitems_finyear
on [fact].[CostActualLineItems] ([FinYear])			

create unique index idx_costactuallineitems_documentdate
on [fact].[CostActualLineItems] ([DocumentDate])			

create unique index idx_costactuallineitems_companycode
on [fact].[CostActualLineItems] ([CompanyCode])		

create unique index idx_costactuallineitems_costcenter
on [fact].[CostActualLineItems] ([CostCenter])	

create unique index idx_costactuallineitems_costelement
on [fact].[CostActualLineItems] ([CostElement])				
