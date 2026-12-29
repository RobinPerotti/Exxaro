set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[SETHEADER](
			[SETHEADERID]	bigint identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[SETCLASS]		nvarchar(4)		null,
			[SUBCLASS]		nvarchar(12)	null,
			[SETNAME]		nvarchar(24)	null,
			[SETTYPE]		nvarchar(1)		null,
			[XDYNAMIC]		nvarchar(1)		null,
			[AUTHGR]		nvarchar(4)		null,
			[XUNIQ]			nvarchar(1)		null,
			[RVALUE]		nvarchar(24)	null,
			[CREUSER]		nvarchar(12)	null,
			[CREDATE]		nvarchar(10)	null,
			[CRETIME]		nvarchar(8)		null,
			[UPDUSER]		nvarchar(12)	null,
			[UPDDATE]		nvarchar(10)	null,
			[UPDTIME]		nvarchar(8)		null,
			[SAPRL]			nvarchar(4)		null,
			[TABNAME]		nvarchar(30)	null,
			[FIELDNAME]		nvarchar(30)	null,
			[ROLLNAME]		nvarchar(30)	null,
			[SET_OLANGU]	nvarchar(1)		null,
			[NO_RWSHEADER]	nvarchar(1)		null,
			[NO_RWSLINE]	nvarchar(1)		null,
			[NO_SETLINET]	nvarchar(1)		null,
			[LOADDATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_setheader_unique_setheaderid 
on [staging].[SETHEADER] ([SETHEADERID])

create index idx_setheader_ledger
on [staging].[SETHEADER] ([MANDT])

create unique index idx_setheader_setclass
on [staging].[SETHEADER] ([SETCLASS])

create unique index idx_setheader_subclass
on [staging].[SETHEADER] ([SUBCLASS])

create unique index idx_setheader_setname	
on [staging].[SETHEADER] ([SETNAME])

create unique index idx_setheader_settype	
on [staging].[SETHEADER] ([SETTYPE])

create unique index idx_setheader_tabname	
on [staging].[SETHEADER] ([TABNAME])

create unique index idx_setheader_fieldname	
on [staging].[SETHEADER] ([FIELDNAME])

create unique index idx_setheader_rollname	
on [staging].[SETHEADER] ([ROLLNAME])	