set ansi_nulls on
go

set quoted_identifier on
go

create table [raw].[CSKT](
			[CSKT_ID]		int identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[SPRAS]			nvarchar(1)		null,
			[KOKRS]			nvarchar(4)		null,
			[KOSTL]			nvarchar(10)	null,
			[DATBI]			nvarchar(10)	null,
			[KTEXT]			nvarchar(20)	null,
			[LTEXT]			nvarchar(40)	null,
			[MCTXT]			nvarchar(20)	null,
			[LOAD_DATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_cskt_unique_cskt_id 
on [raw].[CSKT] (CSKT_ID)

create index idx_cskt_Office_bu
on [raw].[CSKT] ([KOKRS])

create index idx_cskt_cost_centre
on [raw].[CSKT] ([KOSTL])

create index idx_cskt_description
on [raw].[CSKT] ([KTEXT])

create index idx_cskt_local_description
on [raw].[CSKT] ([LTEXT])

create index idx_cskt_master_description
on [raw].[CSKT] ([MCTXT])

--insert into	[raw].[CSKT]
--			(MANDT, SPRAS, KOKRS, KOSTL, DATBI, KTEXT, LTEXT, MCTXT, LOAD_DATE)
--select		MANDT, SPRAS, KOKRS, KOSTL, DATBI, KTEXT, LTEXT, MCTXT, getdate()
--from		staging.CSKT
