
set ansi_nulls on
go

set quoted_identifier on
go
--drop table if exists [staging].[Exxaro_Dispatch_Qualities]
create table [staging].[Exxaro_Dispatch_Qualities](
	[ExxaroDispatchQualitiesID]				bigint identity(1,1) primary key,
	[SourceTransactionID]						bigint				not null,
	[DestinationTransactionID]					bigint				null,
	[CargoMovementID]								bigint				null,
	[SalesOrderID]									bigint				null,
	[CargoMovementStartDate]					datetime				null,
	[CargoMovementEndDate]						datetime				null,
	[NWBPreliminaryDate]							datetime				null,
	[NWBConfirmedDate]							datetime				null,
	[OrderDate]										datetime				null,
	[SourceTransactionDate]						datetime				null,
	[DestinationTransactionDate]				datetime				null,
	[BU]												nvarchar(100)		null,
	[SalesOrg]										nvarchar(100)		null,
	[Customer]										nvarchar(255)		null,
	[CustomerNo]									nvarchar(100)		null,
	[CompanyID]										int					null,
	[Marketer]										nvarchar(255)		null,
	[Trader]											nvarchar(255)		null,
	[ProductName]									nvarchar(255)		null,
	[ProductAbbreviation]						nvarchar(100)		null,
	[NominalProductName]							nvarchar(255)		null,
	[NominalProductAbbreviation]				nvarchar(100)		null,
	[TransactionProductAbbreviation]			nvarchar(100)		null,
	[LegalContractID]								bigint				null,
	[LegalContractName]							nvarchar(255)		null,
	[ContractID]									bigint				null,
	[ContractName]									nvarchar(255)		null,
	[ContractNo]									nvarchar(100)		null,
	[ContractStatus]								nvarchar(100)		null,
	[ContractNetPrice]							decimal(18, 4)		null,
	[ContractProvisionalPrice]					decimal(18, 4)		null,
	[ContractCV]									decimal(18, 4)		null,
	[ContractTM]									decimal(18, 4)		null,
	[BudgetContractID]							bigint				null,
	[SalesOrderNo]									nvarchar(100)		null,
	[SalesOrderQuantity]							decimal(18, 4)		null,
	[SalesOrderDeliveredQuantity]				decimal(18, 4)		null,
	[SalesOrderTransportation]					nvarchar(100)		null,
	[SalesOrderUnit]								nvarchar(50)		null,
	[SalesOrderInvUnit]							nvarchar(50)		null,
	[LegalContractUnit]							nvarchar(50)		null,
	[NoDaysInOrderMonth]							int					null,
	[CargoMovementName]							nvarchar(255)		null,
	[CargoMovementType]							nvarchar(100)		null,
	[Route]											nvarchar(255)		null,
	[MovementTypeID]								int					null,
	[SourceStockpile]								nvarchar(100)		null,
	[DestinationStockpile]						nvarchar(100)		null,
	[FinalDestination]							nvarchar(255)		null,
	[Consignment]									nvarchar(100)		null,
	[ExxaroWeighbridgeTicketNo]				nvarchar(100)		null,
	[TruckRegNo]									nvarchar(50)		null,
	[Driver]											nvarchar(255)		null,
	[CargoMovementInvoiceTons]					decimal(18, 4)		null,
	[CargoMovementInvoiceDryTons]				decimal(18, 4)		null,
	[ConveyorCargoMovementInvoiceEnergy]	decimal(18, 4)		null,
	[SourceTransactionQuantity]				decimal(18, 4)		null,
	[SourceTransactionDryTons]					decimal(18, 4)		null,
	[SourceTransactionEnergy]					decimal(18, 4)		null,
	[DestinationTransactionQuantity]			decimal(18, 4)		null,
	[DestinationTransactionDryTons]			decimal(18, 4)		null,
	[DestinationTransactionEnergy]			decimal(18, 4)		null,
	[TransferTons]									decimal(18, 4)		null,
	[TransferEnergy]								decimal(18, 4)		null,
	[TransactionCaloricValue]					decimal(18, 4)		null,
	[TransactionTotalMoisture]					decimal(18, 4)		null,
	[CMInvoiceGroupReference]					nvarchar(100)		null,
	[TFRAccNo]										nvarchar(100)		null,
	[RBCTAccNo]										nvarchar(100)		null,
	[ReasonCodeID]									int					null,
	[ReasonGroup]									nvarchar(100)		null,
	[ReasonSubgroup]								nvarchar(100)		null,
	[ReasonCode]									nvarchar(100)		null,
	[MarketSegmentation]							nvarchar(100)		null,
	[IsDomestic]									bit					null,
	[DispatchDateModified]						datetime				null,
	[DispatchLakeBatchID]						bigint				null,
	[DispatchProcessTypeID]						int					null,
	[DispatchLoadedDateTime]					datetime				null,
	[SampleDetailsID]								bigint				null,
	[TransactionSampleID]						bigint				null,
	[QualityCargoMovementName]					nvarchar(255)		null,
	[ContractReference]							nvarchar(255)		null,
	[DataPlan]										nvarchar(100)		null,
	[TransactionSampleCategory]				nvarchar(100)		null,
	[Units]											nvarchar(50)		null,
	[ContractTarget]								decimal(18, 4)		null,
	[Reject]											decimal(18, 4)		null,
	[RejectMax]										decimal(18, 4)		null,
	[MinValue]										decimal(18, 4)		null,
	[MaxValue]										decimal(18, 4)		null,
	[OperationalMinValue]						decimal(18, 4)		null,
	[OperationalMaxValue]						decimal(18, 4)		null,
	[Abbreviation]									nvarchar(150)		null,
	[ActualValue]									decimal(18, 4)		null,
	[QualityDateModified]						datetime				null,
	[QualityLakeBatchID]							bigint				null,
	[QualityProcessTypeID]						int					null,
	[QualityLoadedDateTime]						datetime				null,
) on [PRIMARY]
go

create unique index idx_exxaro_dispatch_qualities_unique_exxarodispatchqualitiesid
on [staging].[Exxaro_Dispatch_Qualities] ([ExxaroDispatchQualitiesID])

create nonclustered index ncidx_exxaro_dispatch_qualities_sourcetransactionid
on [staging].[Exxaro_Dispatch_Qualities] ([SourceTransactionID])

create unique index idx_exxaro_dispatch_qualities_unique_customer
on [staging].[Exxaro_Dispatch_Qualities] ([Customer])

create unique index idx_exxaro_dispatch_qualities_unique_destinationtransactionid
on [staging].[Exxaro_Dispatch_Qualities] ([DestinationTransactionID])

create unique index idx_exxaro_dispatch_qualities_unique_sourcetransactiondate
on [staging].[Exxaro_Dispatch_Qualities] ([SourceTransactionDate])

create unique index idx_exxaro_dispatch_qualities_unique_destinationtransactiondate
on [staging].[Exxaro_Dispatch_Qualities] ([DestinationTransactionDate])	

create unique index idx_exxaro_dispatch_qualities_unique_bu
on [staging].[Exxaro_Dispatch_Qualities] ([BU])									












