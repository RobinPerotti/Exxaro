set ansi_nulls on
go

set quoted_identifier on
go

create table  [dim].[Tank](
					[TankID]													bigint identity(1,1) primary key,
					[SK_DimTank]											bigint					not null,
					[BK_TankId]												bigint					not null,
					[SK_DimBusinessUnit]							bigint					not null,
					[Name]														nvarchar(100)		null,
					[Code]														nvarchar(100)		null,
					[ShellCapacity]										decimal(28,2)		default 0,
					[WorkingCapacity]									decimal(28,2)		default 0,
					[Depth]														decimal(28,2)		default 0,
					[ProductId]												bigint					null,
					[LocationId]											bigint					null,
					[PortId]													bigint					null,
					[PhoneNumberId]										bigint					null,
					[Address]													nvarchar(100)	null,
					[InterfaceAddress]								nvarchar(100)	null,
					[ProtocolDeviceId]								bigint					null,
					[IsConsignmentStock]							bit							null,
					[TankType]												bigint					null,
					[AssetId]													bigint					null,
					[DeviationPercentage]							decimal(28,2)		default 0,
					[ConsumptionRate]									decimal(28,2)		default 0,
					[TankShape]												bigint					null,
					[SetPointLevelLowLow]							decimal(28,2)		default 0,
					[SetPointLevelLow]								decimal(28,2)		default 0,
					[SetPointLevelHighHigh]						decimal(28,2)		default 0,
					[SetPointLevelHigh]								decimal(28,2)		default 0,
					[SetPointLevelCutoff]							decimal(28,2)		default 0,
					[SetPointLevelGeneral]						decimal(28,2)		default 0,
					[SetPointLevelReorder]						decimal(28,2)		default 0,
					[SetPointLevelGaugeHigh]					decimal(28,2)		default 0,
					[SetPointLevelGaugeLow]						decimal(28,2)		default 0,
					[TankLevelNumberOfRecordsToKeep]  bigint					null,
					[TankLevelNumberOfMonthsToKeep]   bigint					null,
					[MinMinutesBetweenSavedDips]      bigint					null,
					[BUID]														bigint					null,
					[BU]															nvarchar(100)		null,
					[StartDate]												datetime				null,
					[EndDate]													datetime				null,
					[IsCurrent]												bit							null,
					[LoadDate]												datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_tank_unique_tankid
on [dim].[Tank] ([TankID])

create nonclustered index incx_tank_sk_dimtank                              
on [dim].[Tank] ([SK_DimTank]) 

create nonclustered index incx_tank_tank_id                    
on [dim].[Tank] ([BK_TankId]) 


