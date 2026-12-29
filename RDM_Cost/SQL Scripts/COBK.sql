set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[COBK](
	[COBKID]		bigint identity(1,1) primary key,
	[MANDT]			nvarchar(3)		null,
	[KOKRS]			nvarchar(4)		null,
	[BELNR]			nvarchar(10)	null,
	[GJAHR]			nvarchar(4)		null,
	[VERSN]			nvarchar(3)		null,
	[VRGNG]			nvarchar(4)		null,
	[TIMESTMP]		decimal(38, 18) null,
	[PERAB]			nvarchar(3)		null,
	[PERBI]			nvarchar(3)		null,
	[BLDAT]			nvarchar(8)		null,
	[BUDAT]			nvarchar(8)		null,
	[CPUDT]			nvarchar(8)		null,
	[USNAM]			nvarchar(12)	null,
	[BLTXT]			nvarchar(50)	null,
	[STFLG]			nvarchar(1)		null,
	[STOKZ]			nvarchar(1)		null,
	[REFBT]			nvarchar(1)		null,
	[REFBN]			nvarchar(10)	null,
	[REFBK]			nvarchar(4)		null,
	[REFGJ]			nvarchar(4)		null,
	[BLART]			nvarchar(2)		null,
	[ORGVG]			nvarchar(4)		null,
	[SUMBZ]			nvarchar(3)		null,
	[DELBZ]			nvarchar(3)		null,
	[WSDAT]			nvarchar(8)		null,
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
	[CPUTM]			nvarchar(6)		null,
	[ALEBZ]			nvarchar(3)		null,
	[ALEBN]			nvarchar(10)	null,
	[AWSYS]			nvarchar(10)	null,
	[AWREF_REV]		nvarchar(10)	null,
	[AWORG_REV]		nvarchar(10)	null,
	[VALDT]			nvarchar(8)		null,
	[LOADDATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_cobk_unique_cobkid 
on [staging].[COBK] ([COBKID])

create index idx_cobk_ledger
on [staging].[COBK] ([MANDT])

create index idx_cobk_controlling_area
on [staging].[COBK] ([KOKRS])

create index idx_cobk_document_number
on [staging].[COBK] ([BELNR])

create index idx_cobk_financial_year
on [staging].[COBK] ([GJAHR])

create index idx_cobk_version
on [staging].[COBK] ([VERSN])

create index idx_cobk_business_transaction
on [staging].[COBK] ([VRGNG])

create index idx_cobk_document_date
on [staging].[COBK] ([BLDAT])

create index idx_cobk_posting_date
on [staging].[COBK] ([BUDAT])

create index idx_cobk_processing_date
on [staging].[COBK] ([CPUDT])

create index idx_cobk_company_code
on [staging].[COBK] ([REFBK])