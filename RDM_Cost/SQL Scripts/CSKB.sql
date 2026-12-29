set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[CSKB]
create table [staging].[CSKB](
			[CSKBID]		bigint identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[KOKRS]			nvarchar(4)		null,			   -- Office Code or BU Code
			[KSTAR]			nvarchar(10)	null,			   -- Cost Element
			[DATBI]			nvarchar(10)	null,
			[DATAB]			nvarchar(10)	null,
			[KATYP]			nvarchar(2)		null,
			[ERSDA]			nvarchar(10)	null,
			[USNAM]			nvarchar(12)	null,
			[EIGEN]			nvarchar(8)		null,
			[PLAZU]			nvarchar(1)		null,
			[PLAOR]			nvarchar(1)		null,
			[PLAUS]			nvarchar(2)		null,
			[KOSTL]			nvarchar(10)	null,			   -- Cost Centre
			[AUFNR]			nvarchar(12)	null,
			[MGEFL]			nvarchar(1)		null,
			[MSEHI]			nvarchar(3)		null,
			[DEAKT]			nvarchar(1)		null,
			[LOEVM]			nvarchar(1)		null,
			[RECID]			nvarchar(2)		null,
			[LOAD_DATE]		datetime		default getdate()
) on [PRIMARY]
go


create unique index idx_cskb_unique_cskbid 
on [staging].[CSKB] (CSKBID)

create index idx_cskb_Office_bu
on [staging].[CSKB] ([KOKRS])

create index idx_cskb_cost_element
on [staging].[CSKB] ([KSTAR])

create index idx_cskb_cost_centre
on [staging].[CSKB] ([KOSTL])

