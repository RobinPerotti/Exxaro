set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[ConsumablesTran]
create table [fact].[ConsumablesTran](
			[ConsumablesTranID]				bigint identity(1,1) primary key,
			[Name]								nvarchar(50)	null,
			[DocumentNumber]					nvarchar(20)	null,
			[CurrencyID]						bigint			null,
			[UnitOfMeasureID]					bigint			null,
			[PostedUnitOfMeasureID]			bigint			null,
			[ControllingArea]					nvarchar(4)		null,
			[CompanyID]							bigint			null,
			[BusinessUnitID]					bigint			null,
			[DepartmentID]						bigint			null,
			[CostCentreID]						bigint			null,
			[CostElementID]					bigint			null,
			[CC_CE_ID]							bigint			null,
			[ScenarioID]						bigint			null,
			[ConsumableItemID]				bigint			null,
			[MaterialNumber]					nvarchar(20)	null,
			[PurchasingDocumentNumber]		nvarchar(10)	null,
			[FinancialYear]					int				null,
			[FinancialPeriod]					int				null,
			[TranDate]							datetime			null,
			[DocumentDate]						date				null,
			[PostingDate]						date				null,
			[Amount]								decimal(28,2)	default 0,
			[TotalQuantity]					decimal(28,2)	default 0,
			[MartLoadDate]						datetime			null,
			[MartUpdateDate]					datetime			null,
			[LoadDateTime]						datetime			default getdate()
			) on [PRIMARY]
go

create unique index idx_consumablestran_unique_consumablestranid 
on [fact].[ConsumablesTran] ([ConsumablesTranID])

create nonclustered index incx_consumablestran_documentnumber
on [fact].[ConsumablesTran] ([DocumentNumber])  

create nonclustered index incx_consumablestran_trandate
on [fact].[ConsumablesTran] ([TranDate]) 

create nonclustered index incx_consumablestran_documentdate
on [fact].[ConsumablesTran] ([DocumentDate]) 

create nonclustered index incx_consumablestran_postingdate
on [fact].[ConsumablesTran] ([PostingDate]) 

create nonclustered index incx_consumablestran_purchasingdocumentnumber
on [fact].[ConsumablesTran] ([PurchasingDocumentNumber]) 

create nonclustered index incx_consumptiontran_controllingarea
on [fact].[ConsumablesTran] ([ControllingArea]) 

create nonclustered index incx_consumptiontran_companyid
on [fact].[ConsumablesTran] ([CompanyID])

create nonclustered index incx_consumptiontran_businessunitid
on [fact].[ConsumablesTran] ([BusinessUnitID])

create nonclustered index incx_consumptiontran_costcentreid
on [fact].[ConsumablesTran] ([CostCentreID])

create nonclustered index incx_consumptiontran_costelementid
on [fact].[ConsumablesTran] ([CostElementID])

create nonclustered index incx_consumptiontran_cc_ce_id
on [fact].[ConsumablesTran] ([CC_CE_ID])

create nonclustered index incx_consumptiontran_consumableitemid
on [fact].[ConsumablesTran] ([ConsumableItemID])


--select		[Name], DocumentNumber, CurrencyID, UnitOfMeasureID, PostedUnitOfMeasureID, ControllingArea, CompanyID, BusinessUnitID, DepartmentID, CostCentreID, CostElementID, CC_CE_ID, ScenarioID, ConsumableItemID, MaterialNumber, 
--            PurchasingDocumentNumber, [Year] [FinancialYear], [Month] [FinancialPeriod], cast(DocumentDate as datetime) [TranDate], DocumentDate, PostingDate, Amount, TotalQuantity, MartLoadDate, MartUpdateDate, LoadDate LoadDateTime
--into			#Cons
--from			fact.ConsumablesTran WITH (nolock)

--insert into	fact.ConsumablesTran
--				([Name], DocumentNumber, CurrencyID, UnitOfMeasureID, PostedUnitOfMeasureID, ControllingArea, CompanyID, BusinessUnitID, DepartmentID, CostCentreID, CostElementID, CC_CE_ID, ScenarioID, ConsumableItemID, MaterialNumber, 
--            PurchasingDocumentNumber, [FinancialYear], [FinancialPeriod], [TranDate], DocumentDate, PostingDate, Amount, TotalQuantity, MartLoadDate, MartUpdateDate, LoadDateTime)
--select		[Name], DocumentNumber, CurrencyID, UnitOfMeasureID, PostedUnitOfMeasureID, ControllingArea, CompanyID, BusinessUnitID, DepartmentID, CostCentreID, CostElementID, CC_CE_ID, ScenarioID, ConsumableItemID, MaterialNumber, 
--            PurchasingDocumentNumber, [FinancialYear], [FinancialPeriod], [TranDate], DocumentDate, PostingDate, Amount, TotalQuantity, MartLoadDate, MartUpdateDate, LoadDateTime
--from			#Cons