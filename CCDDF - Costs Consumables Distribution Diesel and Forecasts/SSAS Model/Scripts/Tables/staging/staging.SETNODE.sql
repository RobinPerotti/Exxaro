
go

set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[SETNODE]
create table [staging].[SETNODE](
	[SETNODEID]		bigint identity(1,1) primary key,
	[MANDT]			nvarchar(3)		null,
	[SETCLASS]		nvarchar(4)		null,
	[SUBCLASS]		nvarchar(12)	null,
	[SETNAME]		nvarchar(24)	null,
	[LINEID]			nvarchar(10)	null,
	[SUBSETCLS]		nvarchar(4)		null,
	[SUBSETSCLS]	nvarchar(12)	null,
	[SUBSETNAME]	nvarchar(24)	null,
	[SEQNR]			int				null,
	[LoadDateTima]	datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_setnode_setnodeid
on [staging].[SETNODE] ([SETNODEID])

create nonclustered index ncidx_setnode_set_class
on [staging].[SETNODE] ([SETCLASS]) 

create nonclustered index ncidx_setnode_sub_class
on [staging].[SETNODE] ([SUBCLASS]) 


