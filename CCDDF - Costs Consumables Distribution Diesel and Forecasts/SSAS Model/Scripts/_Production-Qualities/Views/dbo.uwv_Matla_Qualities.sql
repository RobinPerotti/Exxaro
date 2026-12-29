set ansi_nulls on
go

set quoted_identifier on
go

create view [dbo].[uwv_Matla_Qualities] 
as
with PivotedData as (
            select              [QualityDate]
                                ,'EMC1'     [CompanyCode]
                                ,'Matla'    Company
                                ,'MAT'      BusinessUnitCode
                                ,'Matla'    BusinessUnit
                                ,[ActualTons_AsReceived]
                                ,[TotalMoisture]
                                ,[InherentMoisture]
                                ,[GCV_Daily]
                                ,[GCV_7DMA]
                                ,[Ash_Daily]
                                ,[Ash_7DMA]
                                ,[TotalSulphur]
                                ,[SulphurIntensity_Daily]
                                ,[SulphurIntensity_7DMA]
                                ,[AI_Daily]
                                ,[AI_7DMA]
                                ,[VolatileMatter_Daily]
                                ,[VolatileMatter_7DMA]
                                ,[AshFusionTemp_Daily]
                                ,[AshFusionTemp_7DMA]
                                ,[Size_0_60mm_Daily]
                                ,[Size_0_60mm_7DMA]
                                ,[Size_5_50mm_Daily]
                                ,[Size_5_50mm_7DMA]
                                ,[Size_30_3_35mm_Daily]
                                ,[Size_30_3_35mm_7DMA]
                                ,[Size_15_1mm_Daily]
                                ,[Size_15_1mm_7DMA]
                                ,[ActualTons_CorrectedForMoisture]
                                ,[SourceFile]
                                ,[SourceSheet]
            from                [staging].[MatlaQualities] S (nolock)
            )
            select               F.[QualityDate]
                                ,F.CompanyCode
                                ,F.Company
                                ,F.BusinessUnitCode
                                ,F.BusinessUnit
                                ,F.[SourceFile]
                                ,F.[SourceSheet]
                                ,q.[Quality]
                                ,q.[Amount]
            from                PivotedData F
            cross apply         (VALUES
                                ('ActualTons_AsReceived',              F.[ActualTons_AsReceived]),
                                ('TotalMoisture',                      F.[TotalMoisture]),
                                ('InherentMoisture',                   F.[InherentMoisture]),
                                ('GCV_Daily',                          F.[GCV_Daily]),
                                ('GCV_7DMA',                           F.[GCV_7DMA]),
                                ('Ash_Daily',                          F.[Ash_Daily]),
                                ('Ash_7DMA',                           F.[Ash_7DMA]),
                                ('TotalSulphur',                       F.[TotalSulphur]),
                                ('SulphurIntensity_Daily',             F.[SulphurIntensity_Daily]),
                                ('SulphurIntensity_7DMA',              F.[SulphurIntensity_7DMA]),
                                ('AI_Daily',                           F.[AI_Daily]),
                                ('AI_7DMA',                            F.[AI_7DMA]),
                                ('VolatileMatter_Daily',               F.[VolatileMatter_Daily]),
                                ('VolatileMatter_7DMA',                F.[VolatileMatter_7DMA]),
                                ('AshFusionTemp_Daily',                F.[AshFusionTemp_Daily]),
                                ('AshFusionTemp_7DMA',                 F.[AshFusionTemp_7DMA]),
                                ('Size_0_60mm_Daily',                  F.[Size_0_60mm_Daily]),
                                ('Size_0_60mm_7DMA',                   F.[Size_0_60mm_7DMA]),
                                ('Size_5_50mm_Daily',                  F.[Size_5_50mm_Daily]),
                                ('Size_5_50mm_7DMA',                   F.[Size_5_50mm_7DMA]),
                                ('Size_30_3_35mm_Daily',               F.[Size_30_3_35mm_Daily]),
                                ('Size_30_3_35mm_7DMA',                F.[Size_30_3_35mm_7DMA]),
                                ('Size_15_1mm_Daily',                  F.[Size_15_1mm_Daily]),
                                ('Size_15_1mm_7DMA',                   F.[Size_15_1mm_7DMA]),
                                ('ActualTons_CorrectedForMoisture',    F.[ActualTons_CorrectedForMoisture])
                                ) as q(Quality, Amount)

go


