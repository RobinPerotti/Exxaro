set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[SETLEAF](
	[SETLEAFID]			bigint identity(1,1) primary key,
	[MANDT]				nvarchar(3)		null,
	[SETCLASS]			nvarchar(4)		null,
	[SUBCLASS]			nvarchar(12)	null,
	[SETNAME]			nvarchar(24)	null,
	[LINEID]			nvarchar(10)	null,
	[VALSIGN]			nvarchar(1)		null,
	[VALOPTION]			nvarchar(2)		null,
	[VALFROM]			nvarchar(24)	null,
	[VALTO]				nvarchar(24)	null,
	[SEQNR]				int				null,
	[LOAD_DATE]			datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_setleaf_unique_setleafid 
on [staging].[SETLEAF] ([SETLEAFID])

create index idx_setleaf_ledger
on [staging].[SETLEAF] ([MANDT])