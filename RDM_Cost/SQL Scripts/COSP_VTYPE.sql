set ansi_nulls on
go

set quoted_identifier on
go

create table [raw].[COSP_VTYPE](
			[COSP_VTYPE_ID]		int identity(1,1) primary key,
			[VRGNG_OLTP]		nvarchar(4)		null,
			[WRTTP_OLTP]		nvarchar(2)		null,
			[VTYPE_BIW]			nvarchar(3)		null,
			[MEASTYPE_BIW]		nvarchar(6)		null,
			[VTDETAIL_BIW]		nvarchar(2)		null,
			[VTSTAT_BIW]		nvarchar(1)		null,
			[LOAD_DATE]			datetime		null
) on [PRIMARY]
go

create unique index idx_coss_unique_cosp_vtype_id_id 
on [raw].[COSP_VTYPE] ([COSP_VTYPE_ID])

create index idx_cosp_vtype_company_code
on [raw].[COSP_VTYPE] ([VRGNG_OLTP])

create index idx_cosp_vtype_transaction_type
on [raw].[COSP_VTYPE] ([WRTTP_OLTP])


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