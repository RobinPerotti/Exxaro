SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [mfb].[exhodata](
	[exhodataID]		bigint identity(1,1) primary key,
	[REF_ID]			nvarchar(255)		null,
	[Metric_ID]			int					null,
	[KPI]				nvarchar(255)		null,
	[Description]		nvarchar(500)		null,
	[UnitOfMeasure]		nvarchar(100)		null,
	[Product_ID]		int					null,
	[Product]			nvarchar(255)		null,
	[Frequency_ID]		int					null,
	[Frequency]			nvarchar(100)		null,
	[ReportDate]		date				null,
	[PeriodStart]		date				null,
	[PeriodEnd]			date				null,
	[Recon Daily]		decimal(18, 4)	default 0,
	[Plan]				decimal(18, 4)	default 0,
	[Budget]			decimal(18, 4)	default 0,
	[Forecast]			decimal(18, 4)	default 0,
	[loadDate]			date				default getdate()
) on [PRIMARY]
go

create unique index idx_exhodata_unique_exhodataid 
on [mfb].[exhodata] ([exhodataID])