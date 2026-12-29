set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[ForecastRawData]
create table [staging].[ForecastRawData]	(
				[ForecastRawDataID]	bigint identity(1,1) primary key,
				[Scenario]				nvarchar(20)	null,
				[FinancialYear]		int				null,
				[FinancialPeriod]		int				null,
				[MonthShort]			nvarchar(3)		null,
				[Version]				nvarchar(15)	null,
				[CompanyCode]			nvarchar(20)	null,
				[BusinessUnitCode]	nvarchar(20)	null,
				[CostCentreCode]		nvarchar(20)	null,
				[CostElementCode]		nvarchar(20)	null,
				[ForecastNumber]		int				null,
				[ForecastMonthNo]		int				null,
				[ForecastMonthName]	nvarchar(20)	null,
				[CurrencyCode]			nvarchar(20)	null,
				[ForecastDate]			datetime			null,
				[Amount]					decimal(28, 2) default 0,
				[Type]					nvarchar(20)	null,
				[LoadDateTime]			datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_forecastrawdata_unique_forecastrawdataid
on [staging].[ForecastRawData] ([ForecastRawDataID])

create nonclustered index ncidx_forecastrawdata_financialyear
on [staging].[ForecastRawData] ([FinancialYear])

create nonclustered index ncidx_forecastrawdata_financialperiod
on [staging].[ForecastRawData] ([FinancialPeriod])

create nonclustered index ncidx_forecastrawdata_costcentrecode
on [staging].[ForecastRawData] ([CostCentreCode])

create nonclustered index ncidx_forecastrawdata_costelementcode
on [staging].[ForecastRawData] ([CostElementCode])

create nonclustered index ncidx_forecastrawdata_forecastdate
on [staging].[ForecastRawData] ([ForecastDate])


		select	[Scenario],				
					[FinancialYear],		
					[FinancialPeriod],		
					[MonthShort],			
					[Version],				
					[CompanyCode],			
					[BusinessUnitCode],	
					[CostCentreCode],		
					[CostElementCode],		
					[Fcst_Number],		
					[Fcst_Month_Number],		
					[Fcst_Month_Name],	
					[CurrencyCode],			
					dateadd(day,14,[ForecastDate]) [ForecastDate],
					[Amount],					
					[Type],					
					[LoadDateTime]	
		into		#F
		from		[staging].[ForecastRawData] (nolock)


		insert into [staging].[ForecastRawData] (
						[Scenario],				
						[FinancialYear],		
						[FinancialPeriod],		
						[MonthShort],			
						[Version],				
						[CompanyCode],			
						[BusinessUnitCode],	
						[CostCentreCode],		
						[CostElementCode],		
						[ForecastNumber],		
						[ForecastMonthNo],		
						[ForecastMonthName],	
						[CurrencyCode],			
						[ForecastDate],			
						[Amount],					
						[Type],					
						[LoadDateTime])
		select		[Scenario],				
						[FinancialYear],		
						[FinancialPeriod],		
						[MonthShort],			
						[Version],				
						[CompanyCode],			
						[BusinessUnitCode],	
						[CostCentreCode],		
						[CostElementCode],		
						[Fcst_Number],		
						[Fcst_Month_Number],		
						[Fcst_Month_Name],	
						[CurrencyCode],			
						[ForecastDate],
						[Amount],					
						[Type],					
						getdate() [LoadDateTime]
		from			#F