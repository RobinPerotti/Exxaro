INSERT INTO [fact].[SalesTranBF]
           ([SourceTransactionDate]
           ,[MonthStart]
           ,[MonthName]
           ,[MonthNumber]
           ,[UserReportYear]
           ,[UserReportMonth]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[ScenarioID]
           ,[ProductID]
           ,[MarketID]
           ,[MarketAlias]
           ,[MarketSegmentCustomer]
           ,[CustomerID]
           ,[CustomerGroup]
           ,[CustomerPlant]
           ,[Port]
           ,[Submeasure]
           ,[MarketCL]
           ,[CustomerGroupCL]
           ,[CustomerPlantCL]
           ,[PortCL]
           ,[TransportMode]
           ,[TransportMethod]
           ,[CargoMovementType]
           ,[ExportFlowAggType]
           ,[DomesticFlowAggType]
           ,[TotalSalesAggSubtype]
           ,[Amount]
           ,[DailyValue]
           ,[Filename]
           ,[SourceLoadDateTime]
           ,[LoadDate])

select 		 [Date] [SourceTransactionDate]	
				  ,[MonthStart] [MonthStart]				
				  ,[timePeriod] [MonthName]					
				  ,[timePeriodNumeric] [MonthNumber]				
				  ,[user_report_year] [UserReportYear]			
				  ,[user_report_month] [UserReportMonth]  		
				  ,Co.[CompanyID]					
				  ,Bu.[BusinessUnitID]			
				  ,Sc.[ScenarioID]				
				  ,P.[ProductID]					
				  ,M.[MarketID]					
				  ,[Market_alias] [MarketAlias]				
				  ,[Market_segment_customer] [MarketSegmentCustomer]	
				  ,Cu.[CustomerID]				
				  ,[customer_group] [CustomerGroup]			
				  ,[customer_plant] [CustomerPlant]			
				  ,[port] [Port]						
				  ,[submeasure] [Submeasure]				
				  ,[Market_cl] [MarketCL]					
				  ,[customer_group_cl] [CustomerGroupCL]			
				  ,[customer_plant_cl] [CustomerPlantCL]			
				  ,[port_cl] [PortCL]						
				  ,[transport_mode] [TransportMode]			
				  ,[transport_method] [TransportMethod]			
				  ,[CargoMovementType] [CargoMovementType]		
				  ,[export_flowagg_type] [ExportFlowAggType]		
				  ,[domestic_flow_agg_type] [DomesticFlowAggType]	
				  ,[total_sales_agg_subtype] [TotalSalesAggSubtype]	
				  ,isnull([Value],0) [Amount]						
				  ,[DailyValue]				
				  ,[Filename]					
				  ,[LoadDateTime] [SourceLoadDateTime]		
				  ,getdate() [LoadDate]
  FROM [staging].[Exxaro_Sales_Budget_Forecast] BF
left outer join (select [BusinessUnitText], [GlobalText] from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnit') DM
	on				BF.BusinessUnit = DM.[BusinessUnitText]
left outer join dim.BusinessUnit (nolock) Bu
	on				DM.[GlobalText] = Bu.BusinessUnitName
left outer join dim.Company (nolock) Co
	on				Bu.CompanyCode = Co.CompanyCode
left outer join	dim.Scenario (nolock) Sc
	on				BF.measure = Sc.Scenario
left outer join	dim.ProductKPI (nolock) P
	on				BF.grade = P.ProductDisplay
left outer join dim.Market (nolock) M
	on				BF.Market = M.MarketName
left outer join dim.Customer (nolock) Cu
	on				BF.customer = Cu.CustomerName


