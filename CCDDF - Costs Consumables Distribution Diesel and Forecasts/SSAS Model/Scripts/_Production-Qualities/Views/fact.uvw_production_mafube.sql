set ansi_nulls on
go

set quoted_identifier on
go

alter view [fact].[uvw_production_mafube] 
as
    select               F.[ReportDate]
                        ,Co.CompanyCode
                        ,Co.CompanyName [Company]
                        ,Bu.BusinessUnit [BusinessUnitCode]
                        ,Bu.BusinessUnitName [BusinessUnit]
                        ,K.[KPI]
                        ,U.[UnitOfMeasure]
                        ,P.[Description] [Product]
                        ,replace(Sc.[Scenario], 'Recon Daily', 'Recon-Actual') [Scenario]
                        ,[Amount] [Value]
                        ,C.CategoryName [Category]
                        ,F.SourceLoadDate 
                        ,F.[LoadDate]
                        ,case when K.[KPI] = 'ROM tons (Mining)' then 'ROM' 
                              when K.[KPI] = 'Total Waste Tons' then 'Waste/Overburden' 
                              else null end [MiningKPI]
                        ,case when P.[Description] = 'Export' then 'RB2' 
                              when P.[Description] = 'Middlings' then 'RB4' 
                              else null end [ProductKPI]
                        ,case when concat(case when K.[KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) in ('AshMiddlings','CVMiddlings') then 'Domestic'
                              when concat(case when K.[KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) like '%Train%' then 'Export'
                              when concat(case when K.[KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) in ('TruckMiddlings') then 'Domestic'
                              when concat(case when K.[KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) in ('TruckExport') then 'Export'
                              when concat(case when K.[KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) in ('AshExport','CVExport') then 'Export'
                              else null end [Market]
                        ,case when K.[KPI] in ('Product Quality Ash', 'Product Quality CV') then replace(K.[KPI],'Product Quality ','')
                              else null end [Quality]
                        ,case when K.[KPI] = 'Sales Tons by Train' then 'Rail' 
                              when K.[KPI] = 'Sales Tons by Truck' then 'Road' 
                              else null end [CargoType]
                        ,case when isnull(case when P.[Description] = 'Export' then 'RB2' 
                                               when P.[Description] = 'Middlings' then 'RB4' 
                                               else null end,'Z') <> 'Z' then [Amount]/2 
                              else [Amount] end [ReconValue]
    from                [fact].[ProductionTranMAF] F (nolock)
    left outer join     [dim].[Company] Co (nolock)
        on              F.CompanyID = Co.CompanyID
    left outer join     [dim].[BusinessUnit] Bu (nolock)
        on              F.BusinessUnitID = Bu.BusinessUnitID
    left outer join     [dim].[ProductionKPI] K (nolock)
        on              F.KPIID = K.KPIID
    left outer join     [dim].[UnitOfMeasure] U (nolock)
        on              F.UnitOfMeasureID = U.[UnitOfMeasureID]
    left outer join     [dim].[ProductKPI] P (nolock)
        on              F.ProductID = P.ProductID
    left outer join     [dim].[Scenario] Sc (nolock)
        on              F.ScenarioID = Sc.ScenarioID
    left outer join     [dim].[Category] C (nolock)
        on              F.CategoryID = C.CategoryID
  union all 
    select               F.[ReportDate]
                        ,Co.CompanyCode
                        ,Co.CompanyName [Company]
                        ,Bu.BusinessUnit [BusinessUnitCode]
                        ,Bu.BusinessUnitName [BusinessUnit]
                        ,K.[KPI]
                        ,U.[UnitOfMeasure]
                        ,P.[Description] [Product]
                        ,replace(Sc.[Scenario], 'Recon Daily', 'Recon-Actual') [Scenario]
                        ,[Amount] [Value]
                        ,C.CategoryName [Category]
                        ,F.SourceLoadDate 
                        ,F.[LoadDate]
                        ,case when K.[KPI] = 'ROM tons (Mining)' then 'ROM' 
                              when K.[KPI] = 'Total Waste Tons' then 'Waste/Overburden' 
                              else null end [MiningKPI]
                        ,case when P.[Description] = 'Export' then 'RB2' 
                              when P.[Description] = 'Middlings' then 'RB4' 
                              else null end [ProductKPI]
                        ,case when concat(case when K.[KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) in ('AshMiddlings','CVMiddlings') then 'Domestic'
                              when concat(case when K.[KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) like '%Train%' then 'Export'
                              when concat(case when K.[KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) in ('TruckMiddlings') then 'Domestic'
                              when concat(case when K.[KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) in ('TruckExport') then 'Export'
                              when concat(case when K.[KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) in ('AshExport','CVExport') then 'Export'
                              else null end [Market]
                        ,case when K.[KPI] in ('Product Quality Ash', 'Product Quality CV') then replace(K.[KPI],'Product Quality ','')
                              else null end [Quality]
                        ,case when K.[KPI] = 'Sales Tons by Train' then 'Rail' 
                              when K.[KPI] = 'Sales Tons by Truck' then 'Road' 
                              else null end [CargoType]
                        ,case when isnull(case when P.[Description] = 'Export' then 'RB2' 
                                               when P.[Description] = 'Middlings' then 'RB4' 
                                               else null end,'Z') <> 'Z' then [Amount]/2 
                              else [Amount] end [ReconValue]
    from                [pending].[ProductionTranMAF] F (nolock)
    left outer join     [dim].[Company] Co (nolock)
        on              F.CompanyID = Co.CompanyID
    left outer join     [dim].[BusinessUnit] Bu (nolock)
        on              F.BusinessUnitID = Bu.BusinessUnitID
    left outer join     [dim].[ProductionKPI] K (nolock)
        on              F.KPIID = K.KPIID
    left outer join     [dim].[UnitOfMeasure] U (nolock)
        on              F.UnitOfMeasureID = U.[UnitOfMeasureID]
    left outer join     [dim].[ProductKPI] P (nolock)
        on              F.ProductID = P.ProductID
    left outer join     [dim].[Scenario] Sc (nolock)
        on              F.ScenarioID = Sc.ScenarioID
    left outer join     [dim].[Category] C (nolock)
        on              F.CategoryID = C.CategoryID
go


