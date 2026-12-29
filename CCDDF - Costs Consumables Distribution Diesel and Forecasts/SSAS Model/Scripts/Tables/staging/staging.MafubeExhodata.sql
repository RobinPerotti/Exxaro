set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[MafubeExhodata]
create table [staging].[MafubeExhodata](
	[MafubeExohID]		bigint identity(1,1) primary key,
	[REF_ID]				nvarchar(10)		null,
	[Metric_ID]			bigint				null,
	[KPI]					nvarchar(100)		null,
	[Description]		nvarchar(255)		null,
	[UnitOfMeasure]	nvarchar(50)		null,
	[Product_ID]		bigint				null,
	[Product]			nvarchar(50)		null,
	[Frequency_ID]		bigint				null,
	[Frequency]			nvarchar(20)		null,
	[ReportDate]		datetime2(7)		null,
	[PeriodStart]		datetime2(7)		null,
	[PeriodEnd]			datetime2(7)		null,
	[Recon_Daily]		decimal(28,2)		default 0,
	[Plan]				decimal(28,2)		default 0,
	[Budget]				decimal(28,2)		default 0,
	[Forecast]			decimal(28,2)		default 0,
	[LoadDateTime]		datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_mafubeexhodata_unique_mafubeexohid
on [staging].[MafubeExhodata] ([MafubeExohID])

create nonclustered index incx_mafubeexhodata_ref_id
on [staging].[MafubeExhodata] ([REF_ID])

create nonclustered index incx_mafubeexhodata_metric_id
on [staging].[MafubeExhodata] ([Metric_ID])

create nonclustered index incx_mafubeexhodata_kpi
on [staging].[MafubeExhodata] ([KPI])

create nonclustered index incx_mafubeexhodata_description
on [staging].[MafubeExhodata] ([Description])

create nonclustered index incx_mafubeexhodata_unitofmeasure
on [staging].[MafubeExhodata] ([UnitOfMeasure])

create nonclustered index incx_mafubeexhodata_product_id
on [staging].[MafubeExhodata] ([Product_ID])

create nonclustered index incx_mafubeexhodata_product
on [staging].[MafubeExhodata] ([Product])

create nonclustered index incx_mafubeexhodata_frequency_id
on [staging].[MafubeExhodata] ([Frequency_ID])

create nonclustered index incx_mafubeexhodata_frequency
on [staging].[MafubeExhodata] ([Frequency])		

select distinct Product_ID, Product from [staging].[MafubeExhodata]

--SELECT	REF_ID, Metric_ID, KPI, Description, UnitOfMeasure, Product_ID, Product, Frequency_ID, Frequency, ReportDate, PeriodStart, PeriodEnd, Recon_Daily, [Plan], Budget, Forecast
--into		#MFP
--FROM     staging.MafubeExhodata (nolock)


--insert into [staging].[MafubeExhodata]
--			([REF_ID]			
--			,[Metric_ID]		
--			,[KPI]				
--			,[Description]	
--			,[UnitOfMeasure]
--			,[Product_ID]	
--			,[Product]		
--			,[Frequency_ID]	
--			,[Frequency]		
--			,[ReportDate]	
--			,[PeriodStart]	
--			,[PeriodEnd]		
--			,[Recon_Daily]	
--			,[Plan]			
--			,[Budget]			
--			,[Forecast]		
--			,[LoadDateTime])	
--select	 [REF_ID]			
--			,[Metric_ID]		
--			,[KPI]				
--			,[Description]	
--			,[UnitOfMeasure]
--			,[Product_ID]	
--			,[Product]		
--			,[Frequency_ID]	
--			,[Frequency]		
--			,[ReportDate]	
--			,[PeriodStart]	
--			,[PeriodEnd]		
--			,[Recon_Daily]	
--			,[Plan]			
--			,[Budget]			
--			,[Forecast]		
--			,getdate() [LoadDateTime]
--from		#MFP