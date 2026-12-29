set ansi_nulls on
go

set quoted_identifier on
go

create table [raw].[SETNODE](
			[SETNODE_ID]	int identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[SETCLASS]		nvarchar(4)		null,
			[SUBCLASS]		nvarchar(12)	null,
			[SETNAME]		nvarchar(24)	null,
			[LINEID]		nvarchar(10)	null,
			[SUBSETCLS]		nvarchar(4)		null,
			[SUBSETSCLS]	nvarchar(12)	null,
			[SUBSETNAME]	nvarchar(24)	null,
			[SEQNR]			int				null,
			[LOAD_DATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_setnode_unique_setnode_id 
on [raw].[SETNODE] (SETNODE_ID)

create index idx_setnode_cost_centre_groups
on [raw].[SETNODE] ([SETCLASS])


create index idx_setnode_organizational_unit
on [raw].[SETNODE] ([SUBCLASS])

create index idx_setnode_description
on [raw].[SETNODE] ([SETNAME])


--insert into [raw].[SETNODE]
--			(MANDT, SETCLASS, SUBCLASS, SETNAME, LINEID, SUBSETCLS, SUBSETSCLS, SUBSETNAME, SEQNR, LOAD_DATE)
--select		MANDT, SETCLASS, SUBCLASS, SETNAME, LINEID, SUBSETCLS, SUBSETSCLS, SUBSETNAME, SEQNR, getdate()
--from		staging.SETNODE
