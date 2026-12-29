select count(*) GG 
from [staging].[GGProduction] (nolock)

select sum([Prod]) GG
From (
select count(*) Prod from [pending].[ProductionTranGG] (nolock)
union all
select count(*) Prod from [fact].[ProductionTranGG] (nolock)) P

select count(*) Leeuwpan 
from [staging].[LpnProduction] (nolock)

select sum([Prod]) Leeuwpan
From (
select count(*) Prod from [pending].[ProductionTranLPN] (nolock)
union all
select count(*) Prod from [fact].[ProductionTranLPN] (nolock)) P

select count(*) Mafube
from [staging].[MafubeProduction] (nolock)

select sum([Prod]) Mafube
From (
select count(*) Prod from [pending].[ProductionTranMAF] (nolock)
union all
select count(*) Prod from [fact].[ProductionTranMAF] (nolock)) P

select count(*) Matla
from [staging].[MatlaProduction] (nolock)

select sum([Prod]) Matla
From (
select count(*) Prod from [pending].[ProductionTranMAT] (nolock)
union all
select count(*) Prod from [fact].[ProductionTranMAT] (nolock)) P

select count(*) Belfast
from [staging].[ProductionBelfast] (nolock)

select sum([Prod]) Belfast
From (
select count(*) Prod from [pending].[ProductionTranBEL] (nolock)
union all
select count(*) Prod from [fact].[ProductionTranBEL] (nolock)) P


select count(*) Qual_Matla
from [staging].[MatlaQualities] (nolock)

select sum([Prod]) Qual_Matla
From (
select count(*) Prod from [pending].[QualitiesTranMAT] (nolock)
union all
select count(*) Prod from [fact].[QualitiesTranMAT] (nolock)) P

select count(*) Qual
from [staging].[Qualities] (nolock)

select sum([Prod]) Qual
From (
select count(*) Prod from [pending].[QualitiesTran] (nolock)
union all
select count(*) Prod from [fact].[QualitiesTran] (nolock)) P

select count(*) Qual_Dom
from [staging].[domestic_qualities] (nolock)

select sum([Prod]) Qual_Dom
From (
select count(*) Prod from [pending].[QualitiesTranDOM] (nolock)
union all
select count(*) Prod from [fact].[QualitiesTranDOM] (nolock)) P

select count(*) Mining
from [staging].[Mining] (nolock)

select sum([Prod]) Mining
From (
select count(*) Prod from [pending].[MiningTran] (nolock)
union all
select count(*) Prod from [fact].[MiningTran] (nolock)) P

select count(*) Process
from  [staging].[Processing] (nolock)

select sum([Prod]) Process
From (
select count(*) Prod from [pending].[ProcessingTran] (nolock)
union all
select count(*) Prod from [fact].[ProcessingTran] (nolock)) P

select count(*) SafetyRows
from  [staging].[ExxaroSafetyData] (nolock)

select sum([Prod]) SafetyRows
From (
select count(*) Prod from [pending].[SafetyTran] (nolock)
union all
select count(*) Prod from [fact].[SafetyTran] (nolock)) P

select count(*) Sales_A
from  [staging].[Exxaro_Sales_Actuals] (nolock)

select count(*) Sales_A
from  [fact].[SalesTranACT] (nolock)

select count(*) Sales_BF
from [staging].[Exxaro_Sales_Budget_Forecast] (nolock)

select count(*) Sales_BF
from [fact].[SalesTranBF] (nolock)



