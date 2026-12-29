
set ansi_nulls on
go

set quoted_identifier on
go


create view [fact].[uvw_Sales_Actual]
as
            select        SA.[SourceTransactionDate]					
                             ,SA.[DestinationTransactionDate]			
                             ,[Bu].[BusinessUnitName]	[BusinmessUnit]															
                             ,Sc.[Scenario]								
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
                             ,SA.[SourceLoadDateTime]						
                             ,SA.[LoadDate]
            from              [fact].[SalesTranACT] (nolock) SA
            left outer join   [dim].[BusinessUnit] (nolock) BU
               on             SA.BusinessUnitID = BU.BusinessUnitID
            left outer join   [dim].[Company] (nolock) Co
               on             SA.CompanyID = Co.CompanyID
            left outer join   [dim].[Scenario] (nolock) Sc
               on             SA.ScenarioID = Sc.ScenarioID

GO


