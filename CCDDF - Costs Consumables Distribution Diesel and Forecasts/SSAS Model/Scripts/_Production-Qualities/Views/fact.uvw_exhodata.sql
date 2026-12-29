set ansi_nulls on
go

set quoted_identifier on
go


create view [fact].[uvw_exhodata]
as
        select                   F.[ReportDate]
                                ,F.[PeriodStart]
                                ,F.[PeriodEnd]
                                ,F.[Frequency]
                                ,Co.[CompanyCode]
                                ,Co.[Company]
                                ,Bu.[BusinessUnit] [BusinessUnitCode]
                                ,Bu.[BusinessUnitName] [BusinessUnit]
                                ,F.[REFID] [REF_ID]				
                                ,F.[MetricID] [Metric_ID]			
                                ,K.[KPI]
                                ,K.[KPIDescription] [Description]
                                ,U.[UnitOfMeasure]	
                                ,P.[Product]
                                ,P.[Description] [ProductDesc]
                                ,[ReconDaily] [Recon Daily]		
                                ,[Plan]				
                                ,[Budget]			
                                ,[Forecast]			
                                ,F.[loadDate]			
        from                    [fact].[ExhoTranMAF] F (nolock)
        left outer join         [dim].[Company] Co (nolock)
            on                  F.CompanyID = Co.CompanyID
        left outer join         [dim].[BusinessUnit] Bu (nolock)
            on                  F.BusinessUnitID = Bu.BusinessUnitID
        left outer join         [dim].[ProductionKPI] K (nolock)
            on                  F.KPIID = K.KPIID
        left outer join         [dim].[ProductKPI] P (nolock)
            on                  F.[ProductID] = P.[ProductID]
        left outer join         [dim].[UnitOfMeasure] U (nolock)
            on                  F.UnitOfMeasureID = U.UnitOfMeasureID
        union all
        select                   F.[ReportDate]
                                ,F.[PeriodStart]
                                ,F.[PeriodEnd]
                                ,F.[Frequency]
                                ,Co.[CompanyCode]
                                ,Co.[Company]
                                ,Bu.[BusinessUnit] [BusinessUnitCode]
                                ,Bu.[BusinessUnitName] [BusinessUnit]
                                ,F.[REFID] [REF_ID]				
                                ,F.[MetricID] [Metric_ID]			
                                ,K.[KPI]
                                ,K.[KPIDescription] [Description]
                                ,U.[UnitOfMeasure]	
                                ,P.[Product]
                                ,P.[Description] [ProductDesc]
                                ,[ReconDaily] [Recon Daily]		
                                ,[Plan]				
                                ,[Budget]			
                                ,[Forecast]			
                                ,F.[loadDate]			
        from                    [pending].[ExhoTranMAF] F (nolock)
        left outer join         [dim].[Company] Co (nolock)
            on                  F.CompanyID = Co.CompanyID
        left outer join         [dim].[BusinessUnit] Bu (nolock)
            on                  F.BusinessUnitID = Bu.BusinessUnitID
        left outer join         [dim].[ProductionKPI] K (nolock)
            on                  F.KPIID = K.KPIID
        left outer join         [dim].[ProductKPI] P (nolock)
            on                  F.[ProductID] = P.[ProductID]
        left outer join         [dim].[UnitOfMeasure] U (nolock)
            on                  F.UnitOfMeasureID = U.UnitOfMeasureID
GO


