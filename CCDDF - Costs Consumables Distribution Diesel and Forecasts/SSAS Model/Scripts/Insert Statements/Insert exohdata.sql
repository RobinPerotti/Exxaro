declare @BaseDate datetime = getdate()
declare @PendingFromDate  datetime   =  dateadd(month, datediff(month, 0, @BaseDate), 0)

select            [ReportDate] [TranDate],
                  [ReportDate],                                
                  [PeriodStart],                               
                  [PeriodEnd],                                 
                  5 CompanyID,                                 
                  5 BusinessUnitID,                            
                  [REF_ID] [REFID],                                    
                  [Metric_ID] [MetricID],                                
                  K.[KPIID],                                   
                  U.[UnitOfMeasureID],                         
                  P.[ProductID],                               
                  [Frequency] ,                                
                  [Recon Daily] [ReconDaily],                  
                  [Plan] ,                                     
                  [Budget],                                    
                  [Forecast],                                  
                  getdate() [loadDate]                         
from              [staging].[exhodata] (nolock) E              
left outer join   [dim].[UnitOfMeasure] (nolock) U
   on             E.UnitOfMeasure   =     U.UnitOfMeasure
left outer join   [dim].[ProductionKPI] (nolock) K
   on             E.[KPI]           =     K.[KPI]
left outer join   [dim].[ProductKPI] (nolock) P
   on             E.[Product]       =     P.[Description]
where             [ReportDate]      <     @PendingFromDate
