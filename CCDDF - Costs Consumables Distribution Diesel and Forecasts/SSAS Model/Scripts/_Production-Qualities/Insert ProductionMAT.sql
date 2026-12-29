insert into          [pending].[ProductionTranMAT]
                    ([ProductionDate], [TranDate]
                    ,[BusinessUnitID]
                    ,[CompanyID]
                    ,[MineID]
                    ,[Tonnes]
                    ,[Budget]
                    ,[Forecast]
                    ,[LoadDate])
select              S.Date ProductionDate,  S.Date
                    ,4
                    ,4
                    ,M.MineID
                    ,S.Tonnes
                    ,S.Budget
                    ,S.Forecast
                    ,S.LoadDate
 
from                staging.MatlaProduction S
left outer join     [dim].[Mine] M
on                  S.Mine = M.Mine
where S.Date > '2026-08-31'
select * from [pending].[ProductionTranMAT]

insert into          [fact].[ProductionTranMAT]
                    ([ProductionDate], [TranDate]
                    ,[BusinessUnitID]
                    ,[CompanyID]
                    ,[MineID]
                    ,[Tonnes]
                    ,[Budget]
                    ,[Forecast]
                    ,[LoadDate])
select              S.Date ProductionDate, S.Date
                    ,4
                    ,4
                    ,M.MineID
                    ,S.Tonnes
                    ,S.Budget
                    ,S.Forecast
                    ,S.LoadDate
 
from                staging.MatlaProduction S
left outer join     [dim].[Mine] M
on                  S.Mine = M.Mine
where S.Date <= '2026-08-31'


truncate table [staging].[MatlaProduction] 
truncate table [pending].[ProductionTranMAT]
truncate table [fact].[ProductionTranMAT]


select count(*)
from [staging].[MatlaProduction] 
    

select sum(C1)
from (
select count(*) C1
from [pending].[ProductionTranMAT]
union all select count(*) C1
from[fact].[ProductionTranMAT]) P