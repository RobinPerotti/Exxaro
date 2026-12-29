set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[COVP]
create table [staging].[COVP](
			[COVPID]			bigint identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,					-- Client
			[KOKRS]			nvarchar(4)		null,				   -- Controlling Area
			[BELNR]			nvarchar(10)	null,					-- Document Number
			[BUZEI]			nvarchar(3)		null,
			[PERIO]			nvarchar(3)		null,					-- Period
			[WTGBTR]			decimal(28, 2)	default 0,
			[WOGBTR]			decimal(28, 2)	default 0,
			[WKGBTR]			decimal(28, 2)	default 0,
			[WKFBTR]			decimal(28, 2)	default 0,
			[PAGBTR]			decimal(28, 2)	default 0,
			[PAFBTR]			decimal(28, 2)	default 0,
			[MEGBTR]			decimal(28, 3)	default 0,
			[MEFBTR]			decimal(28, 3)	default 0,
			[MBGBTR]			decimal(28, 3)	default 0,
			[MBFBTR]			decimal(28, 3)	default 0,
			[LEDNR]			nvarchar(2)		null,					 -- Ledger Number
			[OBJNR]			nvarchar(22)	null,					 -- Object Number
			[GJAHR]			nvarchar(4)		null,					 -- Financial Year
			[WRTTP]			nvarchar(2)		null,					 -- Scenario
			[VERSN]			nvarchar(3)		null,					 -- Version
			[KSTAR]			nvarchar(10)	null,					 -- Cost Element
			[HRKFT]			nvarchar(14)	null,
			[VRGNG]			nvarchar(4)		null,					 -- Bus Tran
			[PAROB]			nvarchar(22)	null,
			[PAROB1]			nvarchar(22)	null,
			[USPOB]			nvarchar(22)	null,
			[VBUND]			nvarchar(6)		null,
			[PARGB]			nvarchar(4)		null,
			[BEKNZ]			nvarchar(1)		null,					 -- Debit/Credit
			[TWAER]			nvarchar(5)		null,					 -- Currency
			[OWAER]			nvarchar(5)		null,					 -- Object Currency
			[MEINH]			nvarchar(3)		null,					 -- Unit of Measure
			[MEINB]			nvarchar(3)		null,					 -- Posted Unit of Measure
			[MVFLG]			nvarchar(1)		null,
			[SGTXT]			nvarchar(50)	null,					 -- Narration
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
			[PKSTAR]			nvarchar(10)	null,					  -- Partner Cost Element
			[PBUKRS]			nvarchar(4)		null,					  -- Partner Company Code
			[PFKBER]			nvarchar(16)	null,					  -- Partner Funactional Area
			[PSCOPE]			nvarchar(2)		null,
			[LOGSYSP]		nvarchar(10)	null,
			[DABRZ]			nvarchar(10)	null,
			[BWSTRAT]		nvarchar(1)		null,
			[OBJNR_HK]		nvarchar(22)	null,
			[TIMESTMP]		numeric(28,0)	null,					  -- Timestamp
			[QMNUM]			nvarchar(12)	null,
			[GEBER]			nvarchar(10)	null,					  -- Fund
			[PGEBER]			nvarchar(10)	null,
			[GRANT_NBR]		nvarchar(20)	null,					  -- Grant Number
			[PGRANT_NBR]	nvarchar(20)	null,
			[REFBZ_FI]		nvarchar(3)		null,
			[SEGMENT]		nvarchar(10)	null,					  -- Segment
			[PSEGMENT]		nvarchar(10)	null,
			[BUDGET_PD]		nvarchar(10)	null,					  -- Budget Period
			[PBUDGET_PD]	nvarchar(10)	null,
			[PRODPER]		nvarchar(6)		null,
			[PERAB]			nvarchar(3)		null,					  -- From Period
			[PERBI]			nvarchar(3)		null,					  -- To Period
			[BLDAT]			nvarchar(20)	null,					  -- Document Date
			[BUDAT]			nvarchar(20)	null,					  -- Processing Date
			[CPUDT]			nvarchar(20)	null,					  -- System Date
			[USNAM]			nvarchar(12)	null,
			[BLTXT]			nvarchar(50)	null,					  -- Header Text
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
			[K_TIMESTMP]	numeric(28,0)	null,
			[LoadDateTime]	datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_covp_unique_covp_id 
on [staging].[COVP] (COVPID)

create nonclustered index ncidx_covp_company_code
on [staging].[COVP] ([BUKRS])

create nonclustered index ncidx_covp_controlling_area
on [staging].[COVP] ([KOKRS])

create nonclustered index ncidx_covp_object_number
on [staging].[COVP] ([OBJNR])

create nonclustered index ncidx_covp_financial_year
on [staging].[COVP] ([GJAHR])

create nonclustered index ncidx_covp_transaction_type
on [staging].[COVP] ([WRTTP])

create nonclustered index ncidx_covp_version
on [staging].[COVP] ([VERSN])

create nonclustered index ncidx_covp_cost_element
on [staging].[COVP] ([KSTAR])

create nonclustered index ncidx_covp_bus_tran
on [staging].[COVP] ([VRGNG])

create nonclustered index ncidx_covp_
on [staging].[COVP] ([BELTP])

create nonclustered index ncidx_covp_business_area
on [staging].[COVP] ([GSBER])

create nonclustered index ncidx_covp_functional_area
on [staging].[COVP] ([FKBER])

create nonclustered index ncidx_covp_document_date
on [staging].[COVP] ([BLDAT])

create nonclustered index ncidx_covp_processed_date
on [staging].[COVP] ([BUDAT])


--select				[MANDT]			
--						,[KOKRS]			
--						,[BELNR]			
--						,[BUZEI]			
--						,[PERIO]			
--						,[WTGBTR]			
--						,[WOGBTR]			
--						,[WKGBTR]			
--						,[WKFBTR]			
--						,[PAGBTR]			
--						,[PAFBTR]			
--						,[MEGBTR]			
--						,[MEFBTR]			
--						,[MBGBTR]			
--						,[MBFBTR]			
--						,[LEDNR]			
--						,[OBJNR]			
--						,[GJAHR]			
--						,[WRTTP]			
--						,[VERSN]			
--						,[KSTAR]			
--						,[HRKFT]			
--						,[VRGNG]			
--						,[PAROB]			
--						,[PAROB1]			
--						,[USPOB]			
--						,[VBUND]			
--						,[PARGB]			
--						,[BEKNZ]			
--						,[TWAER]			
--						,[OWAER]			
--						,[MEINH]			
--						,[MEINB]			
--						,[MVFLG]			
--						,[SGTXT]			
--						,[REFBZ]			
--						,[ZLENR]			
--						,[BW_REFBZ]		
--						,[GKONT]			
--						,[GKOAR]			
--						,[WERKS]			
--						,[MATNR]			
--						,[RBEST]			
--						,[EBELN]			
--						,[EBELP]			
--						,[ZEKKN]			
--						,[ERLKZ]			
--						,[PERNR]			
--						,[BTRKL]			
--						,[OBJNR_N1]		
--						,[OBJNR_N2]		
--						,[OBJNR_N3]		
--						,[PAOBJNR]		
--						,[BELTP]			
--						,[BUKRS]			
--						,[GSBER]			
--						,[FKBER]			
--						,[SCOPE]			
--						,[LOGSYSO]		
--						,[PKSTAR]			
--						,[PBUKRS]			
--						,[PFKBER]			
--						,[PSCOPE]			
--						,[LOGSYSP]		
--						,[DABRZ]			
--						,[BWSTRAT]		
--						,[OBJNR_HK]		
--						,cast([TIMESTMP] as numeric(28,0)) [TIMESTMP]		
--						,[QMNUM]			
--						,[GEBER]			
--						,[PGEBER]			
--						,[GRANT_NBR]		
--						,[PGRANT_NBR]	
--						,[REFBZ_FI]		
--						,[SEGMENT]		
--						,[PSEGMENT]		
--						,[BUDGET_PD]		
--						,[PBUDGET_PD]	
--						,[PRODPER]		
--						,[PERAB]			
--						,[PERBI]			
--						,[BLDAT]			
--						,[BUDAT]			
--						,[CPUDT]			
--						,[USNAM]			
--						,[BLTXT]			
--						,[STFLG]			
--						,[STOKZ]			
--						,[REFBT]			
--						,[REFBN]			
--						,[REFBK]			
--						,[REFGJ]			
--						,[BLART]			
--						,[ORGVG]			
--						,[SUMBZ]			
--						,[DELBZ]			
--						,[WSDAT]			
--						,[KURST]			
--						,[VARNR]			
--						,[KWAER]			
--						,[CTYP1]			
--						,[CTYP2]			
--						,[CTYP3]			
--						,[CTYP4]			
--						,[AWTYP]			
--						,[AWORG]			
--						,[LOGSYSTEM]		
--						,[CPUTM]			
--						,[ALEBZ]			
--						,[ALEBN]			
--						,[AWSYS]			
--						,[AWREF_REV]		
--						,[AWORG_REV]		
--						,[VALDT]			
--						,[K_GJAHR]		
--						,[K_VERSN]		
--						,[K_VRGNG]		
--						,cast([K_TIMESTMP] as numeric(28,0)) [K_TIMESTMP]	
--						,[LOADDATE]	[LoadDateTime]
--into					#VP
--from					staging.COVP (nolock)


--insert into		[staging].[COVP] 
--					  ([MANDT]			
--						,[KOKRS]			
--						,[BELNR]			
--						,[BUZEI]			
--						,[PERIO]			
--						,[WTGBTR]			
--						,[WOGBTR]			
--						,[WKGBTR]			
--						,[WKFBTR]			
--						,[PAGBTR]			
--						,[PAFBTR]			
--						,[MEGBTR]			
--						,[MEFBTR]			
--						,[MBGBTR]			
--						,[MBFBTR]			
--						,[LEDNR]			
--						,[OBJNR]			
--						,[GJAHR]			
--						,[WRTTP]			
--						,[VERSN]			
--						,[KSTAR]			
--						,[HRKFT]			
--						,[VRGNG]			
--						,[PAROB]			
--						,[PAROB1]			
--						,[USPOB]			
--						,[VBUND]			
--						,[PARGB]			
--						,[BEKNZ]			
--						,[TWAER]			
--						,[OWAER]			
--						,[MEINH]			
--						,[MEINB]			
--						,[MVFLG]			
--						,[SGTXT]			
--						,[REFBZ]			
--						,[ZLENR]			
--						,[BW_REFBZ]		
--						,[GKONT]			
--						,[GKOAR]			
--						,[WERKS]			
--						,[MATNR]			
--						,[RBEST]			
--						,[EBELN]			
--						,[EBELP]			
--						,[ZEKKN]			
--						,[ERLKZ]			
--						,[PERNR]			
--						,[BTRKL]			
--						,[OBJNR_N1]		
--						,[OBJNR_N2]		
--						,[OBJNR_N3]		
--						,[PAOBJNR]		
--						,[BELTP]			
--						,[BUKRS]			
--						,[GSBER]			
--						,[FKBER]			
--						,[SCOPE]			
--						,[LOGSYSO]		
--						,[PKSTAR]			
--						,[PBUKRS]			
--						,[PFKBER]			
--						,[PSCOPE]			
--						,[LOGSYSP]		
--						,[DABRZ]			
--						,[BWSTRAT]		
--						,[OBJNR_HK]		
--						,[TIMESTMP]		
--						,[QMNUM]			
--						,[GEBER]			
--						,[PGEBER]			
--						,[GRANT_NBR]		
--						,[PGRANT_NBR]	
--						,[REFBZ_FI]		
--						,[SEGMENT]		
--						,[PSEGMENT]		
--						,[BUDGET_PD]		
--						,[PBUDGET_PD]	
--						,[PRODPER]		
--						,[PERAB]			
--						,[PERBI]			
--						,[BLDAT]			
--						,[BUDAT]			
--						,[CPUDT]			
--						,[USNAM]			
--						,[BLTXT]			
--						,[STFLG]			
--						,[STOKZ]			
--						,[REFBT]			
--						,[REFBN]			
--						,[REFBK]			
--						,[REFGJ]			
--						,[BLART]			
--						,[ORGVG]			
--						,[SUMBZ]			
--						,[DELBZ]			
--						,[WSDAT]			
--						,[KURST]			
--						,[VARNR]			
--						,[KWAER]			
--						,[CTYP1]			
--						,[CTYP2]			
--						,[CTYP3]			
--						,[CTYP4]			
--						,[AWTYP]			
--						,[AWORG]			
--						,[LOGSYSTEM]		
--						,[CPUTM]			
--						,[ALEBZ]			
--						,[ALEBN]			
--						,[AWSYS]			
--						,[AWREF_REV]		
--						,[AWORG_REV]		
--						,[VALDT]			
--						,[K_GJAHR]		
--						,[K_VERSN]		
--						,[K_VRGNG]		
--						,[K_TIMESTMP]	
--						,[LoadDateTime])
--select				[MANDT]			
--						,[KOKRS]			
--						,[BELNR]			
--						,[BUZEI]			
--						,[PERIO]			
--						,[WTGBTR]			
--						,[WOGBTR]			
--						,[WKGBTR]			
--						,[WKFBTR]			
--						,[PAGBTR]			
--						,[PAFBTR]			
--						,[MEGBTR]			
--						,[MEFBTR]			
--						,[MBGBTR]			
--						,[MBFBTR]			
--						,[LEDNR]			
--						,[OBJNR]			
--						,[GJAHR]			
--						,[WRTTP]			
--						,[VERSN]			
--						,[KSTAR]			
--						,[HRKFT]			
--						,[VRGNG]			
--						,[PAROB]			
--						,[PAROB1]			
--						,[USPOB]			
--						,[VBUND]			
--						,[PARGB]			
--						,[BEKNZ]			
--						,[TWAER]			
--						,[OWAER]			
--						,[MEINH]			
--						,[MEINB]			
--						,[MVFLG]			
--						,[SGTXT]			
--						,[REFBZ]			
--						,[ZLENR]			
--						,[BW_REFBZ]		
--						,[GKONT]			
--						,[GKOAR]			
--						,[WERKS]			
--						,[MATNR]			
--						,[RBEST]			
--						,[EBELN]			
--						,[EBELP]			
--						,[ZEKKN]			
--						,[ERLKZ]			
--						,[PERNR]			
--						,[BTRKL]			
--						,[OBJNR_N1]		
--						,[OBJNR_N2]		
--						,[OBJNR_N3]		
--						,[PAOBJNR]		
--						,[BELTP]			
--						,[BUKRS]			
--						,[GSBER]			
--						,[FKBER]			
--						,[SCOPE]			
--						,[LOGSYSO]		
--						,[PKSTAR]			
--						,[PBUKRS]			
--						,[PFKBER]			
--						,[PSCOPE]			
--						,[LOGSYSP]		
--						,[DABRZ]			
--						,[BWSTRAT]		
--						,[OBJNR_HK]		
--						,[TIMESTMP]		
--						,[QMNUM]			
--						,[GEBER]			
--						,[PGEBER]			
--						,[GRANT_NBR]		
--						,[PGRANT_NBR]	
--						,[REFBZ_FI]		
--						,[SEGMENT]		
--						,[PSEGMENT]		
--						,[BUDGET_PD]		
--						,[PBUDGET_PD]	
--						,[PRODPER]		
--						,[PERAB]			
--						,[PERBI]			
--						,[BLDAT]			
--						,[BUDAT]			
--						,[CPUDT]			
--						,[USNAM]			
--						,[BLTXT]			
--						,[STFLG]			
--						,[STOKZ]			
--						,[REFBT]			
--						,[REFBN]			
--						,[REFBK]			
--						,[REFGJ]			
--						,[BLART]			
--						,[ORGVG]			
--						,[SUMBZ]			
--						,[DELBZ]			
--						,[WSDAT]			
--						,[KURST]			
--						,[VARNR]			
--						,[KWAER]			
--						,[CTYP1]			
--						,[CTYP2]			
--						,[CTYP3]			
--						,[CTYP4]			
--						,[AWTYP]			
--						,[AWORG]			
--						,[LOGSYSTEM]		
--						,[CPUTM]			
--						,[ALEBZ]			
--						,[ALEBN]			
--						,[AWSYS]			
--						,[AWREF_REV]		
--						,[AWORG_REV]		
--						,[VALDT]			
--						,[K_GJAHR]		
--						,[K_VERSN]		
--						,[K_VRGNG]		
--						,[K_TIMESTMP]	
--						,[LoadDateTime]
--from					#VP