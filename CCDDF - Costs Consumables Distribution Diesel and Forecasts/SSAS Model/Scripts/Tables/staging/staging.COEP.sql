
go

set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[COEP]
create table [staging].[COEP](
	[COEPID]			bigint identity(1,1) primary key,
	[MANDT]			nvarchar(3)       null,			 -- Client
	[KOKRS]			nvarchar(4)       null,			 -- Controlling Area
	[BELNR]			nvarchar(10)      null,			 -- Document Number
	[BUZEI]			nvarchar(3)       null,
	[PERIO]			nvarchar(3)       null,			 -- Period
	[WTGBTR]			decimal(28, 2)    default 0,	 -- Total Transaction Currency
	[WOGBTR]			decimal(28, 2)    default 0,	 -- Total Object Currency
	[WKGBTR]			decimal(28, 2)    default 0,	 
	[WKFBTR]			decimal(28, 2)    default 0,	 
	[PAGBTR]			decimal(28, 2)    default 0,	 
	[PAFBTR]			decimal(28, 2)    default 0,	 
	[MEGBTR]			decimal(28, 3)    default 0,	 -- Total Quantity
	[MEFBTR]			decimal(28, 3)    default 0,	 
	[MBGBTR]			decimal(28, 3)    default 0,	 
	[MBFBTR]			decimal(28, 3)    default 0,	 
	[LEDNR]			nvarchar(2)       null,			 -- Ledger
	[OBJNR]			nvarchar(22)      null,			 -- Object Number
	[GJAHR]			nvarchar(4)       null,			 -- Financial Year
	[WRTTP]			nvarchar(2)       null,			 -- Type - Scenario
	[VERSN]			nvarchar(3)       null,			 -- Version
	[KSTAR]			nvarchar(10)      null,			 -- Cost Element
	[HRKFT]			nvarchar(14)      null,
	[VRGNG]			nvarchar(4)       null,
	[PAROB]			nvarchar(22)      null,
	[PAROB1]			nvarchar(22)      null,
	[USPOB]			nvarchar(22)      null,
	[VBUND]			nvarchar(6)       null,
	[PARGB]			nvarchar(4)       null,
	[BEKNZ]			nvarchar(1)       null,			 -- Debit Credit Indicator
	[TWAER]			nvarchar(5)       null,			 -- Currency
	[OWAER]			nvarchar(5)       null,
	[MEINH]			nvarchar(3)       null,			 -- Unit_of_Measure
	[MEINB]			nvarchar(3)       null,
	[MVFLG]			nvarchar(1)       null,
	[SGTXT]			nvarchar(50)      null,			 -- Narration
	[REFBZ]			nvarchar(3)       null,
	[ZLENR]			nvarchar(3)       null,
	[BW_REFBZ]		nvarchar(3)       null,
	[GKONT]			nvarchar(10)      null,			 -- GL Account
	[GKOAR]			nvarchar(1)       null,
	[WERKS]			nvarchar(4)       null,
	[MATNR]			nvarchar(18)      null,			 -- Material Number
	[RBEST]			nvarchar(3)       null,
	[EBELN]			nvarchar(10)      null,
	[EBELP]			nvarchar(5)       null,
	[ZEKKN]			nvarchar(2)       null,
	[ERLKZ]			nvarchar(1)       null,
	[PERNR]			nvarchar(8)       null,
	[BTRKL]			nvarchar(2)       null,
	[OBJNR_N1]		nvarchar(22)      null,
	[OBJNR_N2]		nvarchar(22)      null,
	[OBJNR_N3]		nvarchar(22)      null,
	[PAOBJNR]		nvarchar(10)      null,
	[BELTP]			nvarchar(1)       null,
	[BUKRS]			nvarchar(4)       null,			 -- Company Code
	[GSBER]			nvarchar(4)       null,			 -- Business Area
	[FKBER]			nvarchar(16)      null,
	[SCOPE]			nvarchar(2)       null,
	[LOGSYSO]		nvarchar(10)      null,
	[PKSTAR]			nvarchar(10)      null,
	[PBUKRS]			nvarchar(4)       null,
	[PFKBER]			nvarchar(16)      null,
	[PSCOPE]			nvarchar(2)       null,
	[LOGSYSP]		nvarchar(10)      null,
	[DABRZ]			nvarchar(10)      null,
	[BWSTRAT]		nvarchar(1)       null,
	[OBJNR_HK]		nvarchar(22)      null,
	[TIMESTMP]		numeric(28, 0)		null,
	[QMNUM]			nvarchar(12)      null,
	[GEBER]			nvarchar(10)      null,			 -- Fund
	[PGEBER]			nvarchar(10)      null,
	[GRANT_NBR]		nvarchar(20)      null,			 -- Grant
	[PGRANT_NBR]	nvarchar(20)      null,
	[REFBZ_FI]		nvarchar(3)       null,
	[SEGMENT]		nvarchar(10)      null,			 -- Segment
	[PSEGMENT]		nvarchar(10)      null,
	[BUDGET_PD]		nvarchar(10)      null,			 -- Budget_period
	[PBUDGET_PD]	nvarchar(10)      null,
	[PRODPER]		nvarchar(6)       null,
	[LoadDateTime]	datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_coep_unique_copjid
   on	[staging].[COEP] ([COEPID])

create nonclustered index ncidx_coep_client
   on	[staging].[COEP] ([MANDT]) 

create nonclustered index ncidx_coep_controlling_area
   on	[staging].[COEP] ([KOKRS]) 

create nonclustered index ncidx_coep_document_number
   on	[staging].[COEP] ([BELNR]) 

create nonclustered index ncidx_coep_period
   on	[staging].[COEP] ([PERIO]) 

create nonclustered index ncidx_coep_ledger
   on	[staging].[COEP] ([LEDNR]) 

create nonclustered index ncidx_coep_object_number
   on	[staging].[COEP] ([OBJNR]) 

create nonclustered index ncidx_coep_financial_year
   on	[staging].[COEP] ([GJAHR]) 

create nonclustered index ncidx_coep_scenario
   on	[staging].[COEP] ([WRTTP]) 

create nonclustered index ncidx_coep_version
   on	[staging].[COEP] ([VERSN]) 

create nonclustered index ncidx_coep_cost_element
   on	[staging].[COEP] ([KSTAR]) 

create nonclustered index ncidx_coep_currency
   on	[staging].[COEP] ([TWAER]) 

create nonclustered index ncidx_coep_unit_of_measure
   on	[staging].[COEP] ([MEINH]) 

create nonclustered index ncidx_coep_narration
   on	[staging].[COEP] ([SGTXT]) 

create nonclustered index ncidx_coep_gl_account
   on	[staging].[COEP] ([GKONT]) 

create nonclustered index ncidx_coep_company_code
   on	[staging].[COEP] ([BUKRS]) 

create nonclustered index ncidx_coep_business_area
   on	[staging].[COEP] ([GSBER]) 