
go

set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[SETHEADERT]
create table [staging].[SETHEADERT](
	[SETHEADERTID]		bigint identity(1,1) primary key,
	[MANDT]				nvarchar(3)		null,		  -- Client
	[SETCLASS]			nvarchar(4)		null,		  -- Set Class
	[SUBCLASS]			nvarchar(12)	null,		  -- Sub Class
	[SETNAME]			nvarchar(24)	null,		  -- Set Name
	[LANGU]				nvarchar(1)		null,		  -- Language
	[DESCRIPT]			nvarchar(40)	null,		  -- Description
	[LOADDATE]			datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_setheadert_setheadertid
on [staging].[SETHEADERT] ([SETHEADERTID])

create nonclustered index ncidx_setheadert_set_class
on [staging].[SETHEADERT] ([SETCLASS]) 

create nonclustered index ncidx_setheadert_sub_class
on [staging].[SETHEADERT] ([SUBCLASS]) 

create nonclustered index ncidx_setheadert_set_name
on [staging].[SETHEADERT] ([SETNAME])

