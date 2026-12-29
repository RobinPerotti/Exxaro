set ansi_nulls on
go

set quoted_identifier on
go

create table  [fact].[DieselTran](
					[DieselTranID]													bigint identity(1,1) primary key,
					[SK_FactTransaction]                    bigint					not null,
					[BK_TransactionID]                      bigint					not null,
					[BK_JournalID]                          bigint					not null,
					[SK_DimAsset]                           bigint					not null,
					[SK_DimController]                      bigint					not null,
					[SK_DimCostCode]                        bigint					not null,
					[SK_DimFleetOwner]                      bigint					not null,
					[SK_DimLocation]                        bigint					not null,
					[SK_DimManufacturer]                    bigint					not null,
					[SK_DimMeter]                           bigint					not null,
					[SK_DimPersonnel]                       bigint					not null,
					[SK_DimProduct]                         bigint					not null,
					[SK_DimTank]                            bigint					not null,
					[SK_DimRebate]                          bigint					not null,
					[SK_DimBusinessUnit]                    bigint					not null,
					[SK_TransactionStartDateTimeUtc]        bigint					not null,
					[SK_TransactionStartDateTimeLocal]      bigint					not null,
					[SK_TransactionEndDateTimeUtc]          bigint					not null,
					[SK_TransactionEndDateTimeLocal]        bigint					not null,
					[TransactionNumber]                     bigint					not null,
					[PersonnelCardNumber]                   nvarchar(10)		null,
					[PersonnelPanNumber]                    nvarchar(20)		null,
					[AssetPanNumber]                        nvarchar(20)		null,
					[TransactionPersonnelCardNumber]        nvarchar(10)		null,
					[TransactionPersonnelPanNumber]         nvarchar(20)		null,
					[TransactionGroupID]                    bigint					not null,
					[DispenseTransactionID]                 bigint					not null,
					[ReceiptTransactionID]                  bigint					not null,
					[RevisedTransactionID]                  bigint					not null,
					[RevisionNumber]                        bigint					not null,
					[TransactionCreationMethod]             bigint					not null,
					[TransactionType]                       bigint					not null,
					[Assigned]                              bit							null,
					[TransactionStatus]                     bigint					not null,
					[RecordType]                            decimal(28,2)		default 0,
					[CardType]                              decimal(28,2)		default 0,
					[GrossVolume]                           decimal(28,2)		default 0,
					[NetVolume]                             decimal(28,2)		default 0,
					[Temperature]                           decimal(28,2)		default 0,
					[Density]                               decimal(28,2)		default 0,
					[UnitPrice]                             decimal(28,2)		default 0,
					[ReceiptVolume]                         decimal(28,2)		default 0,
					[DispenseVolume]                        decimal(28,2)		default 0,
					[FillingVolume]                         decimal(28,2)		default 0,
					[DieselPrice(R)]                        decimal(28,2)		default 0,
					[Amount]                                decimal(28,2)		default 0,
					[Quantity]                              decimal(28,2)		default 0,
					[UnitCost]                              decimal(28,2)		default 0,
					[TotalCost]                             decimal(28,2)		default 0,
					[Rebate]                                decimal(28,2)		default 0,
					[OdometerReadingInKilometers]           decimal(28,2)		default 0,
					[PreviousOdometerReadingInKilometers]   decimal(28,2)		default 0,
					[OdometerReadingInHours]                decimal(28,2)		default 0,
					[PreviousOdometerReadingInHours]        decimal(28,2)		default 0,
					[OdometerStandingMinutes]               decimal(28,2)		default 0,
					[GrossTotalizer]                        decimal(28,2)		default 0,
					[NetTotalizer]                          decimal(28,2)		default 0,
					[PreviousGrossTotalizer]                decimal(28,2)		default 0,
					[PreviousNetTotalizer]                  decimal(28,2)		default 0,
					[OverfillStatus]                        nvarchar(255)		null,
					[HourHasOverfill]                       bit							null,
					[HourOverfillAmount]                    decimal(28,2)		default 0,
					[LoadDate]															datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_dieseltran_unique_dieseltranid
on [fact].[DieselTran] ([DieselTranID])

create nonclustered index incx_dieseltran_sk_facttransaction                            
on [fact].[DieselTran] ([SK_FactTransaction]) 

create nonclustered index incx_dieseltran_bk_transactionid                  
on [fact].[DieselTran] ([BK_TransactionID]) 