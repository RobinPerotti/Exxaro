
insert into [fact].[SalesTranACT](
                  [SourceTransactionDate]	, [TranDate]				
                 ,[DestinationTransactionDate]			
                 ,[BusinessUnitID]							
                 ,[CompanyID]									
                 ,[ScenarioID]								
                 ,[Trader]										
                 ,[Market]										
                 ,[Marketalias]								
                 ,[MarketSegmentation]						
                 ,[Marketsegmentcustomeralias]		
                 ,[Customer]									
                 ,[CargoMovementType]						
                 ,[CargoMovementName]						
                 ,[ProductName]								
                 ,[NominalProductName]						
                 ,[IsDomestic]								
                 ,[Siding]										
                 ,[Port]										
                 ,[Incoterms]									
                 ,[DestinationStockpile] 					
                 ,[SourceTransactionQuantity]			
                 ,[SourceTransactionDryTons]				
                 ,[DestinationTransactionQuantity]		
                 ,[DestinationTransactionDryTons]		
                 ,[SourceLoadDateTime]						
                 ,[LoadDate])									
select distinct           SA.[SourceTransactionDate]	, SA.[SourceTransactionDate]					
                 ,SA.[DestinationTransactionDate]			
                 ,[Bu].[BusinessUnitID]							
                 ,[Co].[CompanyID]									
                 ,Sc.[ScenarioID]								
                 ,SA.[Trader]										
                 ,SA.[Market]										
                 ,SA.[Market_alias]								
                 ,SA.[MarketSegmentation]						
                 ,SA.[Market_segment_customer_alias]		
                 ,SA.[Customer]									
                 ,SA.[CargoMovementType]						
                 ,SA.[CargoMovementName]						
                 ,SA.[ProductName]								
                 ,SA.[NominalProductName]						
                 ,SA.[IsDomestic]								
                 ,SA.[Siding]										
                 ,SA.[Port]										
                 ,SA.[Incoterms]									
                 ,SA.[DestinationStockpile] 					
                 ,SA.[SourceTransactionQuantity]			
                 ,SA.[SourceTransactionDryTons]				
                 ,SA.[DestinationTransactionQuantity]		
                 ,SA.[DestinationTransactionDryTons]		
                 ,SA.[LoadDateTime] [SourceLoadDateTime]						
                 ,getdate() [LoadDate]
from              [staging].[Exxaro_Sales_Actuals] (nolock) SA
left outer join   (select distinct BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnit')  DM
   on             SA.BU = DM.BusinessUnitText
inner join   [dim].[BusinessUnit] (nolock) BU
   on             DM.GlobalText = BU.BusinessUnitName
left outer join   [dim].[Company] (nolock) Co
   on             BU.CompanyCode = Co.CompanyCode
left outer join   [dim].[Scenario] (nolock) Sc
   on             SA.Scenario = Sc.Scenario


