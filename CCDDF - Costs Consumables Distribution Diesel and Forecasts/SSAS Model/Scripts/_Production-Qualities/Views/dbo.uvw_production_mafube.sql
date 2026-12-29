set ansi_nulls on
go

set quoted_identifier on
go

alter view [dbo].[uvw_production_mafube] 
as
    select      [ReportDate]
                ,[KPI]
                ,[UnitOfMeasure]
                ,[Product]
                ,replace([Scenario], 'Recon Daily', 'Recon-Actual') [Scenario]
                ,[Value]
                ,[Category]
                ,[LoadDate]
                ,case when [KPI] = 'ROM tons (Mining)' then 'ROM' 
                      when [KPI] = 'Total Waste Tons' then 'Waste/Overburden' 
                      else null end [MiningKPI]
                ,case when [Product] = 'Export' then 'RB2' 
                      when [Product] = 'Middlings' then 'RB4' 
                      else null end [ProductKPI]
                ,case when concat(case when [KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) in ('AshMiddlings','CVMiddlings') then 'Domestic'
                      when concat(case when [KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) like '%Train%' then 'Export'
                      when concat(case when [KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) in ('TruckMiddlings') then 'Domestic'
                      when concat(case when [KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) in ('TruckExport') then 'Export'
                      when concat(case when [KPI] in ('Product Quality Ash', 'Product Quality CV', 'Sales Tons by Train', 'Sales Tons by Truck') then replace(replace([KPI],'Product Quality ',''),'Sales Tons by ','') else null end,[Product]) in ('AshExport','CVExport') then 'Export'
                      else null end [Market]
                ,case when [KPI] in ('Product Quality Ash', 'Product Quality CV') then replace([KPI],'Product Quality ','')
                      else null end [Quality]
                ,case when [KPI] = 'Sales Tons by Train' then 'Rail' 
                      when [KPI] = 'Sales Tons by Truck' then 'Road' 
                      else null end [CargoType]
                ,case when isnull(case when [Product] = 'Export' then 'RB2' 
                      when [Product] = 'Middlings' then 'RB4' 
                      else null end,'Z') <> 'Z' then [Value]/2 else [Value] end [ReconValue]
  from          [staging].[MafubeProduction] (nolock)

go


