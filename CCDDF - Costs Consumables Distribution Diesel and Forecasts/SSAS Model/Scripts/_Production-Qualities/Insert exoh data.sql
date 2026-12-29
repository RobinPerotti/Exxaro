INSERT INTO [fact].[ExhoTranMAF]
           ([ReportDate]
           ,[PeriodStart]
           ,[PeriodEnd]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[REFID]
           ,[MetricID]
           ,[KPIID]
           ,[UnitOfMeasureID]
           ,[ProductID]
           ,[Frequency]
           ,[ReconDaily]
           ,[Plan]
           ,[Budget]
           ,[Forecast]
           ,[loadDate])
select      [ReportDate]
            ,[PeriodStart]
            ,[PeriodEnd]
            ,5 [CompanyID]
            ,5 [BusinessUnitID]
            ,[REF_ID]
            ,[Metric_ID]
            ,K.[KPIID]
            ,U.[UnitOfMeasureID]
            ,PK.[ProductID]
            ,[Frequency]
            ,isnull([Recon Daily],0)
            ,isnull([Plan],0)
            ,isnull([Budget],0)
            ,isnull([Forecast],0)
            ,getdate() [loadDate]
  FROM      [RDM_Finance].[staging].[exhodata] S
  left outer join   [dim].[ProductionKPI] K
    on S.KPI = K.KPI
    left outer join dim.UnitOfMeasure U
    on S.[UnitOfMeasure] = U.[UnitOfMeasure]
    left outer join dim.ProductKPI pk
    on S.Product = pk.Description
where ReportDate <= '2026-07-31'



INSERT INTO [pending].[ExhoTranMAF]
           ([ReportDate]
           ,[PeriodStart]
           ,[PeriodEnd]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[REFID]
           ,[MetricID]
           ,[KPIID]
           ,[UnitOfMeasureID]
           ,[ProductID]
           ,[Frequency]
           ,[ReconDaily]
           ,[Plan]
           ,[Budget]
           ,[Forecast]
           ,[loadDate])
select      [ReportDate]
            ,[PeriodStart]
            ,[PeriodEnd]
            ,5 [CompanyID]
            ,5 [BusinessUnitID]
            ,[REF_ID]
            ,[Metric_ID]
            ,K.[KPIID]
            ,U.[UnitOfMeasureID]
            ,PK.[ProductID]
            ,[Frequency]
            ,isnull([Recon Daily],0)
            ,isnull([Plan],0)
            ,isnull([Budget],0)
            ,isnull([Forecast],0)
            ,getdate() [loadDate]
  FROM      [RDM_Finance].[staging].[exhodata] S
  left outer join   [dim].[ProductionKPI] K
    on S.KPI = K.KPI
    left outer join dim.UnitOfMeasure U
    on S.[UnitOfMeasure] = U.[UnitOfMeasure]
    left outer join dim.ProductKPI pk
    on S.Product = pk.Description
where ReportDate > '2026-07-31'

