set ansi_nulls on
go

set quoted_identifier on
go

alter view [fact].[uvw_lpn_production]
as
        select               F.[CapturedDate]
                            ,C.CompanyCode
                            ,C.CompanyName [Company]
                            ,B.BusinessUnit BusinessUnitCode
                            ,B.BusinessUnitName [BusinessUnit]
                            ,B.BusinessUnitName [BU]
                            ,F.[PeriodStart]
                            ,F.[PeriodEnd]
                            ,P.PeriodCode [Period]
                            ,replace(S.[Scenario],'Actual','Recon-Actual') [Scenario]
                            ,U.UnitOfMeasureCode [Unit]
                            ,T.[ThemeDescription] [Theme]
                            ,R.[RegionDescription] [Region]
                            ,K.KPI [KPI]
                            ,K1.KPI_L1 [Sub_KPI]
                            ,K2.KPI_L2 [Sub_KPI2]
                            ,F.[Amount] [Value]
                            ,0 [Quantity]
                            ,F.[LoadDateTime]
                            ,case when K.KPI like '%rom%' then 'ROM' 
                                  when K.KPI like '%strip%' then 'Strip Ratio' 
                                  when K.KPI like '%waste%' then 'Waste/Overburden' 
                                  else null end [MiningKPI]
                            ,case when K.KPI like '%Product%' then 'RB3' else null end [ProductKPI]
        from                [fact].[ProductionTranLPN] F (nolock)
        left outer join     [dim].[Company] C (nolock)
            on              F.CompanyID = C.CompanyID
        left outer join     [dim].[BusinessUnit] B (nolock)
            on              F.BusinessUnitID = B.BusinessUnitID
        left outer join     [dim].[Periods] P (nolock)
            on              F.PeriodID = P.PeriodID
        left outer join     [dim].[Scenario] S (nolock)
            on              F.[ScenarioID] = S.ScenarioID
        left outer join     [dim].[UnitOfMeasure] U (nolock)
            on              F.[UnitOfMeasureID] = U.UnitOfMeasureID
        left outer join     [dim].[Themes] T (nolock)
            on              F.ThemeID = T.ThemeID
        left outer join     [dim].[Regions] R (nolock)
            on              F.RegionID = R.RegionID
        left outer join     [dim].[ProductionKPI] K (nolock)
            on              F.[KPIID] = K.KPIID
        left outer join     [dim].[ProductionKPI_L1] K1 (nolock)
            on              F.[KPIL1ID] = K1.KPIL1ID
        left outer join     [dim].[ProductionKPI_L2] K2 (nolock)
            on              F.[KPIL2ID] = K2.KPIL2ID
        union all
        select               F.[CapturedDate]
                            ,C.CompanyCode
                            ,C.CompanyName [Company]
                            ,B.BusinessUnit BusinessUnitCode
                            ,B.BusinessUnitName [BusinessUnit]
                            ,B.BusinessUnitName [BU]
                            ,F.[PeriodStart]
                            ,F.[PeriodEnd]
                            ,P.PeriodCode [Period]
                            ,replace(S.[Scenario],'Actual','Recon-Actual') [Scenario]
                            ,U.UnitOfMeasureCode [Unit]
                            ,T.[ThemeDescription] [Theme]
                            ,R.[RegionDescription] [Region]
                            ,K.KPI [KPI]
                            ,K1.KPI_L1 [Sub_KPI]
                            ,K2.KPI_L2 [Sub_KPI2]
                            ,F.[Amount] [Value]
                            ,0 [Quantity]
                            ,F.[LoadDateTime]
                            ,case when K.KPI like '%rom%' then 'ROM' 
                                  when K.KPI like '%strip%' then 'Strip Ratio' 
                                  when K.KPI like '%waste%' then 'Waste/Overburden' 
                                  else null end [MiningKPI]
                            ,case when K.KPI like '%Product%' then 'RB3' else null end [ProductKPI]
        from                [pending].[ProductionTranLPN] F (nolock)
        left outer join     [dim].[Company] C (nolock)
            on              F.CompanyID = C.CompanyID
        left outer join     [dim].[BusinessUnit] B (nolock)
            on              F.BusinessUnitID = B.BusinessUnitID
        left outer join     [dim].[Periods] P (nolock)
            on              F.PeriodID = P.PeriodID
        left outer join     [dim].[Scenario] S (nolock)
            on              F.[ScenarioID] = S.ScenarioID
        left outer join     [dim].[UnitOfMeasure] U (nolock)
            on              F.[UnitOfMeasureID] = U.UnitOfMeasureID
        left outer join     [dim].[Themes] T (nolock)
            on              F.ThemeID = T.ThemeID
        left outer join     [dim].[Regions] R (nolock)
            on              F.RegionID = R.RegionID
        left outer join     [dim].[ProductionKPI] K (nolock)
            on              F.[KPIID] = K.KPIID
        left outer join     [dim].[ProductionKPI_L1] K1 (nolock)
            on              F.[KPIL1ID] = K1.KPIL1ID
        left outer join     [dim].[ProductionKPI_L2] K2 (nolock)
            on              F.[KPIL2ID] = K2.KPIL2ID

go


