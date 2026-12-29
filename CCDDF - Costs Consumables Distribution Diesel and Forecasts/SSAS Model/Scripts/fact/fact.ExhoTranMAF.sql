set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[ExhoTranMAF]
create table [fact].[ExhoTranMAF](
	[ExhoTranMAFID]	bigint identity(1,1) primary key,
	[TranDate]			datetime				null,
	[ReportDate]		datetime				null,
	[PeriodStart]		datetime				null,
	[PeriodEnd]			datetime				null,
	[CompanyID]			bigint				not null,
	[BusinessUnitID]	bigint				not null,
	[REFID]				nvarchar(255)		null,
	[MetricID]			bigint				not null,
	[KPIID]				bigint				null,
	[UnitOfMeasureID]	bigint				null,
	[ProductID]			bigint				null,
	[Frequency]			nvarchar(100)		null,
	[ReconDaily]		decimal(18, 4)		default 0,
	[Plan]				decimal(18, 4)		default 0,
	[Budget]				decimal(18, 4)		default 0,
	[Forecast]			decimal(18, 4)		default 0,
	[loadDate]			datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_exhotranmaf_unique_exhotranmafid
on [fact].[ExhoTranMAF] ([ExhoTranMAFID])

create nonclustered index incx_exhotranmaf_trandate
on [fact].[ExhoTranMAF] ([TranDate])

create nonclustered index incx_exhotranmaf_reportdate
on [fact].[ExhoTranMAF] ([ReportDate])

create nonclustered index incx_exhotranmaf_periodstart
on [fact].[ExhoTranMAF] ([PeriodStart])

create nonclustered index incx_exhotranmaf_periodend
on [fact].[ExhoTranMAF] ([PeriodEnd])

create nonclustered index incx_exhotranmaf_businessunitid
on [fact].[ExhoTranMAF] ([BusinessUnitID])

create nonclustered index incx_exhotranmaf_companyid
on [fact].[ExhoTranMAF] ([CompanyID])

create nonclustered index incx_exhotranmaf_ref_id
on [fact].[ExhoTranMAF] ([REFID])

create nonclustered index incx_exhotranmaf_kpi
on [fact].[ExhoTranMAF] ([KPIID])

create nonclustered index incx_exhotranmaf_unitofmeasure
on [fact].[ExhoTranMAF] ([UnitOfMeasureID])

create nonclustered index incx_exhotranmaf_product
on [fact].[ExhoTranMAF] ([ProductID])

create nonclustered index incx_exhotranmaf_frequency
on [fact].[ExhoTranMAF] ([Frequency])



--select  [ReportDate] [TranDate]			
--		  ,[ReportDate]		
--		  ,[PeriodStart]		
--		  ,[PeriodEnd]			
--		  ,[CompanyID]			
--		  ,[BusinessUnitID]	
--		  ,[REFID]				
--		  ,[MetricID]			
--		  ,[KPIID]				
--		  ,[UnitOfMeasureID]	
--		  ,[ProductID]			
--		  ,[Frequency]			
--		  ,[ReconDaily]		
--		  ,[Plan]				
--		  ,[Budget]				
--		  ,[Forecast]			
--		  ,[loadDate]		
--into #R
--from [fact].[ExhoTranMAF]	


--insert into [fact].[ExhoTranMAF]	(
--	[TranDate]			
--		  ,[ReportDate]		
--		  ,[PeriodStart]		
--		  ,[PeriodEnd]			
--		  ,[CompanyID]			
--		  ,[BusinessUnitID]	
--		  ,[REFID]				
--		  ,[MetricID]			
--		  ,[KPIID]				
--		  ,[UnitOfMeasureID]	
--		  ,[ProductID]			
--		  ,[Frequency]			
--		  ,[ReconDaily]		
--		  ,[Plan]				
--		  ,[Budget]				
--		  ,[Forecast]			
--		  ,[loadDate]		)
--select [TranDate]			
--		  ,[ReportDate]		
--		  ,[PeriodStart]		
--		  ,[PeriodEnd]			
--		  ,[CompanyID]			
--		  ,[BusinessUnitID]	
--		  ,[REFID]				
--		  ,[MetricID]			
--		  ,[KPIID]				
--		  ,[UnitOfMeasureID]	
--		  ,[ProductID]			
--		  ,[Frequency]			
--		  ,[ReconDaily]		
--		  ,[Plan]				
--		  ,[Budget]				
--		  ,[Forecast]			
--		  ,[loadDate]
--from #R

