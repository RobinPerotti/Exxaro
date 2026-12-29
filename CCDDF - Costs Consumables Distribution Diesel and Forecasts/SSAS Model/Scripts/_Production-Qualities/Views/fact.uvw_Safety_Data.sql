
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO




create view [fact].[uvw_Safety_Data]
as
                        select                [TranDate]                            [TranDate]
                                             ,[Period_Start]                        [Period_Start]
                                             ,[Period_End]                          [Period_End]
                                             ,[BusinessUnitName]                    [BusinessUnit]
                                             ,TI.Trend                              [TITrend]
                                             ,LTI.Trend                             [LTIFRTrend]
                                             ,isnull([Fatals],0)                    [Fatals]
                                             ,isnull([LTIs],0)                      [LTIs]
                                             ,isnull([MTC],0)                       [MTC]
                                             ,isnull([FAC],0)                       [FAC]
                                             ,isnull([LTIFR],0)                     [LTIFR]
                                             ,isnull([TI_Total],0)                  [TI_Total]
                                             ,isnull([HPIs],0)                      [HPIs]
                                             ,isnull([TRI],0)                       [TRI]
                                             ,isnull([TRIFR],0)                     [TRIFR]
                                             ,[SourceLoadDateTime]                  [SourceLoadDateTime]
                                             ,S.[LoadDate]                          [LoadDate]
                        from                 [fact].[SafetyTran] (nolock) S
                        left outer join      [dim].[BusinessUnit] (nolock) B
                           on                S.BusinessUnitID = B.BusinessUnitID
                        left outer join      [dim].[Trend] (nolock) TI
                           on                S.TITrendID = TI.TrendID
                        left outer join      [dim].[Trend] (nolock) LTI
                           on                S.LTIFRTrendID = LTI.TrendID
                        union all
                        select                [TranDate]                            [TranDate]
                                             ,[Period_Start]                        [Period_Start]
                                             ,[Period_End]                          [Period_End]
                                             ,[BusinessUnitName]                    [BusinessUnit]
                                             ,TI.Trend                              [TITrend]
                                             ,LTI.Trend                             [LTIFRTrend]
                                             ,isnull([Fatals],0)                    [Fatals]
                                             ,isnull([LTIs],0)                      [LTIs]
                                             ,isnull([MTC],0)                       [MTC]
                                             ,isnull([FAC],0)                       [FAC]
                                             ,isnull([LTIFR],0)                     [LTIFR]
                                             ,isnull([TI_Total],0)                  [TI_Total]
                                             ,isnull([HPIs],0)                      [HPIs]
                                             ,isnull([TRI],0)                       [TRI]
                                             ,isnull([TRIFR],0)                     [TRIFR]
                                             ,[SourceLoadDateTime]                  [SourceLoadDateTime]
                                             ,S.[LoadDate]                          [LoadDate]
                        from                 [pending].[SafetyTran] (nolock) S
                        left outer join      [dim].[BusinessUnit] (nolock) B
                           on                S.BusinessUnitID = B.BusinessUnitID
                        left outer join      [dim].[Trend] (nolock) TI
                           on                S.TITrendID = TI.TrendID
                        left outer join      [dim].[Trend] (nolock) LTI
                           on                S.LTIFRTrendID = LTI.TrendID

go


