set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[TKA09]
create table [staging].[TKA09](
			[TKA09ID]		bigint identity(1,1) primary key,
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
			[LOADDATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_tka09_unique_tka09_id 
on [staging].[TKA09] (TKA09ID)

create nonclustered index ncidx_tka09_MANDT
on [staging].[TKA09] ([MANDT])

create nonclustered index ncidx_tka09_kokrs
on [staging].[TKA09] ([KOKRS])

create nonclustered index ncidx_tka09_versn		
on [staging].[TKA09] ([VERSN])		

create nonclustered index ncidx_tka09_actual	
on [staging].[TKA09] ([ACTUAL])	

create nonclustered index ncidx_tka09_planning	
on [staging].[TKA09] ([PLANNING])	

create nonclustered index ncidx_tka09_brgru	
on [staging].[TKA09] ([BRGRU])		

create nonclustered index ncidx_tka09_refvs	
on [staging].[TKA09] ([REFVS])		

create nonclustered index ncidx_tka09_exuvs
on [staging].[TKA09] ([EXUVS])		

create nonclustered index ncidx_tka09_valutyp	
on [staging].[TKA09] ([VALUTYP])

create nonclustered index ncidx_tka09_wipdf	
on [staging].[TKA09] ([WIPDF])		

create nonclustered index ncidx_tka09_abwdf		
on [staging].[TKA09] ([ABWDF])

		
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