
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [staging].[ConsumablesRawData]
create table	[staging].[ConsumablesRawData](
					[ConsumablesRowID]			bigint identity(1,1) primary key,	
					[ControllingArea]  			nvarchar(20)		null,	
					[DocumentNumber]				nvarchar(50)		null,  
					[MaterialNumber]				nvarchar(50)		null,
					[PurchasingDocumentNumber]	nvarchar(50)		null,  
					[Department]	  				nvarchar(100)		null,	
					[CompanyCode]			  		nvarchar(20)		null,
					[BusinessUnitCode]	  		nvarchar(20)		null,
					[CostCentreCode]		  		nvarchar(50)		null,
					[CostElementCode]	  			nvarchar(50)		null,
					[CC_CE_Code]			  		nvarchar(50)		null,
					[Scenario]  					nvarchar(20)		null,	
					[ConsumableItemID]  			bigint				null,
					[FinancialYear]	  			bigint				null,
					[FinancialPeriod]  			bigint				null,
					[DocumentDate]					date					null,  
					[PostingDate]					date					null,  
					[ConsTranDate]					date					null,  
					[UnitOfMeasureCode]			nvarchar(20)		null,			  
					[PostedUnitOfMeasureCode]	nvarchar(20)		null,				  
					[FixedQuantity]				decimal(18, 3)		default 0,				  --MEFBTR	Fixed Quantity
					[FixedQuantityCapt]			decimal(18, 3)		default 0,				  --MBFBTR	Fixed quantity entered
					[TotalQuantity]				decimal(18, 3)		default 0,				  --MEGBTR	Total Quantity
					[TotalQuantityCapt]			decimal(18, 3)		default 0,				  --MBGBTR	Total quantity entered
					[CurrencyCode]					nvarchar(10)		null,		  
					[AmountZAR]						decimal(18, 3)		default 0,
					[AmountTrxCur]					decimal(18, 3)		default 0,
					[AmountObjCur]					decimal(18, 3)		default 0,              
					[Narration]						nvarchar(1000)		null,					  
					[MartLoadDate]					datetime				null,								  
					[MartUpdateDate]				datetime				null,										 
					[LoadDateTime]			  		datetime				default getdate(),	
) on [PRIMARY]																				
go

create unique index idx_consumablesrawdata_unique_consumablesrowid
on [staging].[ConsumablesRawData] ([ConsumablesRowID])

create nonclustered index ncidx_consumablesrawdata_constrandate
on [staging].[ConsumablesRawData] ([ConsTranDate])

create nonclustered index ncidx_consumablesrawdata_financialyear
on [staging].[ConsumablesRawData] ([FinancialPeriod])

create nonclustered index ncidx_consumablesrawdata_financialperiod
on [staging].[ConsumablesRawData] ([ConsTranDate])

create nonclustered index ncidx_consumablesrawdata_companycode
on [staging].[ConsumablesRawData] ([CompanyCode])

create nonclustered index ncidx_consumablesrawdata_costcentrecode
on [staging].[ConsumablesRawData] ([CostCentreCode])

create nonclustered index ncidx_consumablesrawdata_costelementcode
on [staging].[ConsumablesRawData] ([CostElementCode])

create nonclustered index ncidx_consumablesrawdata_narration
on [staging].[ConsumablesRawData] ([Narration])


				--select		 [C].[ControllingArea]  				[ControllingArea]  					
				--				,[C].[DocumentNumber]					[DocumentNumber]						
				--				,[C].[MaterialNumber]					[MaterialNumber]						
				--				,[C].[PurchasingDocumentNumber]		[PurchasingDocumentNumber]		
				--				,[C].[Department]	  						[Department]	  						
				--				,[C].[CompanyCode]			  			[CompanyCode]			  				
				--				,[Bu].[BusinessUnitCode]	  			[BusinessUnitCode]		
				--				,[C].[CostCentreCode]		  			[CostCentreCode]		  			
				--				,[C].[CostElementCode]	  				[CostElementCode]	  			
				--				,[C].[CC_CE_Code]			  				[CC_CE_Code]			  			
				--				,[C].[Scenario]  							[Scenario]  						
				--				,[C].[ConsumableItemID]  				[ConsumableItemID]  			
				--				,[C].[FinancialYear]	  					[FinancialYear]	  				
				--				,[C].[FinancialPeriod]  				[FinancialPeriod]  				
				--				,[C].[DocumentDate]						[DocumentDate]					
				--				,[C].[PostingDate]						[PostingDate]						
				--				,[C].[ConsTranDate]						[ConsTranDate]					
				--				,[C].[UnitOfMeasureCode]				[UnitOfMeasureCode]				
				--				,[C].[PostedUnitOfMeasureCode]		[PostedUnitOfMeasureCode]		
				--				,[C].[Quantity]							[FixedQuantity]							
				--				,[C].[Quantity]							[FixedQuantityCapt]						
				--				,[C].[Quantity]							[TotalQuantity]							
				--				,[C].[Quantity]							[TotalQuantityCapt]						
				--				,[C].[CurrencyCode]						[CurrencyCode]		
				--				,[C].[AmountZAR]							[AmountZAR]			
				--				,[C].[AmountTrxCur]						[AmountTrxCur]		
				--				,[C].[AmountObjCur]						[AmountObjCur]		
				--				,[C].[Narration]							[Narration]			
				--				,[C].[MartLoadDate]						[MartLoadDate]		
				--				,[C].[MartUpdateDate]					[MartUpdateDate]		
				--				,[C].[LoadDateTime]			  			[LoadDateTime]		
				--into			#Consumables
				--from			[staging].[ConsumablesRawData] (nolock) [C]
				--inner join  [dim].[Company] (nolock) [Co]
				--	on       [C].[CompanyCode]       =     [Co].[CompanyCode]
				--inner join  [dim].[BusinessUnit] (nolock) [Bu]
				--	on       [Co].[BusinessUnitID]   =     [Bu].[BusinessUnitID]

				--insert into	[staging].[consumablesrawdata]	
				--			  ([ControllingArea],  				
				--				[DocumentNumber],					
				--				[MaterialNumber],					
				--				[PurchasingDocumentNumber],		
				--				[Department],	  					
				--				[CompanyCode],			  			
				--				[BusinessUnitCode],		
				--				[CostCentreCode],		  			
				--				[CostElementCode],	  			
				--				[CC_CE_Code],			  			
				--				[Scenario],  						
				--				[ConsumableItemID],  			
				--				[FinancialYear],	  				
				--				[FinancialPeriod],  				
				--				[DocumentDate],				
				--				[PostingDate],						
				--				[ConsTranDate],					
				--				[UnitOfMeasureCode],				
				--				[PostedUnitOfMeasureCode],		
				--				[FixedQuantity],					
				--				[FixedQuantityCapt],				
				--				[TotalQuantity],					
				--				[TotalQuantityCapt],				
				--				[CurrencyCode],		
				--				[AmountZAR],			
				--				[AmountTrxCur],		
				--				[AmountObjCur],		
				--				[Narration],			
				--				[MartLoadDate],		
				--				[MartUpdateDate],		
				--				[LoadDateTime])		
				--select		[ControllingArea],  				
				--				[DocumentNumber],					
				--				[MaterialNumber],					
				--				[PurchasingDocumentNumber],		
				--				[Department],	  					
				--				[CompanyCode],			  			
				--				[BusinessUnitCode],		
				--				[CostCentreCode],		  			
				--				[CostElementCode],	  			
				--				[CC_CE_Code],			  			
				--				[Scenario],  						
				--				[ConsumableItemID],  			
				--				[FinancialYear],	  				
				--				[FinancialPeriod],  				
				--				[DocumentDate],				
				--				[PostingDate],						
				--				[ConsTranDate],					
				--				[UnitOfMeasureCode],				
				--				[PostedUnitOfMeasureCode],		
				--				[FixedQuantity],					
				--				[FixedQuantityCapt],				
				--				[TotalQuantity],					
				--				[TotalQuantityCapt],				
				--				[CurrencyCode],		
				--				[AmountZAR],			
				--				[AmountTrxCur],		
				--				[AmountObjCur],		
				--				[Narration],			
				--				[MartLoadDate],		
				--				[MartUpdateDate],		
				--				[LoadDateTime]
				--from			#Consumables