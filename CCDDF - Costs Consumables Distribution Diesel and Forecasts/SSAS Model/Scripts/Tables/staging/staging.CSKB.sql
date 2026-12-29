
go

set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[CSKB]
create table [staging].[CSKB](
	[CSKBID]			bigint identity(1,1) primary key,
	[MANDT]			nvarchar(3)		null,		-- Client
	[KOKRS]			nvarchar(4)		null,		-- ControllingArea
	[KSTAR]			nvarchar(10)	null,		-- CostElement
	[DATBI]			nvarchar(10)	null,
	[DATAB]			nvarchar(10)	null,
	[KATYP]			nvarchar(2)		null,
	[ERSDA]			nvarchar(10)	null,
	[USNAM]			nvarchar(12)	null,
	[EIGEN]			nvarchar(8)		null,
	[PLAZU]			nvarchar(1)		null,
	[PLAOR]			nvarchar(1)		null,
	[PLAUS]			nvarchar(2)		null,
	[KOSTL]			nvarchar(10)	null,		-- CostCentre
	[AUFNR]			nvarchar(12)	null,
	[MGEFL]			nvarchar(1)		null,
	[MSEHI]			nvarchar(3)		null,		-- UnitOfMeasurement
	[DEAKT]			nvarchar(1)		null,
	[LOEVM]			nvarchar(1)		null,
	[RECID]			nvarchar(2)		null,
	[LoadDateTime]	datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_cskb_unique_cskbid 
on [staging].[CSKB] ([CSKBID])

create nonclustered index ncidx_cskb_client
on [staging].[CSKB] ([MANDT])
							
create nonclustered index ncidx_cskb_controllingarea
on [staging].[CSKB] ([KOKRS])

create nonclustered index ncidx_cskb_costelement
on [staging].[CSKB] ([KSTAR])

create nonclustered index ncidx_cskb_unitofmeasurement
on [staging].[CSKB] ([MSEHI])
