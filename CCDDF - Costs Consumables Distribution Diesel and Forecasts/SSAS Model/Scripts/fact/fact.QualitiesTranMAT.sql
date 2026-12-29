set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[QualitiesTranMAT]
create table [fact].[QualitiesTranMAT](
	[QualitiesTranMATID]						bigint identity(1,1) primary key,
	[TranDate]									datetime			not null,
	[QualityDate]								datetime			not null,
	[CompanyID]									bigint			null,
	[BusinessUnitID]							bigint			null,
	[ActualTons_AsReceived]					decimal(18, 4)	default 0,
	[TotalMoisture]							decimal(18, 4)	default 0,
	[InherentMoisture]						decimal(18, 4)	default 0,
	[GCV_Daily]									decimal(18, 4)	default 0,
	[GCV_7DMA]									decimal(18, 4)	default 0,
	[Ash_Daily]									decimal(18, 4)	default 0,
	[Ash_7DMA]									decimal(18, 4)	default 0,
	[TotalSulphur]								decimal(18, 4)	default 0,
	[SulphurIntensity_Daily]				decimal(18, 4)	default 0,
	[SulphurIntensity_7DMA]					decimal(18, 4)	default 0,
	[AI_Daily]									decimal(18, 4)	default 0,
	[AI_7DMA]									decimal(18, 4)	default 0,
	[VolatileMatter_Daily]					decimal(18, 4)	default 0,
	[VolatileMatter_7DMA]					decimal(18, 4)	default 0,
	[AshFusionTemp_Daily]					decimal(18, 4)	default 0,
	[AshFusionTemp_7DMA]						decimal(18, 4)	default 0,
	[Size_0_60mm_Daily]						decimal(18, 4)	default 0,
	[Size_0_60mm_7DMA]						decimal(18, 4)	default 0,
	[Size_5_50mm_Daily]						decimal(18, 4)	default 0,
	[Size_5_50mm_7DMA]						decimal(18, 4)	default 0,
	[Size_30_3_35mm_Daily]					decimal(18, 4)	default 0,
	[Size_30_3_35mm_7DMA]					decimal(18, 4)	default 0,
	[Size_15_1mm_Daily]						decimal(18, 4)	default 0,
	[Size_15_1mm_7DMA]						decimal(18, 4)	default 0,
	[ActualTons_CorrectedForMoisture]	decimal(18, 4)	default 0,
	[SourceFile]								nvarchar(500)	not null,
	[SourceSheet]								nvarchar(255)	not null,
	[LoadDate]									datetime2(7)	default getdate()
) on [PRIMARY]
go

create unique index idx_qualitiestranmat_unique_qualitiestranmatid
on [fact].[QualitiesTranMAT] ([QualitiesTranMATID])

create nonclustered index incx_qualitiestranmat_trandate
on [fact].[QualitiesTranMAT] ([TranDate])

create nonclustered index incx_qualitiestranmat_qualitydate
on [fact].[QualitiesTranMAT] ([QualityDate])

create nonclustered index incx_qualitiestranmat_companyid
on [fact].[QualitiesTranMAT] ([CompanyID])

create nonclustered index incx_qualitiestranmat_businessunitid
on [fact].[QualitiesTranMAT] ([BusinessUnitID])

--select			[QualityDate] [TranDate]									
--					,[QualityDate]								
--					,[CompanyID]									
--					,[BusinessUnitID]							
--					,[ActualTons_AsReceived]					
--					,[TotalMoisture]							
--					,[InherentMoisture]						
--					,[GCV_Daily]									
--					,[GCV_7DMA]									
--					,[Ash_Daily]									
--					,[Ash_7DMA]									
--					,[TotalSulphur]								
--					,[SulphurIntensity_Daily]				
--					,[SulphurIntensity_7DMA]					
--					,[AI_Daily]									
--					,[AI_7DMA]									
--					,[VolatileMatter_Daily]					
--					,[VolatileMatter_7DMA]					
--					,[AshFusionTemp_Daily]					
--					,[AshFusionTemp_7DMA]						
--					,[Size_0_60mm_Daily]						
--					,[Size_0_60mm_7DMA]						
--					,[Size_5_50mm_Daily]						
--					,[Size_5_50mm_7DMA]						
--					,[Size_30_3_35mm_Daily]					
--					,[Size_30_3_35mm_7DMA]					
--					,[Size_15_1mm_Daily]						
--					,[Size_15_1mm_7DMA]						
--					,[ActualTons_CorrectedForMoisture]	
--					,[SourceFile]								
--					,[SourceSheet]								
--					,[LoadDate]		
--into #QQ
--from [fact].[QualitiesTranMAT]

--insert into [fact].[QualitiesTranMAT] (
--					[TranDate]									
--					,[QualityDate]								
--					,[CompanyID]									
--					,[BusinessUnitID]							
--					,[ActualTons_AsReceived]					
--					,[TotalMoisture]							
--					,[InherentMoisture]						
--					,[GCV_Daily]									
--					,[GCV_7DMA]									
--					,[Ash_Daily]									
--					,[Ash_7DMA]									
--					,[TotalSulphur]								
--					,[SulphurIntensity_Daily]				
--					,[SulphurIntensity_7DMA]					
--					,[AI_Daily]									
--					,[AI_7DMA]									
--					,[VolatileMatter_Daily]					
--					,[VolatileMatter_7DMA]					
--					,[AshFusionTemp_Daily]					
--					,[AshFusionTemp_7DMA]						
--					,[Size_0_60mm_Daily]						
--					,[Size_0_60mm_7DMA]						
--					,[Size_5_50mm_Daily]						
--					,[Size_5_50mm_7DMA]						
--					,[Size_30_3_35mm_Daily]					
--					,[Size_30_3_35mm_7DMA]					
--					,[Size_15_1mm_Daily]						
--					,[Size_15_1mm_7DMA]						
--					,[ActualTons_CorrectedForMoisture]	
--					,[SourceFile]								
--					,[SourceSheet]								
--					,[LoadDate]	)
--select		[TranDate]									
--					,[QualityDate]								
--					,[CompanyID]									
--					,[BusinessUnitID]							
--					,[ActualTons_AsReceived]					
--					,[TotalMoisture]							
--					,[InherentMoisture]						
--					,[GCV_Daily]									
--					,[GCV_7DMA]									
--					,[Ash_Daily]									
--					,[Ash_7DMA]									
--					,[TotalSulphur]								
--					,[SulphurIntensity_Daily]				
--					,[SulphurIntensity_7DMA]					
--					,[AI_Daily]									
--					,[AI_7DMA]									
--					,[VolatileMatter_Daily]					
--					,[VolatileMatter_7DMA]					
--					,[AshFusionTemp_Daily]					
--					,[AshFusionTemp_7DMA]						
--					,[Size_0_60mm_Daily]						
--					,[Size_0_60mm_7DMA]						
--					,[Size_5_50mm_Daily]						
--					,[Size_5_50mm_7DMA]						
--					,[Size_30_3_35mm_Daily]					
--					,[Size_30_3_35mm_7DMA]					
--					,[Size_15_1mm_Daily]						
--					,[Size_15_1mm_7DMA]						
--					,[ActualTons_CorrectedForMoisture]	
--					,[SourceFile]								
--					,[SourceSheet]								
--					,[LoadDate]	
--					from #QQ