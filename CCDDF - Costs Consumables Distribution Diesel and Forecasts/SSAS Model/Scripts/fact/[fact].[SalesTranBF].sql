set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[SalesTranBF]
create table [fact].[SalesTranBF](
	[SalesTranBFID]					bigint identity(1,1) primary key,
	[TranDate]							datetime			null,
	[SourceTransactionDate]			datetime			null,
	[MonthStart]						datetime			null,
	[MonthName]							nvarchar(50)	null,
	[MonthNumber]				 		int				null,
	[UserReportYear]					int				null,
	[UserReportMonth]  				int				null,
	[CompanyID]							bigint			null,
	[BusinessUnitID]					bigint			null,
	[ScenarioID]						bigint			null,		--Measure	-	dim.Scenario
	[ProductID]							bigint			null,		-- Grade		-	dim.ProductKPI
	[MarketID]							bigint			null,
	[MarketAlias]						nvarchar(50)	null,
	[MarketSegmentCustomer]			nvarchar(100)	null,
	[CustomerID]						bigint			null,
	[CustomerGroup]					nvarchar(100)	null,
	[CustomerPlant]					nvarchar(100)	null,
	[Port]								nvarchar(50)	null,
	[Submeasure]						nvarchar(50)	null,
	[MarketCL]							nvarchar(50)	null,
	[CustomerGroupCL]					nvarchar(100)	null,
	[CustomerPlantCL]					nvarchar(100)	null,	
	[PortCL]								nvarchar(50)	null,
	[TransportMode]					nvarchar(50)	null,
	[TransportMethod]					nvarchar(50)	null,	
	[CargoMovementType]				nvarchar(50)	null,
	[ExportFlowAggType]				nvarchar(50)	null,
	[DomesticFlowAggType]			nvarchar(50)	null,
	[TotalSalesAggSubtype]			nvarchar(50)	null,
	[Amount]								decimal(18, 2) default 0,
	[DailyValue]						decimal(18, 4) default 0,
	[Filename]							nvarchar(255)	null,
	[SourceLoadDateTime]				datetime			null,
	[LoadDate]							datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_SalesTranBF_unique_SalesTranBFid
on [fact].[SalesTranBF] ([SalesTranBFID])

create nonclustered index ncidx_salestranbf_trandate
on [fact].[SalesTranBF] ([TranDate])

create nonclustered index ncidx_salestranbf_sourcetransactiondate
on [fact].[SalesTranBF] ([SourceTransactionDate])

create nonclustered index ncidx_salestranbf_monthstart
on [fact].[SalesTranBF] ([MonthStart])

create nonclustered index ncidx_salestranbf_userreportyear
on [fact].[SalesTranBF] ([UserReportYear])

create nonclustered index ncidx_salestranbf_userreportmonth
on [fact].[SalesTranBF] ([UserReportMonth])

create nonclustered index ncidx_salestranbf_monthname
on [fact].[SalesTranBF] ([MonthName])

create nonclustered index ncidx_salestranbf_monthno
on [fact].[SalesTranBF] ([MonthNumber])

create nonclustered index ncidx_salestranbf_companyid
on [fact].[SalesTranBF] ([CompanyID])	

create nonclustered index ncidx_salestranbf_businessunitid
on [fact].[SalesTranBF] ([BusinessUnitID])

create nonclustered index ncidx_salestranbf_scenarioid
on [fact].[SalesTranBF] ([ScenarioID])	

create nonclustered index ncidx_salestranbf_productid
on [fact].[SalesTranBF] ([ProductID])

create nonclustered index ncidx_salestranbf_marketid
on [fact].[SalesTranBF] ([MarketID])	

create nonclustered index ncidx_salestranbf_marketalias
on [fact].[SalesTranBF] ([MarketAlias])	

create nonclustered index ncidx_salestranbf_marketsegmentcustomer
on [fact].[SalesTranBF] ([MarketSegmentCustomer])

create nonclustered index ncidx_salestranbf_customerid
on [fact].[SalesTranBF] ([CustomerID])	

create nonclustered index ncidx_salestranbf_customergroup
on [fact].[SalesTranBF] ([CustomerGroup])

create nonclustered index ncidx_salestranbf_customerplant	
on [fact].[SalesTranBF] ([CustomerPlant])	

create nonclustered index ncidx_salestranbf_port
on [fact].[SalesTranBF] ([Port])		
						
create nonclustered index ncidx_salestranbf_submeasure	
on [fact].[SalesTranBF] ([Submeasure])	
			
create nonclustered index ncidx_salestranbf_marketcl	
on [fact].[SalesTranBF] ([MarketCL])
				
create nonclustered index ncidx_salestranbf_customergroupcl	
on [fact].[SalesTranBF] ([CustomerGroupCL])
		
create nonclustered index ncidx_salestranbf_customerplantcl	
on [fact].[SalesTranBF] ([CustomerPlantCL])
		
create nonclustered index ncidx_salestranbf_portcl	
on [fact].[SalesTranBF] ([PortCL])	
					
create nonclustered index ncidx_salestranbf_transportmode
on [fact].[SalesTranBF] ([TransportMode])	
			
create nonclustered index ncidx_salestranbf_transportmethod	
on [fact].[SalesTranBF] ([TransportMethod])
		
create nonclustered index ncidx_salestranbf_cargomovementtype	
on [fact].[SalesTranBF] ([CargoMovementType])
	
create nonclustered index ncidx_salestranbf_exportflowaggtype	
on [fact].[SalesTranBF] ([ExportFlowAggType])
	
create nonclustered index ncidx_salestranbf_domesticflowaggtype
on [fact].[SalesTranBF] ([DomesticFlowAggType])
	
create nonclustered index ncidx_salestranbf_totalsalesaggsubtype
on [fact].[SalesTranBF] ([TotalSalesAggSubtype])	





--select		[SourceTransactionDate] [TranDate]						
--				,[SourceTransactionDate]		
--				,[MonthStart]					
--				,[MonthName]						
--				,[MonthNumber]				 	
--				,[UserReportYear]				
--				,[UserReportMonth]  			
--				,[CompanyID]						
--				,[BusinessUnitID]				
--				,[ScenarioID]					
--				,[ProductID]						
--				,[MarketID]						
--				,[MarketAlias]					
--				,[MarketSegmentCustomer]		
--				,[CustomerID]					
--				,[CustomerGroup]				
--				,[CustomerPlant]				
--				,[Port]							
--				,[Submeasure]					
--				,[MarketCL]						
--				,[CustomerGroupCL]				
--				,[CustomerPlantCL]				
--				,[PortCL]							
--				,[TransportMode]				
--				,[TransportMethod]				
--				,[CargoMovementType]			
--				,[ExportFlowAggType]			
--				,[DomesticFlowAggType]		
--				,[TotalSalesAggSubtype]		
--				,[Amount]							
--				,[DailyValue]					
--				,[Filename]						
--				,[SourceLoadDateTime]			
--				,[LoadDate]	
--into #XX		
--from [fact].[SalesTranBF]

--insert into [fact].[SalesTranBF] (
--				[TranDate]						
--				,[SourceTransactionDate]		
--				,[MonthStart]					
--				,[MonthName]						
--				,[MonthNumber]				 	
--				,[UserReportYear]				
--				,[UserReportMonth]  			
--				,[CompanyID]						
--				,[BusinessUnitID]				
--				,[ScenarioID]					
--				,[ProductID]						
--				,[MarketID]						
--				,[MarketAlias]					
--				,[MarketSegmentCustomer]		
--				,[CustomerID]					
--				,[CustomerGroup]				
--				,[CustomerPlant]				
--				,[Port]							
--				,[Submeasure]					
--				,[MarketCL]						
--				,[CustomerGroupCL]				
--				,[CustomerPlantCL]				
--				,[PortCL]							
--				,[TransportMode]				
--				,[TransportMethod]				
--				,[CargoMovementType]			
--				,[ExportFlowAggType]			
--				,[DomesticFlowAggType]		
--				,[TotalSalesAggSubtype]		
--				,[Amount]							
--				,[DailyValue]					
--				,[Filename]						
--				,[SourceLoadDateTime]			
--				,[LoadDate]	)
--select		[TranDate]						
--				,[SourceTransactionDate]		
--				,[MonthStart]					
--				,[MonthName]						
--				,[MonthNumber]				 	
--				,[UserReportYear]				
--				,[UserReportMonth]  			
--				,[CompanyID]						
--				,[BusinessUnitID]				
--				,[ScenarioID]					
--				,[ProductID]						
--				,[MarketID]						
--				,[MarketAlias]					
--				,[MarketSegmentCustomer]		
--				,[CustomerID]					
--				,[CustomerGroup]				
--				,[CustomerPlant]				
--				,[Port]							
--				,[Submeasure]					
--				,[MarketCL]						
--				,[CustomerGroupCL]				
--				,[CustomerPlantCL]				
--				,[PortCL]							
--				,[TransportMode]				
--				,[TransportMethod]				
--				,[CargoMovementType]			
--				,[ExportFlowAggType]			
--				,[DomesticFlowAggType]		
--				,[TotalSalesAggSubtype]		
--				,[Amount]							
--				,[DailyValue]					
--				,[Filename]						
--				,[SourceLoadDateTime]			
--				,[LoadDate]	
--from #XX