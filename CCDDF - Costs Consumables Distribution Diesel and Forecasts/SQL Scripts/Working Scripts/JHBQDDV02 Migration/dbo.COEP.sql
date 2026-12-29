set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dbo].[COEP]
create table [dbo].[COEP] (
			[COEPID]		bigint identity(1,1) primary key,
			[MANDT]			nvarchar(3)			null,							 --} Primary Key					   /* Client */
			[KOKRS]			nvarchar(4)			null,							 --} Primary Key					   /* Controlling Area */
			[BELNR]			nvarchar(10)		null,							 --} Primary Key					   /* Document Number */
			[BUZEI]			nvarchar(3)			null,							 -- Line Item Number
			[PERIO]			nvarchar(3)			null,							 -- Financial Period Number
			[WTGBTR]		decimal(28, 2)		default 0,						 -- Total Value in Transaction Currency 
			[WOGBTR]		decimal(28, 2)		default 0,
			[WKGBTR]		decimal(28, 2)		default 0,						 -- Total Value in Controlling Area Currency
			[WKFBTR]		decimal(28, 2)		default 0,
			[PAGBTR]		decimal(28, 2)		default 0,
			[PAFBTR]		decimal(28, 2)		default 0,
			[MEGBTR]		decimal(28, 3)		default 0,						 -- Total Quantity
			[MEFBTR]		decimal(28, 3)		default 0,
			[MBGBTR]		decimal(28, 3)		default 0,
			[MBFBTR]		decimal(28, 3)		default 0,
			[LEDNR]			nvarchar(2)			null,							-- Ledger Number
			[OBJNR]			nvarchar(22)		null,							-- Object Number 
			[GJAHR]			nvarchar(4)			null,							-- Financial Year
			[WRTTP]			nvarchar(2)			null,							-- Type of value - Actual (04) or Plan (01)
			[VERSN]			nvarchar(3)			null,
			[KSTAR]			nvarchar(10)		null,							-- Cost Element
			[HRKFT]			nvarchar(14)		null,
			[VRGNG]			nvarchar(4)			null,							-- Business Transaction
			[PAROB]			nvarchar(22)		null,
			[PAROB1]		nvarchar(22)		null,
			[USPOB]			nvarchar(22)		null,
			[VBUND]			nvarchar(6)			null,
			[PARGB]			nvarchar(4)			null,
			[BEKNZ]			nvarchar(1)			null,							-- Debit/Credit Indicator
			[TWAER]			nvarchar(5)			null,
			[OWAER]			nvarchar(5)			null,
			[MEINH]			nvarchar(3)			null,
			[MEINB]			nvarchar(3)			null,
			[MVFLG]			nvarchar(1)			null,
			[SGTXT]			nvarchar(50)		null,
			[REFBZ]			nvarchar(3)			null,
			[ZLENR]			nvarchar(3)			null,
			[BW_REFBZ]		nvarchar(3)			null,
			[GKONT]			nvarchar(10)		null,
			[GKOAR]			nvarchar(1)			null,
			[WERKS]			nvarchar(4)			null,
			[MATNR]			nvarchar(18)		null,
			[RBEST]			nvarchar(3)			null,
			[EBELN]			nvarchar(10)		null,
			[EBELP]			nvarchar(5)			null,
			[ZEKKN]			nvarchar(2)			null,
			[ERLKZ]			nvarchar(1)			null,
			[PERNR]			nvarchar(8)			null,
			[BTRKL]			nvarchar(2)			null,
			[OBJNR_N1]		nvarchar(22)		null,
			[OBJNR_N2]		nvarchar(22)		null,
			[OBJNR_N3]		nvarchar(22)		null,
			[PAOBJNR]		nvarchar(10)		null,
			[BELTP]			nvarchar(1)			null,
			[BUKRS]			nvarchar(4)			null,
			[GSBER]			nvarchar(4)			null,
			[FKBER]			nvarchar(16)		null,
			[SCOPE]			nvarchar(2)			null,
			[LOGSYSO]		nvarchar(10)		null,
			[PKSTAR]		nvarchar(10)		null,
			[PBUKRS]		nvarchar(4)			null,
			[PFKBER]		nvarchar(16)		null,
			[PSCOPE]		nvarchar(2)			null,
			[LOGSYSP]		nvarchar(10)		null,
			[DABRZ]			nvarchar(10)		null,
			[BWSTRAT]		nvarchar(1)			null,
			[OBJNR_HK]		nvarchar(22)		null,
			[TIMESTMP]		decimal(28, 0)		null,
			[QMNUM]			nvarchar(12)		null,
			[GEBER]			nvarchar(10)		null,
			[PGEBER]		nvarchar(10)		null,
			[GRANT_NBR]		nvarchar(20)		null,
			[PGRANT_NBR]	nvarchar(20)		null,
			[REFBZ_FI]		nvarchar(3)			null,
			[SEGMENT]		nvarchar(10)		null,
			[PSEGMENT]		nvarchar(10)		null,
			[BUDGET_PD]		nvarchar(10)		null,
			[PBUDGET_PD]	nvarchar(10)		null,
			[PRODPER]		nvarchar(6)			null,
			[LoadDate]		datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_coep_unique_coepid 
on [dbo].[COEP] ([COEPID])

create index idx_coep_document_number
on [dbo].[COEP] ([BELNR])

