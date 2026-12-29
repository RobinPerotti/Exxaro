declare @BaseDate datetime = getdate()
declare @PendingFromDate  datetime   =  dateadd(month, datediff(month, 0, @BaseDate), 0)

select             [Date] [TranDate]
                  ,[Date] [SourceTransactionDate]
                  ,[MonthStart]
                  ,[timePeriod] [MonthName]
                  ,[timePeriodNumeric] [MonthNumber]
                  ,[user_report_year] [UserReportYear]
                  ,[user_report_month] [UserReportMonth]
                  , [CompanyID]
                  , [BusinessUnitID]
                  , [ScenarioID]
                  , [ProductID]
                  , [MarketID]
                  ,[Market_alias] [MarketAlias]
                  ,[Market_segment_customer] [MarketSegmentCustomer]
                  , [CustomerID]
                  ,[customer_group] [CustomerGroup]
                  ,[customer_plant] [CustomerPlant]
                  , [Port]
                  , [Submeasure]
                  ,[Market_cl] [MarketCL]
                  ,[customer_group_cl] [CustomerGroupCL]
                  ,[customer_plant_cl] [CustomerPlantCL]
                  ,[port_cl] [PortCL]
                  ,[transport_mode] [TransportMode]
                  ,[transport_method] [TransportMethod]
                  , [CargoMovementType]
                  ,[export_flowagg_type] [ExportFlowAggType]
                  ,[domestic_flow_agg_type] [DomesticFlowAggType]
                  ,[total_sales_agg_subtype] [TotalSalesAggSubtype]
                  ,[value] [Amount]
                  ,sbf.[DailyValue]
                  ,sbf.[Filename]
                  ,sbf.[LoadDateTime] [SourceLoadDateTime]
                  ,getdate() [LoadDate]
from               [staging].[Exxaro_Sales_Budget_Forecast] (nolock) SBF
left outer join   (Select BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnitCode')[DM]
   on             SBF.BU = DM.BusinessUnitText
left outer join   [dim].[BusinessUnit] (nolock) [BU]
   on             DM.GlobalText = BU.BusinessUnit
left outer join   dim.Company (nolock) Co
   on             BU.CompanyCode = Co.CompanyCode
left outer join   [dim].[Scenario] (nolock) Sc
   on             SBF.measure = Sc.Scenario
left outer join   [dim].[Customer] (nolock) Cu
   on             SBF.customer = Cu.CustomerCode
left outer join   [dim].[Market] (nolock) M
   on             SBF.Market = M.MarketName
left outer join   [dim].[ProductKPI] (nolock) Pr
   on             SBF.grade = Pr.[ProductDisplay]