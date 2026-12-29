set ansi_nulls on
go

set quoted_identifier on
go

create table [raw].[CSKU](
			[CSKU_ID]		int identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[SPRAS]			nvarchar(1)		null,
			[KTOPL]			nvarchar(4)		null,
			[KSTAR]			nvarchar(10)	null,
			[KTEXT]			nvarchar(20)	null,
			[LTEXT]			nvarchar(40)	null,
			[MCTXT]			nvarchar(20)	null,
			[LOAD_DATE]		datetime		default getdate()
) on [PRIMARY]
go


create index idx_csku_cost_element
on [raw].[CSKU] ([KSTAR])

create index idx_csku_description
on [raw].[CSKU] ([KTEXT])

create index idx_csku_local_description
on [raw].[CSKU] ([LTEXT])

create index idx_csku_master_description
on [raw].[CSKU] ([MCTXT])

--insert into [raw].[CSKU]
--			(MANDT, SPRAS, KTOPL, KSTAR, KTEXT, LTEXT, MCTXT, LOAD_DATE)
--select		MANDT, SPRAS, KTOPL, KSTAR, KTEXT, LTEXT, MCTXT, getdate()
--from		staging.CSKU