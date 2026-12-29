set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[SETHEADER]
create table [staging].[SETHEADER](
			[SETHEADERID]		bigint identity(1,1) primary key,
			[MANDT]				nvarchar(3)		null,
			[SETCLASS]			nvarchar(4)		null,
			[SUBCLASS]			nvarchar(12)	null,
			[SETNAME]			nvarchar(24)	null,
			[SETTYPE]			nvarchar(1)		null,
			[XDYNAMIC]			nvarchar(1)		null,
			[AUTHGR]				nvarchar(4)		null,
			[XUNIQ]				nvarchar(1)		null,
			[RVALUE]				nvarchar(24)	null,
			[CREUSER]			nvarchar(12)	null,
			[CREDATE]			nvarchar(12)	null,
			[CRETIME]			nvarchar(8)		null,
			[UPDUSER]			nvarchar(12)	null,
			[UPDDATE]			nvarchar(10)	null,
			[UPDTIME]			nvarchar(8)		null,
			[SAPRL]				nvarchar(4)		null,
			[TABNAME]			nvarchar(30)	null,
			[FIELDNAME]			nvarchar(30)	null,
			[ROLLNAME]			nvarchar(30)	null,
			[SET_OLANGU]		nvarchar(1)		null,
			[NO_RWSHEADER]		nvarchar(1)		null,
			[NO_RWSLINE]		nvarchar(1)		null,
			[NO_SETLINET]		nvarchar(1)		null,
			[LOADDATE]			datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_setheader_unique_setheaderid 
on [staging].[SETHEADER] (SETHEADERID)

create nonclustered index ncidx_setheader_cost_centre_groups
on [staging].[SETHEADER] ([SETCLASS])

create nonclustered index ncidx_setheader_organizational_unit
on [staging].[SETHEADER] ([SUBCLASS])

create nonclustered index ncidx_setheader_description
on [staging].[SETHEADER] ([SETNAME])


--insert into [raw].[SETHEADER]
--			(MANDT, SETCLASS, SUBCLASS, SETNAME, LANGU, DESCRIPT, LOAD_DATE)
--select		MANDT, SETCLASS, SUBCLASS, SETNAME, LANGU, DESCRIPT, getdate()
--from		staging.SETHEADERT
/****** Object:  Table [dbo].[SETHEADER]    Script Date: 2026/08/24 04:24:55 ******/
