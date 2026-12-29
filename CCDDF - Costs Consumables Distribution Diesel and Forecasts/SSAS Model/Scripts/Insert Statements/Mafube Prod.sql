declare @BaseDate datetime = getdate()
declare @NoOfMonths int = -3
declare @DeletaAfterDate datetime = eomonth(dateadd(month,@NoOfMonths,@BaseDate))
declare @PendingFromDate datetime =  dateadd(month, datediff(month, 0, @BaseDate), 0)
declare @PendingToDate datetime =  eomonth(@BaseDate)

select               S.[Date]             [TranDate]
                    ,S.[Date]             [ProductionDate]
                    ,CoBu.CompanyID       [CompanyID]
                    ,CoBu.BusinessUnitID  [BusinessUnitID]
                    ,M.MineID             [MineID]
                    ,S.Tonnes             [Tonnes]
                    ,S.Budget             [Budget]
                    ,S.Forecast           [Forecast]
                    ,getdate()            [LoadDate]
from               [staging].[MatlaProduction] (nolock) S
left outer join    [dim].[Mine] (nolock) M
on                 S.Mine = M.Mine
cross join        (select Co.CompanyID, Bu.BusinessUnitID
                   from       [dim].[Company] (nolock) Co
                   inner join [dim].[BusinessUnit] (nolock) Bu
                     on       Co.CompanyCode = Bu.CompanyCode
                   where      Co.CompanyCode = 'EMC1') CoBu
where              S.[Date]   <  @PendingFromDate
