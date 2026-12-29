set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[exhodata](
	[ExhodataID]		bigint identity(1,1) primary key,
	[REF_ID]				nvarchar(255)		null,
	[Metric_ID]			int					null,
	[KPI]					nvarchar(255)		null,
	[Description]		nvarchar(500)		null,
	[UnitOfMeasure]	nvarchar(100)		null,
	[Product_ID]		int					null,
	[Product]			nvarchar(255)		null,
	[Frequency_ID]		int					null,
	[Frequency]			nvarchar(100)		null,
	[ReportDate]		date					null,
	[PeriodStart]		date					null,
	[PeriodEnd]			date					null,
	[Recon Daily]		decimal(18, 4)		null,
	[Plan]				decimal(18, 4)		null,
	[Budget]				decimal(18, 4)		null,
	[Forecast]			decimal(18, 4)		null,
	[loadDate]			date					default getdate()
) on [PRIMARY]
go

create unique index idx_exhodata_unique_exhodataid
on [staging].[exhodata] ([ExhodataID])

create nonclustered index incx_exhodata_ref_id
on [staging].[exhodata] ([REF_ID])

create nonclustered index incx_exhodata_kpi
on [staging].[exhodata] ([KPI])

create nonclustered index incx_exhodata_unitofmeasure
on [staging].[exhodata] ([UnitOfMeasure])

create nonclustered index incx_exhodata_product
on [staging].[exhodata] ([Product])

create nonclustered index incx_exhodata_frequency
on [staging].[exhodata] ([Frequency])

create nonclustered index incx_exhodata_reportdate
on [staging].[exhodata] ([ReportDate])

create nonclustered index incx_exhodata_periodstart
on [staging].[exhodata] ([PeriodStart])

create nonclustered index incx_exhodata_periodend
on [staging].[exhodata] ([PeriodEnd])
