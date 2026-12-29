set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Meter](
					[MeterID]										bigint identity(1,1) primary key,
					[SK_DimMeter]								bigint					not null,
					[BK_MeterId]								bigint					null,
					[SK_DimBusinessUnit]				bigint					not null,
					[OMeterID]									bigint					null,
					[Code]											nvarchar(255)		NULL,
					[MeterNumber]								bigint					null,
					[MeterType]									bigint					null,
					[MeterSubType]							bigint					null,
					[TotalizerRollover]					float						null,
					[DispenseTankId]						bigint					null,
					[ReceiptTankId]							bigint					null,
					[ControllerId]							bigint					null,
					[UnitOfMeasure]							bigint					null,
					[PulsesPerUnit]							float						null,
					[QuantityDecimalPoint]			bigint					null,
					[MaximumQuantity]						float						null,
					[MaximumFillingTime]				bigint					null,
					[CurrentGrossTotalizer]			float						null,
					[CurrentNetTotalizer]				float						null,
					[BUID]											varbinary(32)		null,
					[BU]												nvarchar(100)		null,
					[StartDate]									datetime				null,
					[EndDate]										datetime				null,
					[IsCurrent]									bit							null,
					[LoadDate]									datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_meter_unique_meterid
on [dim].[Meter] ([MeterID])

create nonclustered index incx_meter_sk_dimmeter                                 
on [dim].[Meter] ([SK_DimMeter]) 

create nonclustered index incx_meter_bk_meterid
on [dim].[Meter] ([BK_MeterId])

create nonclustered index incx_meter_sk_dimbusinessunit                              
on [dim].[Meter] ([SK_DimBusinessUnit])




