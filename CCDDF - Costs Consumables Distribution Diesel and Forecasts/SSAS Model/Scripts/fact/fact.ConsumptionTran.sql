set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[ConsumptionTran]
create table [fact].[ConsumptionTran](
		 [ConsumptionTranID]		   bigint identity(1,1) primary key,
		 [Name]						   nvarchar(50)		 null,
		 [DocumentNumber]			   nvarchar(20)		 null,
		 [DocumentDate]				   datetime			 null,
		 [PostingDate]				   datetime			 null,
		 [PurchasingDocumentNumber]	   nvarchar(20)		 null,
		 [ControllingArea]			   nvarchar(20)		 null,
		 [CurrencyID]				   bigint			 null,
		 [UnitOfMeasureID]			   bigint			 null,
		 [PostedUnitOfMeasureID]	   bigint			 null,
		 [CompanyID]				   bigint			 null,
		 [BusinessUnitID]			   bigint			 null,
		 [DepartmentID]				   bigint			 null,
		 [CostCentreID]				   bigint			 null,
		 [CostElementID]			   bigint			 null,
		 [CC_CE_ID]					   bigint			 null,
		 [ConsumableItemID]			   bigint			 null,
		 [MaterialNumber]			   nvarchar(20)		 null,
		 [Amount]					   decimal(28, 2)	 default 0,
		 [Quantity]					   decimal(28, 3)	 default 0,
		 [MartLoadDate]				   datetime			 default getdate(),
		 [MartUpdateDate]			   datetime			 default getdate(),
		 [LoadDate]					   datetime			 default getdate()
) on [PRIMARY]
go

create unique index idx_consumptiontran_unique_consumptiontranid 
on [fact].[ConsumptionTran] ([ConsumptionTranID])

create nonclustered index incx_consumptiontran_documentnumber
on [fact].[ConsumptionTran] ([DocumentNumber])  

create nonclustered index incx_consumptiontran_documentdate
on [fact].[ConsumptionTran] ([DocumentDate]) 

create nonclustered index incx_consumptiontran_postingdate
on [fact].[ConsumptionTran] ([PostingDate]) 

create nonclustered index incx_consumptiontran_purchasingdocumentnumber
on [fact].[ConsumptionTran] ([PurchasingDocumentNumber]) 

create nonclustered index incx_consumptiontran_controllingarea
on [fact].[ConsumptionTran] ([ControllingArea]) 


