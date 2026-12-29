set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[SETLEAF]
create table [staging].[SETLEAF](
			[SETLEAFID]		bigint identity(1,1) primary key,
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
			[LOADDATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_setleaf_unique_setleafid 
on [staging].[SETLEAF] (SETLEAFID)

create nonclustered index ncidx_setleaf_cost_centre_groups
on [staging].[SETLEAF] ([SETCLASS])

create nonclustered index ncidx_setleaf_organizational_unit
on [staging].[SETLEAF] ([SUBCLASS])

create nonclustered index ncidx_setleaf_description
on [staging].[SETLEAF] ([SETNAME])



--insert into [raw].[SETLEAF]
--			(MANDT, SETCLASS, SUBCLASS, SETNAME, LINEID, VALSIGN, VALOPTION, VALFROM, VALTO, SEQNR, LOAD_DATE)
--select		MANDT, SETCLASS, SUBCLASS, SETNAME, LINEID, VALSIGN, VALOPTION, VALFROM, VALTO, SEQNR, getdate()
--from		staging.SETLEAF
