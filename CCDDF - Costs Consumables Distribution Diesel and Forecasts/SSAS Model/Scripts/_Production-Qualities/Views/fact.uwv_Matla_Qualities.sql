set ansi_nulls on
go

set quoted_identifier on
go

create view [fact].[uwv_Matla_Qualities] 
as
with PivotedData as (
            select              [QualityDate]
                                ,Co.[CompanyCode]
                                ,Co.[CompanyName] Company
                                ,Bu.[BusinessUnit] BusinessUnitCode
                                ,Bu.[BusinessUnitName] BusinessUnit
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
            from                [fact].[QualitiesTranMAT] F (nolock)
            left outer join     [dim].[Company] Co (nolock)
                on              F.CompanyID = Co.CompanyID
            left outer join     [dim].[BusinessUnit] Bu (nolock)
                on              F.BusinessUnitID = Bu.BusinessUnitID
            union all
            select              [QualityDate]
                                ,Co.[CompanyCode]
                                ,Co.[CompanyName] Company
                                ,Bu.[BusinessUnit] BusinessUnitCode
                                ,Bu.[BusinessUnitName] BusinessUnit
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
            from                [pending].[QualitiesTranMAT] F (nolock)
            left outer join     [dim].[Company] Co (nolock)
                on              F.CompanyID = Co.CompanyID
            left outer join     [dim].[BusinessUnit] Bu (nolock)
                on              F.BusinessUnitID = Bu.BusinessUnitID
            )
            select   F.[QualityDate]
                    ,F.CompanyCode
                    ,F.Company
                    ,F.BusinessUnitCode
                    ,F.BusinessUnit
                    ,F.[SourceFile]
                    ,F.[SourceSheet]
                    ,q.[Quality]
                    ,q.[Amount]
            FROM PivotedData F
            CROSS APPLY (VALUES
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
            ) AS q(Quality, Amount)

go



























