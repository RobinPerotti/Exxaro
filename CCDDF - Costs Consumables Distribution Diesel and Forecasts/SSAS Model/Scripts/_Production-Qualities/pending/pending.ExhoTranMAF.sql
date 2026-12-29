set ansi_nulls on
go

set quoted_identifier on
go
--drop table [pending].[ExhoTranMAF]
create table [pending].[ExhoTranMAF](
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
on [pending].[ExhoTranMAF] ([ExhoTranMAFID])

create nonclustered index incx_exhotranmaf_trandate
on [pending].[ExhoTranMAF] ([TranDate])

create nonclustered index incx_exhotranmaf_reportdate
on [pending].[ExhoTranMAF] ([ReportDate])

create nonclustered index incx_exhotranmaf_periodstart
on [pending].[ExhoTranMAF] ([PeriodStart])

create nonclustered index incx_exhotranmaf_periodend
on [pending].[ExhoTranMAF] ([PeriodEnd])

create nonclustered index incx_exhotranmaf_businessunitid
on [pending].[ExhoTranMAF] ([BusinessUnitID])

create nonclustered index incx_exhotranmaf_companyid
on [pending].[ExhoTranMAF] ([CompanyID])

create nonclustered index incx_exhotranmaf_ref_id
on [pending].[ExhoTranMAF] ([REFID])

create nonclustered index incx_exhotranmaf_kpi
on [pending].[ExhoTranMAF] ([KPIID])

create nonclustered index incx_exhotranmaf_unitofmeasure
on [pending].[ExhoTranMAF] ([UnitOfMeasureID])

create nonclustered index incx_exhotranmaf_product
on [pending].[ExhoTranMAF] ([ProductID])

create nonclustered index incx_exhotranmaf_frequency
on [pending].[ExhoTranMAF] ([Frequency])



