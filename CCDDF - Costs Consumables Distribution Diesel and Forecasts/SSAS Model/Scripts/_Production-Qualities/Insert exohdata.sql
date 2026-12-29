insert into [fact].[ExhoTranMAF] (
       [ReportDate]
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
SELECT  [ReportDate],      
        [PeriodStart],     
        [PeriodEnd],       
        5 CompanyID,       
        5 BusinessUnitID,  
        [REF_ID],          
        [Metric_ID] ,       
        K.[KPIID],              
        U.[UnitOfMeasureID],    
        P.[ProductID],          
        [Frequency] ,       
        [Recon Daily],      
        [Plan] ,            
        [Budget],           
        [Forecast],         
        getdate() [loadDate]         
                           
  FROM [staging].[exhodata] E
left outer join dim.UnitOfMeasure U
on E.UnitOfMeasure = U.UnitOfMeasure
left outer join dim.ProductionKPI K
on E.KPI = K.KPI
left outer join dim.ProductKPI P
on E.Product = P.Description
where ReportDate <= '2026-07-31'

insert into [pending].[ExhoTranMAF] (
       [ReportDate]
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
SELECT  [ReportDate],      
        [PeriodStart],     
        [PeriodEnd],       
        5 CompanyID,       
        5 BusinessUnitID,  
        [REF_ID],          
        [Metric_ID] ,       
        K.[KPIID],              
        U.[UnitOfMeasureID],    
        P.[ProductID],          
        [Frequency] ,       
        [Recon Daily],      
        [Plan] ,            
        [Budget],           
        [Forecast],         
        getdate() [loadDate]         
                         
  FROM [staging].[exhodata] E
left outer join dim.UnitOfMeasure U
on E.UnitOfMeasure = U.UnitOfMeasure
left outer join dim.ProductionKPI K
on E.KPI = K.KPI
left outer join dim.ProductKPI P
on E.Product = P.Description
where ReportDate >'2026-07-31'

select count(*) from [staging].[exhodata]
select * from [dim].[ProductKPI][fact].[ProductionTranBEL]

select gount * c\ [fact].[ExhoTranMAF]

truncate table [pending].[ExhoTranMAF]