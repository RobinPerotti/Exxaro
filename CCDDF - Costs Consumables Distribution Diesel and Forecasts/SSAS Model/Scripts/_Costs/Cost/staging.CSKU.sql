set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[CSKU]
create table [staging].[CSKU](
			[CSKUID]		bigint identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[SPRAS]			nvarchar(1)		null,
			[KTOPL]			nvarchar(4)		null,
			[KSTAR]			nvarchar(10)	null,
			[KTEXT]			nvarchar(20)	null,
			[LTEXT]			nvarchar(40)	null,
			[MCTXT]			nvarchar(20)	null,
			[LOADDATE]		datetime		default getdate()
) on [PRIMARY]
go


create unique index idx_csku_cskuid
on [staging].[CSKU] ([CSKUID])

create nonclustered index ncidx_csku_cost_element
on [staging].[CSKU] ([KSTAR])

create nonclustered index ncidx_csku_description
on [staging].[CSKU] ([KTEXT])

create nonclustered index ncidx_csku_local_description
on [staging].[CSKU] ([LTEXT])

create nonclustered index ncidx_csku_master_description
on [staging].[CSKU] ([MCTXT])

--insert into [raw].[CSKU]
--			(MANDT, SPRAS, KTOPL, KSTAR, KTEXT, LTEXT, MCTXT, LOAD_DATE)
--select		MANDT, SPRAS, KTOPL, KSTAR, KTEXT, LTEXT, MCTXT, getdate()
--from		staging.CSKU