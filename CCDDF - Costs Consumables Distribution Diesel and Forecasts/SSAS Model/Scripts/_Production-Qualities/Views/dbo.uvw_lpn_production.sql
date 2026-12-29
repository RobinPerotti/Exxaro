set ansi_nulls on
go

set quoted_identifier on
go

alter view [dbo].[uvw_lpn_production]
as
select
             [CapturedDate]
            ,[PeriodStart]
            ,[PeriodEnd]
            ,[Period]
            ,replace([Scenario],'Actual','Recon-Actual') [Scenario]
            ,[Unit]
            ,[Theme]
            ,[Region]
            ,[BU]
            ,[Value]
            ,[KPI]
            ,[Sub_KPI]
            ,[Sub_KPI2]
            ,[LoadDateTime]
            ,case when KPI like '%rom%' then 'ROM' 
                  when KPI like '%strip%' then 'Strip Ratio' 
                  when KPI like '%waste%' then 'Waste/Overburden' 
                  else null end [MiningKPI]
            ,case when KPI like '%Product%' then 'RB3' else null end [ProductKPI]
from        [staging].[LpnProduction] (nolock)


go


