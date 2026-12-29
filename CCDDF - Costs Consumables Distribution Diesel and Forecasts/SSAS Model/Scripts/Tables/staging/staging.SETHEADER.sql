
go

set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[SETHEADER]
create table [staging].[SETHEADER](
	[SETHEADERID]	bigint identity(1,1) primary key,
	[MANDT]			nvarchar(3)    null,		  -- Client
	[SETCLASS]		nvarchar(4)    null,		  -- Set Class
	[SUBCLASS]		nvarchar(12)   null,		  -- Sub Class
	[SETNAME]		nvarchar(24)   null,		  -- Set Name
	[SETTYPE]		nvarchar(1)    null,		  -- Set Type
	[XDYNAMIC]		nvarchar(1)    null,
	[AUTHGR]			nvarchar(4)    null,
	[XUNIQ]			nvarchar(1)    null,
	[RVALUE]			nvarchar(24)   null,
	[CREUSER]		nvarchar(12)   null,
	[CREDATE]		nvarchar(12)   null,
	[CRETIME]		nvarchar(8)    null,
	[UPDUSER]		nvarchar(12)   null,
	[UPDDATE]		nvarchar(10)   null,
	[UPDTIME]		nvarchar(8)    null,
	[SAPRL]			nvarchar(4)    null,
	[TABNAME]		nvarchar(30)   null,		  -- Table Name
	[FIELDNAME]  	nvarchar(30)   null,		  -- Field Name
	[ROLLNAME]		nvarchar(30)   null,
	[SET_OLANGU]	nvarchar(1)    null,
	[NO_RWSHEADER] nvarchar(1)    null,
	[NO_RWSLINE]	nvarchar(1)    null,
	[NO_SETLINET]	nvarchar(1)    null,
	[LoadDateTime]	datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_setheader_setheaderid
on [staging].[SETHEADER] ([SETHEADERID])

create nonclustered index ncidx_setheader_set_class
on [staging].[SETHEADER] ([SETCLASS]) 

create nonclustered index ncidx_setheader_sub_class
on [staging].[SETHEADER] ([SUBCLASS]) 

create nonclustered index ncidx_setheader_set_name
on [staging].[SETHEADER] ([SETNAME])  

create nonclustered index ncidx_setheader_set_type
on [staging].[SETHEADER] ([SETTYPE])  

create nonclustered index ncidx_setheader_table_name
on [staging].[SETHEADER] ([TABNAME])	

create nonclustered index ncidx_setheader_field_name
on [staging].[SETHEADER] ([FIELDNAME]) 