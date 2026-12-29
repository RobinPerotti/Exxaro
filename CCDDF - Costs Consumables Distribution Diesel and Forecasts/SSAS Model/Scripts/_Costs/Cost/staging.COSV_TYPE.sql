set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[COSP_VTYPE]
create table [staging].[COSP_VTYPE](
			[COSPVTYPEID]		bigint identity(1,1) primary key,
			[VRGNG_OLTP]		nvarchar(4)		null,
			[WRTTP_OLTP]		nvarchar(2)		null,
			[VTYPE_BIW]			nvarchar(3)		null,
			[MEASTYPE_BIW]		nvarchar(6)		null,
			[VTDETAIL_BIW]		nvarchar(2)		null,
			[VTSTAT_BIW]		nvarchar(1)		null,
			[LOADDATE]			datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_coss_unique_cospvtypeid 
on [staging].[COSP_VTYPE] ([COSPVTYPEID])

create nonclustered index ncidx_cosp_vtype_company_code
on [staging].[COSP_VTYPE] ([VRGNG_OLTP])

create nonclustered index ncidx_cosp_vtype_transaction_type
on [staging].[COSP_VTYPE] ([WRTTP_OLTP])


--insert into [raw].[COSP_VTYPE]
--			([VRGNG_OLTP]	
--			 ,[WRTTP_OLTP]	
--			 ,[VTYPE_BIW]		
--			 ,[MEASTYPE_BIW]	
--			 ,[VTDETAIL_BIW]	
--			 ,[VTSTAT_BIW]	
--			 ,[LOAD_DATE])
--select		[VRGNG_OLTP]				 
--			,[WRTTP_OLTP]	
--			,[VTYPE_BIW]		
--			,[MEASTYPE_BIW]	
--			,[VTDETAIL_BIW]	
--			,[VTSTAT_BIW]	
--			,getdate()
--from staging.COSP_VTYPE			