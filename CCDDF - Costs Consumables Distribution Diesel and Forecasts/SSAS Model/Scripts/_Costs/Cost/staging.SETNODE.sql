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
			[LINEID]		nvarchar(10)	null,
			[SUBSETCLS]		nvarchar(4)		null,
			[SUBSETSCLS]	nvarchar(12)	null,
			[SUBSETNAME]	nvarchar(24)	null,
			[SEQNR]			int				null,
			[LOADDATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_setnode_unique_setnodeid 
on [staging].[SETNODE] (SETNODEID)

create nonclustered index ncidx_setnode_cost_centre_groups
on [staging].[SETNODE] ([SETCLASS])


create nonclustered index ncidx_setnode_organizational_unit
on [staging].[SETNODE] ([SUBCLASS])

create nonclustered index ncidx_setnode_description
on [staging].[SETNODE] ([SETNAME])


--insert into [raw].[SETNODE]
--			(MANDT, SETCLASS, SUBCLASS, SETNAME, LINEID, SUBSETCLS, SUBSETSCLS, SUBSETNAME, SEQNR, LOAD_DATE)
--select		MANDT, SETCLASS, SUBCLASS, SETNAME, LINEID, SUBSETCLS, SUBSETSCLS, SUBSETNAME, SEQNR, getdate()
--from		staging.SETNODE
