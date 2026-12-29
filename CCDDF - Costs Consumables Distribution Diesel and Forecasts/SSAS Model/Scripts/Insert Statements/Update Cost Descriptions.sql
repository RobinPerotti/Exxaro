
select distinct concat('0000',[Account]) CostElement, rtrim(ltrim(right(Account_Alias,len(Account_Alias)-9))) CostElementName, Account_Alias
into #CE
  FROM [RDM_Finance1].[fact].[Forecast]

select distinct Entity CostCentre, rtrim(ltrim(substring(Entity_Alias, charindex('-', Entity_Alias) + 1, len(Entity_Alias)))) CostCentreName, Entity_Alias 
into #CC
  FROM [RDM_Finance1].[fact].[Forecast]


update E
set E.CostElementName = CE.CostElementName
from [RDM_Finance].[dim].[CostElement] E
inner join #CE CE
on E.CostElement = CE.CostElement

update C
set C.CostCentreName = CC.CostCentreName
from [RDM_Finance].[dim].[CostCentre] C
inner join #CC CC
on C.CostCentre = CC.CostCentre
where C.CostCentreName <> CC.CostCentreName

