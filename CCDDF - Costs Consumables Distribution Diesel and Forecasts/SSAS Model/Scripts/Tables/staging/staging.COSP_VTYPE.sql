
go

set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[COSP_VTYPE]
create table [staging].[COSP_VTYPE](
	[COSPVTYPEID]	bigint identity(1,1) not null,
	[VRGNG_OLTP]	nvarchar(4) null,
	[WRTTP_OLTP]	nvarchar(2) null,
	[VTYPE_BIW]		nvarchar(3) null,
	[MEASTYPE_BIW] nvarchar(6) null,
	[VTDETAIL_BIW] nvarchar(2) null,
	[VTSTAT_BIW]	nvarchar(1) null,
	[LoadDateTime]	datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_cosp_vtype_unique_cospvtypeid
   on	[staging].[COSP_VTYPE] ([COSPVTYPEID])

create nonclustered index ncidx_cosp_vtype_vrgng_oltp
   on	[staging].[COSP_VTYPE] ([VRGNG_OLTP]) 

create nonclustered index ncidx_cosp_vtype_wrttp_oltp
   on	[staging].[COSP_VTYPE] ([WRTTP_OLTP]) 

create nonclustered index ncidx_cosp_vtype_vtype_biw
   on	[staging].[COSP_VTYPE] ([VTYPE_BIW]) 