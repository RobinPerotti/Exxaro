set ansi_nulls on
go

set quoted_identifier on
go

create table [raw].[TKA09](
			[TKA09_ID]		int identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[KOKRS]			nvarchar(4)		null,
			[VERSN]			nvarchar(3)		null,
			[ACTUAL]		nvarchar(1)		null,
			[PLANNING]		nvarchar(1)		null,
			[BRGRU]			nvarchar(4)		null,
			[REFVS]			nvarchar(3)		null,
			[EXUVS]			nvarchar(2)		null,
			[VALUTYP]		nvarchar(1)		null,
			[WIPDF]			nvarchar(1)		null,
			[ABWDF]			nvarchar(1)		null,
			[LOAD_DATE]		datetime		null
) on [PRIMARY]
go

create unique index idx_tka09_unique_tka09_id 
on [raw].[TKA09] (TKA09_ID)

create index idx_tka09_MANDT
on [raw].[TKA09] ([MANDT])

create index idx_tka09_kokrs
on [raw].[TKA09] ([KOKRS])


create index idx_tka09_versn		
on [raw].[TKA09] ([VERSN])		

create index idx_tka09_actual	
on [raw].[TKA09] ([ACTUAL])	

create index idx_tka09_planning	
on [raw].[TKA09] ([PLANNING])	

create index idx_tka09_brgru	
on [raw].[TKA09] ([BRGRU])		

create index idx_tka09_refvs	
on [raw].[TKA09] ([REFVS])		

create index idx_tka09_exuvs
on [raw].[TKA09] ([EXUVS])		

create index idx_tka09_valutyp	
on [raw].[TKA09] ([VALUTYP])

create index idx_tka09_wipdf	
on [raw].[TKA09] ([WIPDF])		

create index idx_tka09_abwdf		
on [raw].[TKA09] ([ABWDF])

		
--insert into [raw].[TKA09]
--			( [MANDT]
--			 ,[KOKRS]
--			 ,[VERSN]
--			 ,[ACTUAL]
--			 ,[PLANNING]
--			 ,[BRGRU]
--			 ,[REFVS]
--			 ,[EXUVS]
--			 ,[VALUTYP]
--			 ,[WIPDF]
--			 ,[ABWDF]
--			 ,[LOAD_DATE]
--			)
--select		 [MANDT]
--			,[KOKRS]
--			,[VERSN]
--			,[ACTUAL]
--			,[PLANNING]
--			,[BRGRU]
--			,[REFVS]
--			,[EXUVS]
--			,[VALUTYP]
--			,[WIPDF]
--			,[ABWDF]
--			,getdate() [LOAD_DATE]
--from		[staging].[TKA09]