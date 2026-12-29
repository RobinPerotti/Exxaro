set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[CSKT]
create table [staging].[CSKT](
			[CSKTID]		bigint identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[SPRAS]			nvarchar(1)		null,
			[KOKRS]			nvarchar(4)		null,
			[KOSTL]			nvarchar(10)	null,
			[DATBI]			nvarchar(10)	null,
			[KTEXT]			nvarchar(20)	null,
			[LTEXT]			nvarchar(40)	null,
			[MCTXT]			nvarchar(20)	null,
			[LOADDATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_cskt_unique_csktid 
on [staging].[CSKT] (CSKTID)

create nonclustered index ncidx_cskt_Office_bu
on [staging].[CSKT] ([KOKRS])

create nonclustered index ncidx_cskt_cost_centre
on [staging].[CSKT] ([KOSTL])

create nonclustered index ncidx_cskt_description
on [staging].[CSKT] ([KTEXT])

create nonclustered index ncidx_cskt_local_description
on [staging].[CSKT] ([LTEXT])

create nonclustered index ncidx_cskt_master_description
on [staging].[CSKT] ([MCTXT])

--insert into	[raw].[CSKT]
--			(MANDT, SPRAS, KOKRS, KOSTL, DATBI, KTEXT, LTEXT, MCTXT, LOAD_DATE)
--select		MANDT, SPRAS, KOKRS, KOSTL, DATBI, KTEXT, LTEXT, MCTXT, getdate()
--from		staging.CSKT
