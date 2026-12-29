set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[COBK]
create table [staging].[COBK](
	[COBKID]		bigint identity(1,1) primary key,
	[MANDT]			nvarchar(3)         null,
	[KOKRS]			nvarchar(4)         null,
	[BELNR]			nvarchar(10)        null,
	[GJAHR]			nvarchar(4)         null,
	[VERSN]			nvarchar(3)         null,
	[VRGNG]			nvarchar(4)         null,
	[TIMESTMP]		nvarchar(100)       null,
	[PERAB]			nvarchar(3)         null,
	[PERBI]			nvarchar(3)         null,
	[BLDAT]			nvarchar(20)        null,
	[BUDAT]			nvarchar(20)        null,
	[CPUDT]			nvarchar(20)        null,
	[USNAM]			nvarchar(12)        null,
	[BLTXT]			nvarchar(50)        null,
	[STFLG]			nvarchar(1)         null,
	[STOKZ]			nvarchar(1)         null,
	[REFBT]			nvarchar(1)         null,
	[REFBN]			nvarchar(10)        null,
	[REFBK]			nvarchar(4)         null,
	[REFGJ]			nvarchar(4)         null,
	[BLART]			nvarchar(2)         null,
	[ORGVG]			nvarchar(4)         null,
	[SUMBZ]			nvarchar(20)        null,
	[DELBZ]			nvarchar(20)        null,
	[WSDAT]			nvarchar(20)        null,
	[KURST]			nvarchar(4)         null,
	[VARNR]			nvarchar(5)         null,
	[KWAER]			nvarchar(5)         null,
	[CTYP1]			nvarchar(2)         null,
	[CTYP2]			nvarchar(2)         null,
	[CTYP3]			nvarchar(2)         null,
	[CTYP4]			nvarchar(2)         null,
	[AWTYP]			nvarchar(5)         null,
	[AWORG]			nvarchar(10)        null,
	[LOGSYSTEM]		nvarchar(10)        null,
	[CPUTM]			nvarchar(20)        null,
	[ALEBZ]			nvarchar(20)        null,
	[ALEBN]			nvarchar(10)        null,
	[AWSYS]			nvarchar(10)        null,
	[AWREF_REV]		nvarchar(10)        null,
	[AWORG_REV]		nvarchar(10)        null,
	[VALDT]			nvarchar(20)        null,
	[LoadDate]		datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_cobk_unique_cobkid 
on [staging].[COBK] ([COBKID])

create index idx_cobk_document_number
on [staging].[COBK] ([BELNR])

