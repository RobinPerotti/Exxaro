
go

set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[CSKT]
create table [staging].[CSKT](
	[CSKTID]			bigint identity(1,1) primary key,
	[MANDT]			nvarchar(3)		null,		 -- Client
	[SPRAS]			nvarchar(1)		null,		 -- Language
	[KOKRS]			nvarchar(4)		null,		 -- Controlling Area
	[KOSTL]			nvarchar(10)	null,		 -- Cost Centre
	[DATBI]			nvarchar(10)	null,
	[KTEXT]			nvarchar(20)	null,		 -- Cost Centre Name
	[LTEXT]			nvarchar(40)	null,
	[MCTXT]			nvarchar(20)	null,
	[LoadDateTime]	datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_cskt_unique_csktid 
on [staging].[CSKT] ([CSKTID])

create nonclustered index ncidx_cskt_client
on [staging].[CSKT] ([MANDT])

create nonclustered index ncidx_cskt_language
on [staging].[CSKT] ([SPRAS])

create nonclustered index ncidx_cskt_controllingarea
on [staging].[CSKT] ([KOKRS])

create nonclustered index ncidx_cskt_costcentre
on [staging].[CSKT] ([KOSTL])

create nonclustered index ncidx_cskt_costcentrename
on [staging].[CSKT] ([KTEXT])
