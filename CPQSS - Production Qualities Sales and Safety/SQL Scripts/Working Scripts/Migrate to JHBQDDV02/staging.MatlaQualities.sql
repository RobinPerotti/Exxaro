
set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[MatlaQualities](
	[MatlaQualitiesID]					bigint identity(1,1) primary key,
	[QualityDate] 						datetime			not null,
	[ActualTons_AsReceived]				decimal(18, 2)		default 0,
	[TotalMoisture]						decimal(18, 4)		default 0,
	[InherentMoisture]					decimal(18, 4)		default 0,
	[GCV_Daily]							decimal(18, 4)		default 0,
	[GCV_7DMA]							decimal(18, 4)		default 0,
	[Ash_Daily]							decimal(18, 4)		default 0,
	[Ash_7DMA]							decimal(18, 4)		default 0,
	[TotalSulphur]						decimal(18, 4)		default 0,
	[SulphurIntensity_Daily]			decimal(18, 4)		default 0,
	[SulphurIntensity_7DMA]				decimal(18, 4)		default 0,
	[AI_Daily]							decimal(18, 4)		default 0,
	[AI_7DMA]							decimal(18, 4)		default 0,
	[VolatileMatter_Daily]				decimal(18, 4)		default 0,
	[VolatileMatter_7DMA]				decimal(18, 4)		default 0,
	[AshFusionTemp_Daily]				decimal(18, 4)		default 0,
	[AshFusionTemp_7DMA]				decimal(18, 4)		default 0,
	[Size_0_60mm_Daily]					decimal(18, 4)		default 0,
	[Size_0_60mm_7DMA]					decimal(18, 4)		default 0,
	[Size_5_50mm_Daily]					decimal(18, 4)		default 0,
	[Size_5_50mm_7DMA]					decimal(18, 4)		default 0,
	[Size_30_3_35mm_Daily]				decimal(18, 4)		default 0,
	[Size_30_3_35mm_7DMA]				decimal(18, 4)		default 0,
	[Size_15_1mm_Daily]					decimal(18, 4)		default 0,
	[Size_15_1mm_7DMA]					decimal(18, 4)		default 0,
	[ActualTons_CorrectedForMoisture]	decimal(18, 2)		default 0,
	[SourceFile]						nvarchar(500)		not null,
	[SourceSheet]						nvarchar(255)		not null,
	[LoadDate]							datetime2(7)		default getdate(),
) on [PRIMARY]
go

create unique index idx_matlaqualities_unique_matlaqualitiesid
on [staging].[MatlaQualities] ([MatlaQualitiesID])

create nonclustered index ncidx_matlaqualities_quality_date
on [staging].[MatlaQualities] ([QualityDate])

create nonclustered index ncidx_matlaqualities_actualtons_asreceived
on [staging].[MatlaQualities] ([ActualTons_AsReceived])

create nonclustered index ncidx_matlaqualities_total_moisture
on [staging].[MatlaQualities] ([TotalMoisture])

create nonclustered index ncidx_matlaqualities_total_sulphur
on [staging].[MatlaQualities] ([TotalSulphur])

create nonclustered index ncidx_matlaqualities_actualtons_correctedformoisture
on [staging].[MatlaQualities] ([ActualTons_CorrectedForMoisture])

create nonclustered index ncidx_matlaqualities_inherentmoisture
on [staging].[MatlaQualities] ([InherentMoisture])