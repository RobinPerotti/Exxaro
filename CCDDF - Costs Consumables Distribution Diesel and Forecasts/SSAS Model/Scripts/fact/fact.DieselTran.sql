set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[DieselTran]
create table [fact].[DieselTran](
	[DieselTranID]						bigint identity(1,1) primary key,
	[SourceTransactionID]			bigint				null,
	[TranDate]							datetime				null,
	[TrxStartDate]						datetime				null,
	[TrxEndDate]						datetime				null,
	[GroupStart]						datetime				null,
	[GroupEnd]							datetime				null,
	[FinancialYear]					int					null,
	[Year]								int					null,
	[FinancialPeriod]					int					null,
	[Month]								int					null,
	[PeriodRef]							int					null,
	[CompanyID]							bigint				null,
	[BusinessUnitID]					bigint				null,
	[TransactionTypeID]				bigint				null,
	[LocationID]						bigint				null,
	[CostCentreID]						bigint				null,
	[CostElementID]					bigint				null,
	[CC_CE_ID]							bigint				null,
	[ScenarioID]						bigint				null,
	[AssetTypeID]						bigint				null,
	[AssetFunctionID]					bigint				null,
	[AssetDescription]				nvarchar(255)		null,
	[AssetTag]							nvarchar(50)		null,
	[AssetFleetOwner]					nvarchar(100)		null,
	[FleetOwnerType]					nvarchar(50)		null,
	[BowserCode]						nvarchar(100)		null,
	[BowserRegistrationNumber]		nvarchar(100)		null,
	[Manufacturer]						nvarchar(100)		null,
	[Controller]						nvarchar(100)		null,
	[Model]								nvarchar(100)		null,
	[Operator]							nvarchar(100)		null,
	[PersonnelType]					nvarchar(50)		null,
	[RegistrationNumber]				nvarchar(50)		null,
	[UserTag]							nvarchar(50)		null,	
	[TransactionCount]				int					null,
	[UnitOfMeasureID]					bigint				null,
	[StartOdometer]					decimal(18, 2)		default 0,
	[EndOdometer]						decimal(18, 2)		default 0,
	[KilometersTravelled]			decimal(18, 2)		default 0,
	[HoursOperated]					decimal(18, 2)		default 0,
	[ReceiptVolume]					decimal(18, 2)		default 0,
	[DispenseVolume]					decimal(18, 2)		default 0,
	[FillingVolume]					decimal(18, 2)		default 0,
	[Litres]								decimal(18, 2)		default 0,
	[DieselBurnRatePerHr]			decimal(18, 3)		default 0,
	[FuelEfficiencyPerHr]			decimal(18, 3)		default 0,
	[DieselPrice]						decimal(18, 2)		default 0,
	[DieselTotal]						decimal(18, 2)		default 0,
	[LoadDateTime]						datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_dieseltran_unique_dieseltranid 
on [fact].[DieselTran] ([DieselTranID])

create nonclustered index incx_dieseltran_sourcetransactionid
on [fact].[DieselTran] ([SourceTransactionID])

create nonclustered index incx_dieseltran_companyid
on [fact].[DieselTran] ([CompanyID])												

create nonclustered index incx_dieseltran_businessunitid	
on [fact].[DieselTran] ([BusinessUnitID])						

create nonclustered index incx_dieseltran_trandate	
on [fact].[DieselTran] ([TranDate])			

create nonclustered index incx_dieseltran_trxstartdate
on [fact].[DieselTran] ([TrxStartDate])

create nonclustered index incx_dieseltran_trxenddate
on [fact].[DieselTran] ([TrxEndDate])

create nonclustered index incx_dieseltran_year
on [fact].[DieselTran] ([Year])	
						
create nonclustered index incx_dieseltran_month
on [fact].[DieselTran] ([Month])	
						
create nonclustered index incx_dieseltran_cc_ce_id	
on [fact].[DieselTran] ([CC_CE_ID])					

create nonclustered index incx_dieseltran_costcentreid
on [fact].[DieselTran] ([CostCentreID])				

create nonclustered index incx_dieseltran_costelementid
on [fact].[DieselTran] ([CostElementID])

create nonclustered index incx_dieseltran_assetfleetowner
on [fact].[DieselTran] ([AssetFleetOwner])			

create nonclustered index incx_dieseltran_fleetownertype	
on [fact].[DieselTran] ([FleetOwnerType])			

create nonclustered index incx_dieseltran_assettypeid
on [fact].[DieselTran] ([AssetTypeID])					

create nonclustered index incx_dieseltran_assetdescription	
on [fact].[DieselTran] ([AssetDescription])		

create nonclustered index incx_dieseltran_assettag	
on [fact].[DieselTran] ([AssetTag])					

create nonclustered index incx_dieseltran_locationid		
on [fact].[DieselTran] ([LocationID])					

create nonclustered index incx_dieseltran_assetfunctionid	
on [fact].[DieselTran] ([AssetFunctionID])			

create nonclustered index incx_dieseltran_registrationnumber
on [fact].[DieselTran] ([RegistrationNumber])		

create nonclustered index incx_dieseltran_manufacturer
on [fact].[DieselTran] ([Manufacturer])				

create nonclustered index incx_dieseltran_controller	
on [fact].[DieselTran] ([Controller])				

create nonclustered index incx_dieseltran_model		
on [fact].[DieselTran] ([Model])						

create nonclustered index incx_dieseltran_unitofmeasureid
on [fact].[DieselTran] ([UnitOfMeasureID])						

create nonclustered index incx_dieseltran_operator	
on [fact].[DieselTran] ([Operator])					

create nonclustered index incx_dieseltran_personneltype
on [fact].[DieselTran] ([PersonnelType])			

create nonclustered index incx_dieseltran_usertag							
on [fact].[DieselTran] ([UserTag])





    

--insert into		[fact].[DieselTran](
--						 [TransactionID]					
--						,[CompanyID]							
--						,[CompanyCode]						
--						,[Company]							
--						,[BusinessUnitID]					
--						,[BusinessUnitCode]				
--						,[BusinessUnit]						
--						,[DieselTranDate]					
--						,[TransactionStartDatetime]		
--						,[TransactionEndDatetime]		
--						,[Year]								
--						,[YearTxt]							
--						,[Month]								
--						,[MonthTxt]							
--						,[CC_CE_ID]							
--						,[CostCentre]						
--						,[CostElement]						
--						,[AssetFleetOwner]					
--						,[FleetOwnerType]					
--						,[AssetType]							
--						,[AssetDescription]				
--						,[AssetTag]							
--						,[Location]							
--						,[AssetFunction]					
--						,[RegistrationNumber]				
--						,[Manufacturer]						
--						,[Controller]						
--						,[Model]								
--						,[UnitOfMeasureID]					
--						,[UnitOfMeasure]					
--						,[Operator]							
--						,[PersonnelType]					
--						,[UserTag]							
--						,[DieselPrice(R)]					
--						,[StartOdometer]					
--						,[EndOdometer]						
--						,[KilometersTravelled]			
--						,[HoursOperated]					
--						,[ReceiptVolume]					
--						,[DispenseVolume]					
--						,[FillingVolume]					
--						,[DieselBurnRatePerKm(l/km)]	
--						,[FuelEfficiency(km/l)]			
--						,[DieselBurnRate(L/hr)]			
--						,[FuelEfficiency(hr/L)]			
--						,[Total(R)]							
--						,[Litres]								
--						,[LoadDate])
--select				 D.[TransactionID]					
--						,Co.[CompanyID]							
--						,Co.[CompanyCode]						
--						,Co.[Company]							
--						,Bu.[BusinessUnitID]					
--						,Bu.[BusinessUnit] [BusinessUnitCode]				
--						,Bu.[BusinessUnitName] [BusinessUnit]						
--						,D.[Date] [DieselTranDate]					
--						,D.[TransactionStartDatetime]		
--						,D.[TransactionEndDatetime]		
--						,D.[Year]								
--						,D.[YearTxt]							
--						,D.[Month]								
--						,D.[MonthTxt]							
--						,D.[CC_CE_ID]							
--						,D.[Cost Code] [CostCentre]
--						,'0000406105' [CostElement]
--						,D.[Asset Fleet Owner]				[AssetFleetOwner]				
--						,D.[FleetOwnerType]					[FleetOwnerType]					
--						,D.[AssetType]						[AssetType]						
--						,D.[AssetDescription]				[AssetDescription]				
--						,D.[AssetTag]							[AssetTag]							
--						,D.[Location]							[Location]							
--						,D.[AssetFunction]					[AssetFunction]					
--						,D.[RegistrationNumber]			[RegistrationNumber]			
--						,D.[Manufacturer]					[Manufacturer]					
--						,D.[Controller]						[Controller]						
--						,D.[Model]								[Model]								
--						,U.[UnitOfMeasureID]						
--						,D.[Unit of Measure]
--						,D.[Operator]
--						,D.[PersonnelType]
--						,D.[User Tag]
--						,D.[DieselPrice(R)]
--						,D.[StartOdometer]
--						,D.[EndOdometer]
--						,D.[KilometersTravelled]
--						,D.[HoursOperated]
--						,D.[ReceiptVolume]
--						,D.[DispenseVolume]
--						,D.[FillingVolume]
--						,D.[DieselBurnRatePerKm(l/km)]
--						,D.[FuelEfficiency(km/l)]
--						,D.[Diesel Burn Rate (L/hr)]
--						,D.[Fuel Efficiency (hr/L)]
--						,D.[Total(R)]
--						,D.[Litres]
--						,getdate() [LoadDate]
--from					[fact].[Diesel] (nolock) D
--left outer join	(select [BusinessUnitText], [GlobalText] from [dim].[DimensionMap] (nolock)  where FieldName = 'BusinessUnit') DM
--	on					D.BusinessUnit = DM.BusinessUnitText
--left outer join	dim.BusinessUnit (nolock) Bu
--	on					DM.GlobalText = Bu.[BusinessUnitName]
--left outer join	dim.Company (nolock) Co
--	on					Bu.CompanyCode = Co.CompanyCode
--left outer join	dim.UnitOfMeasure (nolock) U
--	on					D.[Unit of Measure] = U.UnitOfMeasure
			
					
----53103

					
				
--select distinct [Unit of Measure], U.UnitOfMeasure
--from           [fact].[Diesel] (nolock) D
--left outer join	dim.UnitOfMeasure (nolock) U
--	on					D.[Unit of Measure] = U.UnitOfMeasure
--where U.UnitOfMeasure is null				