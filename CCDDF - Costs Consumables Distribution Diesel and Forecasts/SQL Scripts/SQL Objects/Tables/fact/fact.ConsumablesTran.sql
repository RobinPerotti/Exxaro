
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [fact].[ConsumablesTran]
create table [fact].[ConsumablesTran](
	[ConsumablesTranID]				bigint identity(1,1) primary key,
	[ConsumablesRowID]				bigint				not null,				 	
	[ControllingArea]					nvarchar(20)		null,						 
	[DocumentNumber]					nvarchar(50)		null,						 
	[MaterialNumber]					nvarchar(50)		null,						 
	[PurchasingDocumentNumber]		nvarchar(50)		null,						 
	[DepartmentID]						bigint				null,						 
	[CompanyID]							bigint				null,						 
	[BusinessUnitID]					bigint				null,						 
	[CostCentreID]						bigint				null,						 
	[CostElementID]					bigint				null,						 
	[CC_CE_ID]							bigint				null,						 
	[ScenarioID]						bigint				null,						 
	[ConsumableItemID]				bigint				null,						 
	[FinancialYear]					int					null,						 
	[FinancialPeriod]					int					null,						 
	[DocumentDate]						date					null,						 
	[PostingDate]						date					null,						 
	[ConsTranDate]						date					null,	
	[UnitOfMeasureID]					bigint				null,						 
	[PostedUnitOfMeasureID]			bigint				null,						 
	[FixedQuantity]					decimal(28, 3)		default 0,
	[FixedQuantityCapt]				decimal(28, 3)		default 0,
	[TotalQuantity]					decimal(28, 3)		default 0,
	[TotalQuantityCapt]				decimal(28, 3)		default 0,
	[CurrencyID]						bigint				null,						 
	[AmountZAR]							decimal(28, 2)		default 0,				 
	[AmountTrxCur]						decimal(28, 2)		default 0,				 
	[AmountObjCur]						decimal(28, 2)		default 0,				 
	[Narration]							nvarchar(1000)		null,						
	[MartLoadDate]						datetime				null,						
	[MartUpdateDate]					datetime				null,						
	[LoadDateTime]						datetime				default getdate(),	
) on [PRIMARY]																				 
go																								 
																								 
create unique index idx_consumablestran_unique_consumablestranid 
on [fact].[ConsumablesTran] ([ConsumablesTranID])

create nonclustered index ncix_consumablestran_documentnumber
on [fact].[ConsumablesTran] ([DocumentNumber])

create nonclustered index ncix_consumablestran_constrandate
on [fact].[ConsumablesTran] ([ConsTranDate])

create nonclustered index ncix_consumablestran_financialyear
on [fact].[ConsumablesTran] ([FinancialYear])

create nonclustered index ncix_consumablestran_financialperiod
on [fact].[ConsumablesTran] ([FinancialPeriod])

create nonclustered index ncix_consumablestran_companyid
on [fact].[ConsumablesTran] ([CompanyID])

create nonclustered index ncix_consumablestran_costcentreid
on [fact].[ConsumablesTran] ([CostCentreID])

create nonclustered index ncix_consumablestran_costelementid
on [fact].[ConsumablesTran] ([CostElementID])

create nonclustered index ncix_consumablestran_scenarioid
on [fact].[ConsumablesTran] ([ScenarioID])

create nonclustered index ncix_consumablestran_consumableitemid
on [fact].[ConsumablesTran] ([ConsumableItemID])



					--drop table if exists #Cons

					--select					 [C].[ConsumablesRowID]				
					--							,[C].[ControllingArea]					
					--							,[C].[DocumentNumber]					
					--							,[C].[MaterialNumber]					
					--							,[C].[PurchasingDocumentNumber]		
					--							,[C].[DepartmentID]						
					--							,[C].[CompanyID]							
					--							,[C].[BusinessUnitID]					
					--							,[C].[CostCentreID]						
					--							,[C].[CostElementID]					
					--							,[C].[CC_CE_ID]							
					--							,[C].[ScenarioID]						
					--							,[C].[ConsumableItemID]				
					--							,[C].[FinancialYear]					
					--							,[C].[FinancialPeriod]					
					--							,[C].[DocumentDate]						
					--							,[C].[PostingDate]						
					--							,[C].[ConsTranDate]						
					--							,[C].[UnitOfMeasureID]					
					--							,[C].[PostedUnitOfMeasureID]			
					--							,[C].[Quantity]	[FixedQuantity]					
					--							,[C].[Quantity]	[FixedQuantityCapt]				
					--							,[C].[Quantity]	[TotalQuantity]					
					--							,[C].[Quantity]	[TotalQuantityCapt]				
					--							,[C].[CurrencyID]						
					--							,[C].[AmountZAR]							
					--							,[C].[AmountTrxCur]						
					--							,[C].[AmountObjCur]						
					--							,[C].[Narration]							
					--							,[C].[MartLoadDate]						
					--							,[C].[MartUpdateDate]					
					--							,[C].[LoadDateTime]		
					--into						#Cons
					--from						[fact].[ConsumablesTran] (nolock) [C]


					--insert into	[fact].[ConsumablesTran] (
					--							[ConsumablesRowID],				
					--							[ControllingArea],					
					--							[DocumentNumber],					
					--							[MaterialNumber],					
					--							[PurchasingDocumentNumber],
					--							[DepartmentID],						
					--							[CompanyID],							
					--							[BusinessUnitID],					
					--							[CostCentreID],						
					--							[CostElementID],					
					--							[CC_CE_ID],							
					--							[ScenarioID],						
					--							[ConsumableItemID],				
					--							[FinancialYear],					
					--							[FinancialPeriod],				
					--							[DocumentDate],						
					--							[PostingDate],						
					--							[ConsTranDate],						
					--							[UnitOfMeasureID],					
					--							[PostedUnitOfMeasureID],			
					--							[FixedQuantity],					
					--							[FixedQuantityCapt],				
					--							[TotalQuantity],					
					--							[TotalQuantityCapt],				
					--							[CurrencyID],						
					--							[AmountZAR],							
					--							[AmountTrxCur],					
					--							[AmountObjCur],						
					--							[Narration],							
					--							[MartLoadDate],						
					--							[MartUpdateDate],					
					--							[LoadDateTime])		
					--select					[ConsumablesRowID],				
					--							[ControllingArea],					
					--							[DocumentNumber],					
					--							[MaterialNumber],					
					--							[PurchasingDocumentNumber],
					--							[DepartmentID],						
					--							[CompanyID],							
					--							[BusinessUnitID],					
					--							[CostCentreID],						
					--							[CostElementID],					
					--							[CC_CE_ID],							
					--							[ScenarioID],						
					--							[ConsumableItemID],				
					--							[FinancialYear],					
					--							[FinancialPeriod],				
					--							[DocumentDate],						
					--							[PostingDate],						
					--							[ConsTranDate],						
					--							[UnitOfMeasureID],					
					--							[PostedUnitOfMeasureID],			
					--							[FixedQuantity],					
					--							[FixedQuantityCapt],				
					--							[TotalQuantity],					
					--							[TotalQuantityCapt],				
					--							[CurrencyID],						
					--							[AmountZAR],							
					--							[AmountTrxCur],					
					--							[AmountObjCur],						
					--							[Narration],							
					--							[MartLoadDate],						
					--							[MartUpdateDate],					
					--							[LoadDateTime]
					--from						#Cons



