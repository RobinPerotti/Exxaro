set ansi_nulls on
go

set quoted_identifier on
go

create table [raw].[COVP](
			[COVP_ID]		int identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[KOKRS]			nvarchar(4)		null,				   -- Controlling Area
			[BELNR]			nvarchar(10)	null,
			[BUZEI]			nvarchar(3)		null,
			[PERIO]			nvarchar(3)		null,
			[WTGBTR]		decimal(28, 2)	null,
			[WOGBTR]		decimal(28, 2)	null,
			[WKGBTR]		decimal(28, 2)	null,
			[WKFBTR]		decimal(28, 2)	null,
			[PAGBTR]		decimal(28, 2)	null,
			[PAFBTR]		decimal(28, 2)	null,
			[MEGBTR]		decimal(28, 3)	null,
			[MEFBTR]		decimal(28, 3)	null,
			[MBGBTR]		decimal(28, 3)	null,
			[MBFBTR]		decimal(28, 3)	null,
			[LEDNR]			nvarchar(2)		null,					 -- Ledger Number
			[OBJNR]			nvarchar(22)	null,					 -- Object Number
			[GJAHR]			nvarchar(4)		null,					 -- Financial Year
			[WRTTP]			nvarchar(2)		null,					 -- Transaction Type
			[VERSN]			nvarchar(3)		null,					 -- Version
			[KSTAR]			nvarchar(10)	null,					 -- Cost Element
			[HRKFT]			nvarchar(14)	null,
			[VRGNG]			nvarchar(4)		null,					 -- Bus Tran
			[PAROB]			nvarchar(22)	null,
			[PAROB1]		nvarchar(22)	null,
			[USPOB]			nvarchar(22)	null,
			[VBUND]			nvarchar(6)		null,
			[PARGB]			nvarchar(4)		null,
			[BEKNZ]			nvarchar(1)		null,					 -- Debit/Credit
			[TWAER]			nvarchar(5)		null,					 -- Currency
			[OWAER]			nvarchar(5)		null,					 -- Object Currency
			[MEINH]			nvarchar(3)		null,					 -- Unit of Measure
			[MEINB]			nvarchar(3)		null,					 -- Posted Unit of Measure
			[MVFLG]			nvarchar(1)		null,
			[SGTXT]			nvarchar(50)	null,
			[REFBZ]			nvarchar(3)		null,
			[ZLENR]			nvarchar(3)		null,
			[BW_REFBZ]		nvarchar(3)		null,
			[GKONT]			nvarchar(10)	null,					 -- Offsetting Account
			[GKOAR]			nvarchar(1)		null,					 -- Offsetting Account Type
			[WERKS]			nvarchar(4)		null,
			[MATNR]			nvarchar(18)	null,					 -- Material Number
			[RBEST]			nvarchar(3)		null,
			[EBELN]			nvarchar(10)	null,
			[EBELP]			nvarchar(5)		null,
			[ZEKKN]			nvarchar(2)		null,
			[ERLKZ]			nvarchar(1)		null,
			[PERNR]			nvarchar(8)		null,					  -- Period Number
			[BTRKL]			nvarchar(2)		null,
			[OBJNR_N1]		nvarchar(22)	null,
			[OBJNR_N2]		nvarchar(22)	null,
			[OBJNR_N3]		nvarchar(22)	null,
			[PAOBJNR]		nvarchar(10)	null,
			[BELTP]			nvarchar(1)		null,					  -- Debit Type
			[BUKRS]			nvarchar(4)		null,					  -- Comapny Code
			[GSBER]			nvarchar(4)		null,					  -- Business Area
			[FKBER]			nvarchar(16)	null,					  -- Functional Area
			[SCOPE]			nvarchar(2)		null,
			[LOGSYSO]		nvarchar(10)	null,
			[PKSTAR]		nvarchar(10)	null,					  -- Partner Cost Element
			[PBUKRS]		nvarchar(4)		null,					  -- Partner Company Code
			[PFKBER]		nvarchar(16)	null,					  -- Partner Funactional Area
			[PSCOPE]		nvarchar(2)		null,
			[LOGSYSP]		nvarchar(10)	null,
			[DABRZ]			nvarchar(10)	null,
			[BWSTRAT]		nvarchar(1)		null,
			[OBJNR_HK]		nvarchar(22)	null,
			[TIMESTMP]		decimal(28, 0)	null,
			[QMNUM]			nvarchar(12)	null,
			[GEBER]			nvarchar(10)	null,					  -- Fund
			[PGEBER]		nvarchar(10)	null,
			[GRANT_NBR]		nvarchar(20)	null,					  -- Grant Number
			[PGRANT_NBR]	nvarchar(20)	null,
			[REFBZ_FI]		nvarchar(3)		null,
			[SEGMENT]		nvarchar(10)	null,					  -- Segment
			[PSEGMENT]		nvarchar(10)	null,
			[BUDGET_PD]		nvarchar(10)	null,					  -- Budget Period
			[PBUDGET_PD]	nvarchar(10)	null,
			[PRODPER]		nvarchar(6)		null,
			[PERAB]			nvarchar(3)		null,
			[PERBI]			nvarchar(3)		null,
			[BLDAT]			nvarchar(10)	null,
			[BUDAT]			nvarchar(10)	null,
			[CPUDT]			nvarchar(10)	null,
			[USNAM]			nvarchar(12)	null,
			[BLTXT]			nvarchar(50)	null,
			[STFLG]			nvarchar(1)		null,
			[STOKZ]			nvarchar(1)		null,
			[REFBT]			nvarchar(1)		null,
			[REFBN]			nvarchar(10)	null,
			[REFBK]			nvarchar(4)		null,
			[REFGJ]			nvarchar(4)		null,
			[BLART]			nvarchar(2)		null,
			[ORGVG]			nvarchar(4)		null,					   -- Original CO Business Transaction
			[SUMBZ]			nvarchar(3)		null,
			[DELBZ]			nvarchar(3)		null,
			[WSDAT]			nvarchar(10)	null,
			[KURST]			nvarchar(4)		null,
			[VARNR]			nvarchar(5)		null,
			[KWAER]			nvarchar(5)		null,
			[CTYP1]			nvarchar(2)		null,
			[CTYP2]			nvarchar(2)		null,
			[CTYP3]			nvarchar(2)		null,
			[CTYP4]			nvarchar(2)		null,
			[AWTYP]			nvarchar(5)		null,
			[AWORG]			nvarchar(10)	null,
			[LOGSYSTEM]		nvarchar(10)	null,
			[CPUTM]			nvarchar(8)		null,
			[ALEBZ]			nvarchar(3)		null,
			[ALEBN]			nvarchar(10)	null,
			[AWSYS]			nvarchar(10)	null,
			[AWREF_REV]		nvarchar(10)	null,
			[AWORG_REV]		nvarchar(10)	null,
			[VALDT]			nvarchar(10)	null,
			[K_GJAHR]		nvarchar(4)		null,
			[K_VERSN]		nvarchar(3)		null,
			[K_VRGNG]		nvarchar(4)		null,
			[K_TIMESTMP]	decimal(28, 0)	null,
			[LOAD_DATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_covp_unique_covp_id 
on [raw].[COVP] (COVP_ID)

create index idx_covp_company_code
on [raw].[COVP]		([BUKRS])

create index idx_covp_controlling_area
on [raw].[COVP]		([KOKRS])

create index idx_covp_object_numberf
on [raw].[COVP]		([OBJNR])

create index idx_covp_financial_year
on [raw].[COVP]		([GJAHR])

create index idx_covp_transaction_type
on [raw].[COVP]		([WRTTP])

create index idx_covp_version
on [raw].[COVP]		([VERSN])

create index idx_covp_cost_element
on [raw].[COVP]		([KSTAR])

create index idx_covp_bus_tran
on [raw].[COVP]		([VRGNG])

create index idx_covp_
on [raw].[COVP]		([BELTP])

create index idx_covp_business_area
on [raw].[COVP]		([GSBER])

create index idx_covp_functional_area
on [raw].[COVP]		([FKBER])
