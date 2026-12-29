set ansi_nulls on
go

set quoted_identifier on
go
--drop table [raw].[SETLEAF]
create table [raw].[SETLEAF](
			[SETLEAF_ID]	int identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[SETCLASS]		nvarchar(4)		null,
			[SUBCLASS]		nvarchar(12)	null,
			[SETNAME]		nvarchar(24)	null,
			[LINEID]		nvarchar(10)	null,
			[VALSIGN]		nvarchar(1)		null,
			[VALOPTION]		nvarchar(2)		null,
			[VALFROM]		nvarchar(24)	null,
			[VALTO]			nvarchar(24)	null,
			[SEQNR]			int				null,
			[LOAD_DATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_setleaf_unique_setleaf_id 
on [raw].[SETLEAF] (SETLEAF_ID)

create index idx_setleaf_cost_centre_groups
on [raw].[SETLEAF] ([SETCLASS])

create index idx_setleaf_organizational_unit
on [raw].[SETLEAF] ([SUBCLASS])

create index idx_setleaf_description
on [raw].[SETLEAF] ([SETNAME])



--insert into [raw].[SETLEAF]
--			(MANDT, SETCLASS, SUBCLASS, SETNAME, LINEID, VALSIGN, VALOPTION, VALFROM, VALTO, SEQNR, LOAD_DATE)
--select		MANDT, SETCLASS, SUBCLASS, SETNAME, LINEID, VALSIGN, VALOPTION, VALFROM, VALTO, SEQNR, getdate()
--from		staging.SETLEAF
