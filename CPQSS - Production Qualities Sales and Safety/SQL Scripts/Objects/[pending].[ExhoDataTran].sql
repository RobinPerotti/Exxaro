
set ansi_nulls on
go

set quoted_identifier on
go
--drop table [pending].[ExhoDataTran]
create table [pending].[ExhoDataTran](
	[ExhoDataTranID]	bigint identity(1,1) primary key,
	[TranDate]			datetime			null,
	[ReportDate]		datetime2(7)	null,
	[PeriodStart]		datetime2(7)	null,
	[PeriodEnd]			datetime2(7)	null,
	[CompanyID]			bigint			null,
	[BusinessUnitID]	bigint			null,
	[REF_ID]				nvarchar(10)	null,
	[Metric_ID]			bigint			null,
	[KPIID]				bigint			null,
	[Description]		nvarchar(255)	null,
	[UnitOfMeasureID] bigint			null,
	[ProductID]			bigint			null,
	[FrequencyID]		bigint			null,
	[Recon_Daily]		decimal(28, 2)	default 0,
	[Plan]				decimal(28, 2) default 0,
	[Budget]				decimal(28, 2) default 0,
	[Forecast]			decimal(28, 2) default 0,
	[LoadDateTime]		datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_exhodatatran_unique_exhodatatranid
on [pending].[ExhoDataTran] ([ExhoDataTranID])

create nonclustered index ncix_exhodatatran_trandate
on [pending].[ExhoDataTran] ([TranDate])

create nonclustered index ncix_exhodatatran_kpiid
on [pending].[ExhoDataTran] ([KPIID])