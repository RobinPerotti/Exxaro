set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[COEP]
create table [staging].[COEP](
	[COEPID]			bigint identity(1,1) primary key,
	[MANDT]				nvarchar(3)		null,
	[KOKRS]				nvarchar(4)		null,
	[BELNR]				nvarchar(10)	null,
	[BUZEI]				nvarchar(3)		null,
	[PERIO]				nvarchar(3)		null,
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
	[LEDNR]				nvarchar(2)		null,
	[OBJNR]				nvarchar(22)	null,
	[GJAHR]				nvarchar(4)		null,
	[WRTTP]				nvarchar(2)		null,
	[VERSN]				nvarchar(3)		null,
	[KSTAR]				nvarchar(10)	null,
	[HRKFT]				nvarchar(14)	null,
	[VRGNG]				nvarchar(4)		null,
	[PAROB]				nvarchar(22)	null,
	[PAROB1]			nvarchar(22)	null,
	[USPOB]				nvarchar(22)	null,
	[VBUND]				nvarchar(6)		null,
	[PARGB]				nvarchar(4)		null,
	[BEKNZ]				nvarchar(1)		null,
	[TWAER]				nvarchar(5)		null,
	[OWAER]				nvarchar(5)		null,
	[MEINH]				nvarchar(3)		null,
	[MEINB]				nvarchar(3)		null,
	[MVFLG]				nvarchar(1)		null,
	[SGTXT]				nvarchar(50)	null,
	[REFBZ]				nvarchar(3)		null,
	[ZLENR]				nvarchar(3)		null,
	[BW_REFBZ]			nvarchar(3)		null,
	[GKONT]				nvarchar(10)	null,
	[GKOAR]				nvarchar(1)		null,
	[WERKS]				nvarchar(4)		null,
	[MATNR]				nvarchar(18)	null,
	[RBEST]				nvarchar(3)		null,
	[EBELN]				nvarchar(10)	null,
	[EBELP]				nvarchar(5)		null,
	[ZEKKN]				nvarchar(2)		null,
	[ERLKZ]				nvarchar(1)		null,
	[PERNR]				nvarchar(8)		null,
	[BTRKL]				nvarchar(2)		null,
	[OBJNR_N1]			nvarchar(22)	null,
	[OBJNR_N2]			nvarchar(22)	null,
	[OBJNR_N3]			nvarchar(22)	null,
	[PAOBJNR]			nvarchar(10)	null,
	[BELTP]				nvarchar(1)		null,
	[BUKRS]				nvarchar(4)		null,
	[GSBER]				nvarchar(4)		null,
	[FKBER]				nvarchar(16)	null,
	[SCOPE]				nvarchar(2)		null,
	[LOGSYSO]			nvarchar(10)	null,
	[PKSTAR]			nvarchar(10)	null,
	[PBUKRS]			nvarchar(4)		null,
	[PFKBER]			nvarchar(16)	null,
	[PSCOPE]			nvarchar(2)		null,
	[LOGSYSP]			nvarchar(10)	null,
	[DABRZ]				nvarchar(10)	null,
	[BWSTRAT]			nvarchar(1)		null,
	[OBJNR_HK]			nvarchar(22)	null,
	[TIMESTMP]			decimal(28,0)	null,
	[QMNUM]				nvarchar(12)	null,
	[GEBER]				nvarchar(10)	null,
	[PGEBER]			nvarchar(10)	null,
	[GRANT_NBR]			nvarchar(20)	null,
	[PGRANT_NBR]		nvarchar(20)	null,
	[REFBZ_FI]			nvarchar(3)		null,
	[SEGMENT]			nvarchar(10)	null,
	[PSEGMENT]			nvarchar(10)	null,
	[BUDGET_PD]			nvarchar(10)	null,
	[PBUDGET_PD]		nvarchar(10)	null,
	[PRODPER]			nvarchar(6)		null,
	[LOADDATE]			datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_coep_unique_coepid 
on [staging].[COEP] ([COEPID])

create nonclustered index ncidx_cobk_ledger
on [staging].[COEP] ([MANDT])

create nonclustered index ncidx_cobk_controllingarea
on [staging].[COEP] ([KOKRS])

create nonclustered index ncidx_cobk_document_number
on [staging].[COEP] ([BELNR])

create nonclustered index ncidx_cobk_amount
on [staging].[COEP] ([WTGBTR])

create nonclustered index ncidx_cobk_ledger_number
on [staging].[COEP] ([LEDNR])

create nonclustered index ncidx_cobk_object_number
on [staging].[COEP] ([OBJNR])

create nonclustered index ncidx_cobk_financial_year
on [staging].[COEP] ([GJAHR])

create nonclustered index ncidx_cobk_transaction_type
on [staging].[COEP] ([WRTTP])

create nonclustered index ncidx_cobk_version
on [staging].[COEP] ([VERSN])

create nonclustered index ncidx_cobk_cost_element
on [staging].[COEP] ([KSTAR])

create nonclustered index ncidx_cobk_business_transaction
on [staging].[COEP] ([VRGNG])
