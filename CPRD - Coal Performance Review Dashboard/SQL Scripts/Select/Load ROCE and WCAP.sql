				declare	@ROCEKPI				nvarchar(255)		=		'Report Value ROCE Core'
				declare	@ScenarioB			nvarchar(10)		=		'Budget'
				declare	@ScenarioA			nvarchar(10)		=		'Actual'
				declare	@ScenarioSub		nvarchar(10)		=		'Budget2024'
				declare	@ExcelRowNo			int					=		23		
				declare	@FinancialYear		int					=		2024	
				declare	@FinancialYearTxt	nvarchar(4)			=		'2024'
				declare	@PeriodRef			int					=		202400
				declare	@SourceFile			nvarchar(1000)		=		'07 Performance overview ROCE and WC July 2026'
				declare	@SourceURL			nvarchar(1000)		=		'https://exxaro.sharepoint.com/:f:/s/FinancialData/IgC5Uh_8BEalR40wbhO0SDZpAQ3417xVglfl382oYXjDHwU?e=XZhh2P'
				declare	@Worksheet			nvarchar(1000)		=		'ROCE Target'

		--		-- 2024 ROCE Budgets
		--		drop table if exists #2024
				
		--		select	[ROCERawDataID],
		--					[ExcelRowNumber],
		--					[KPI]																								[KPI],
		--					@FinancialYear																					[FinancialYear],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 3
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 4
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 5
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 6
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 7
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 8
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 9
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 10
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 11
		--						  else 12 end																				[FinancialPeriod],
		--					@ScenarioB																						[Scenario],
		--					@ScenarioSub																					[ScenarioSub],
		--					@PeriodRef																						[PeriodRef],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'January'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'February'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'March'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'April'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'May'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'June'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'July'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'August'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'September'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'October'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'November'
		--						  else 'December' end																	[Month_Name],
		--					replace(ActualTC,@FinancialYearTxt,'')													[Month_Short],
		--					@FinancialYearTxt																				[YearTxt],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then '01'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then '02'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then '03'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then '04'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then '05'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then '06'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then '07'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then '08'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then '09'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then '10'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then '11'
		--						  else '12' end																			[MonthNoTxt],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 3
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 3
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 3
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 4
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 4
		--						  else 4 end																				[QuarterNo],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 2
		--						  else 2 end																				[SixMonthNo],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then cast(concat(@FinancialYearTxt,'-01-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then cast(concat(@FinancialYearTxt,'-02-28') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then cast(concat(@FinancialYearTxt,'-03-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then cast(concat(@FinancialYearTxt,'-04-30') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then cast(concat(@FinancialYearTxt,'-05-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then cast(concat(@FinancialYearTxt,'-06-30') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then cast(concat(@FinancialYearTxt,'-07-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then cast(concat(@FinancialYearTxt,'-08-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then cast(concat(@FinancialYearTxt,'-09-30') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then cast(concat(@FinancialYearTxt,'-10-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then cast(concat(@FinancialYearTxt,'-11-30') as date)
		--						  else cast(concat(@FinancialYearTxt,'-12-31') as date) end					[TransactionDate],
		--					cast(Actual as decimal(28,2)) 															[Amount],
		--					abs(cast(Actual as decimal(28,2)))														[Amount_Absolute],
		--					cast(Actual as decimal(28,2))																[Percentage],
		--					0																									[Days],
		--					@SourceFile																						[SourceFile],
		--					@SourceURL																						[SourceURL],
		--					@Worksheet																						[Worksheet],
		--					getdate()																						[LoadDate]
		--		into		#2024
		--		from		(select	[ROCERawDataID], [ExcelRowNumber], [KPI], 
		--								replace([Jan2024],'%','') [Jan2024], replace([Feb2024],'%','') [Feb2024], replace([Mar2024],'%','') [Mar2024], 
		--								replace([Apr2024],'%','') [Apr2024], replace([May2024],'%','') [May2024], replace([Jun2024],'%','') [Jun2024],
		--								replace([Jul2024],'%','') [Jul2024], replace([Aug2024],'%','') [Aug2024], replace([Sep2024],'%','') [Sep2024], 
		--								replace([Oct2024],'%','') [Oct2024], replace([Nov2024],'%','') [Nov2024], replace([Dec2024],'%','') [Dec2024]
		--					 from		[staging].[ROCERawData] (nolock) R
		--					 where	[KPI]		=	'Report Value ROCE Core') ROCE
		--					 unpivot	
		--					 ( Actual FOR [ActualTC] in (
		--								 [Jan2024]
		--								,[Feb2024]
		--								,[Mar2024]
		--								,[Apr2024]
		--								,[May2024]
		--								,[Jun2024]
		--								,[Jul2024]
		--								,[Aug2024]
		--								,[Sep2024]
		--								,[Oct2024]
		--								,[Nov2024]
		--								,[Dec2024])) AS ROCE

		--								update	#2024
		--								set		PeriodRef = PeriodRef + FinancialPeriod


		--		-- 2025 ROCE Budgets
		--		drop table if exists #2025
				
		--		set		@FinancialYear			=	2025		
		--		set		@FinancialYearTxt		=	'2025'
		--		set		@PeriodRef				=	202500	

		--		select	[ROCERawDataID],
		--					[ExcelRowNumber],
		--					[KPI]																								[KPI],
		--					@FinancialYear																					[FinancialYear],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 3
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 4
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 5
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 6
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 7
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 8
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 9
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 10
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 11
		--						  else 12 end																				[FinancialPeriod],
		--					@ScenarioB																						[Scenario],
		--					@ScenarioSub																					[ScenarioSub],
		--					@PeriodRef																						[PeriodRef],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'January'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'February'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'March'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'April'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'May'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'June'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'July'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'August'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'September'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'October'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'November'
		--						  else 'December' end																	[Month_Name],
		--					replace(ActualTC,@FinancialYearTxt,'')													[Month_Short],
		--					@FinancialYearTxt																				[YearTxt],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then '01'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then '02'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then '03'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then '04'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then '05'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then '06'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then '07'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then '08'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then '09'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then '10'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then '11'
		--						  else '12' end																			[MonthNoTxt],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 3
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 3
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 3
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 4
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 4
		--						  else 4 end																				[QuarterNo],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 2
		--						  else 2 end																				[SixMonthNo],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then cast(concat(@FinancialYearTxt,'-01-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then cast(concat(@FinancialYearTxt,'-02-28') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then cast(concat(@FinancialYearTxt,'-03-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then cast(concat(@FinancialYearTxt,'-04-30') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then cast(concat(@FinancialYearTxt,'-05-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then cast(concat(@FinancialYearTxt,'-06-30') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then cast(concat(@FinancialYearTxt,'-07-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then cast(concat(@FinancialYearTxt,'-08-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then cast(concat(@FinancialYearTxt,'-09-30') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then cast(concat(@FinancialYearTxt,'-10-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then cast(concat(@FinancialYearTxt,'-11-30') as date)
		--						  else cast(concat(@FinancialYearTxt,'-12-31') as date) end					[TransactionDate],
		--					cast(Actual as decimal(28,2)) 															[Amount],
		--					abs(cast(Actual as decimal(28,2)))														[Amount_Absolute],
		--					cast(Actual as decimal(28,2))																[Percentage],
		--					0																									[Days],
		--					@SourceFile																						[SourceFile],
		--					@SourceURL																						[SourceURL],
		--					@Worksheet																						[Worksheet],
		--					getdate()																						[LoadDate]
		--		into		#2025
		--		from		(select	[ROCERawDataID], [ExcelRowNumber], [KPI], 
		--								replace([Jan2025],'%','') [Jan2025], replace([Feb2025],'%','') [Feb2025], replace([Mar2025],'%','') [Mar2025], 
		--								replace([Apr2025],'%','') [Apr2025], replace([May2025],'%','') [May2025], replace([Jun2025],'%','') [Jun2025],
		--								replace([Jul2025],'%','') [Jul2025], replace([Aug2025],'%','') [Aug2025], replace([Sep2025],'%','') [Sep2025], 
		--								replace([Oct2025],'%','') [Oct2025], replace([Nov2025],'%','') [Nov2025], replace([Dec2025],'%','') [Dec2025]
		--					 from		[staging].[ROCERawData] (nolock) R
		--					 where	[KPI]		=	'Report Value ROCE Core') ROCE
		--					 unpivot	
		--					 ( Actual FOR [ActualTC] in (
		--								 [Jan2025]
		--								,[Feb2025]
		--								,[Mar2025]
		--								,[Apr2025]
		--								,[May2025]
		--								,[Jun2025]
		--								,[Jul2025]
		--								,[Aug2025]
		--								,[Sep2025]
		--								,[Oct2025]
		--								,[Nov2025]
		--								,[Dec2025])) AS ROCE

		--								update	#2025
		--								set		PeriodRef = PeriodRef + FinancialPeriod

		--		-- 2025 ROCE Budgets
		--		drop table if exists #2026
				
		--		set		@FinancialYear			=	2026	
		--		set		@FinancialYearTxt		=	'2026'
		--		set		@PeriodRef				=	202600	

		--		select	[ROCERawDataID],
		--					[ExcelRowNumber],
		--					[KPI]																								[KPI],
		--					@FinancialYear																					[FinancialYear],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 3
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 4
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 5
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 6
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 7
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 8
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 9
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 10
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 11
		--						  else 12 end																				[FinancialPeriod],
		--					@ScenarioB																						[Scenario],
		--					@ScenarioSub																					[ScenarioSub],
		--					@PeriodRef																						[PeriodRef],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'January'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'February'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'March'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'April'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'May'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'June'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'July'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'August'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'September'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'October'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'November'
		--						  else 'December' end																	[Month_Name],
		--					replace(ActualTC,@FinancialYearTxt,'')													[Month_Short],
		--					@FinancialYearTxt																				[YearTxt],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then '01'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then '02'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then '03'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then '04'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then '05'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then '06'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then '07'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then '08'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then '09'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then '10'
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then '11'
		--						  else '12' end																			[MonthNoTxt],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 3
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 3
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 3
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 4
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 4
		--						  else 4 end																				[QuarterNo],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 1
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 2
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 2
		--						  else 2 end																				[SixMonthNo],
		--					case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then cast(concat(@FinancialYearTxt,'-01-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then cast(concat(@FinancialYearTxt,'-02-28') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then cast(concat(@FinancialYearTxt,'-03-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then cast(concat(@FinancialYearTxt,'-04-30') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then cast(concat(@FinancialYearTxt,'-05-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then cast(concat(@FinancialYearTxt,'-06-30') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then cast(concat(@FinancialYearTxt,'-07-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then cast(concat(@FinancialYearTxt,'-08-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then cast(concat(@FinancialYearTxt,'-09-30') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then cast(concat(@FinancialYearTxt,'-10-31') as date)
		--						  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then cast(concat(@FinancialYearTxt,'-11-30') as date)
		--						  else cast(concat(@FinancialYearTxt,'-12-31') as date) end					[TransactionDate],
		--					cast(Actual as decimal(28,2)) 															[Amount],
		--					abs(cast(Actual as decimal(28,2)))														[Amount_Absolute],
		--					cast(Actual as decimal(28,2))																[Percentage],
		--					0																									[Days],
		--					@SourceFile																						[SourceFile],
		--					@SourceURL																						[SourceURL],
		--					@Worksheet																						[Worksheet],
		--					getdate()																						[LoadDate]
		--		into		#2026
		--		from		(select	[ROCERawDataID], [ExcelRowNumber], [KPI], 
		--								replace([Jan2026],'%','') [Jan2026], replace([Feb2026],'%','') [Feb2026], replace([Mar2026],'%','') [Mar2026], 
		--								replace([Apr2026],'%','') [Apr2026], replace([May2026],'%','') [May2026], replace([Jun2026],'%','') [Jun2026],
		--								replace([Jul2026],'%','') [Jul2026], replace([Aug2026],'%','') [Aug2026], replace([Sep2026],'%','') [Sep2026], 
		--								replace([Oct2026],'%','') [Oct2026], replace([Nov2026],'%','') [Nov2026], replace([Dec2026],'%','') [Dec2026]
		--					 from		[staging].[ROCERawData] (nolock) R
		--					 where	[KPI]		=	'Report Value ROCE Core') ROCE
		--					 unpivot	
		--					 ( Actual FOR [ActualTC] in (
		--								 [Jan2026]
		--								,[Feb2026]
		--								,[Mar2026]
		--								,[Apr2026]
		--								,[May2026]
		--								,[Jun2026]
		--								,[Jul2026]
		--								,[Aug2026]
		--								,[Sep2026]
		--								,[Oct2026]
		--								,[Nov2026]
		--								,[Dec2026])) AS ROCE

		--								update	#2026
		--								set		PeriodRef = PeriodRef + FinancialPeriod

		---- Load ROCE Target (Budget)
		--insert into	fact.ROCEWCAPDays	(
		--						[RawDataID]
		--					  ,[ExcelRowNumber]
		--					  ,[KPI]
		--					  ,[FinancialYear]
		--					  ,[FinancialPeriod]
		--					  ,[Scenario]
		--					  ,[ScenarioSub]
		--					  ,[PeriodRef]
		--					  ,[Month_Name]
		--					  ,[Month_Short]
		--					  ,[YearTxt]
		--					  ,[MonthNoTxt]
		--					  ,[QuarterNo]
		--					  ,[SixMonthNo]
		--					  ,[TransactionDate]
		--					  ,[Amount]
		--					  ,[Amount_Absolute]
		--					  ,[Percentage]
		--					  ,[Days]
		--					  ,[Q1Total]
		--					  ,[Q2Total]
		--					  ,[Q3Total]
		--					  ,[Q4Total]
		--					  ,[1stSixMonthTotal]
		--					  ,[2ndSixMonthTotal]
		--					  ,[SourceFile]
		--					  ,[SourceURL]
		--					  ,[Worksheet]
		--					  ,[LoadDate])
		--select				[ROCERawDataID] [RawDataID]
		--					  ,[ExcelRowNumber]
		--					  ,[KPI]
		--					  ,[FinancialYear]
		--					  ,[FinancialPeriod]
		--					  ,[Scenario]
		--					  ,[ScenarioSub]
		--					  ,[PeriodRef]
		--					  ,[Month_Name]
		--					  ,[Month_Short]
		--					  ,[YearTxt]
		--					  ,[MonthNoTxt]
		--					  ,[QuarterNo]
		--					  ,[SixMonthNo]
		--					  ,[TransactionDate]
		--					  ,[Amount]
		--					  ,[Amount_Absolute]
		--					  ,[Percentage]
		--					  ,[Days]
		--					  ,case when [QuarterNo] = 1 then [Amount] else 0 end [Q1Total]
		--					  ,case when [QuarterNo] = 2 then [Amount] else 0 end [Q2Total]
		--					  ,case when [QuarterNo] = 3 then [Amount] else 0 end [Q3Total]
		--					  ,case when [QuarterNo] = 4 then [Amount] else 0 end [Q4Total]
		--					  ,case when [SixMonthNo] = 1 then [Amount] else 0 end [1stSixMonthTotal]
		--					  ,case when [SixMonthNo] = 2 then [Amount] else 0 end [2ndSixMonthTotal]
		--					  ,[SourceFile]
		--					  ,[SourceURL]
		--					  ,[Worksheet]
		--					  ,[LoadDate]
		--from					#2024
		--union all
		--select				[ROCERawDataID] [RawDataID]
		--					  ,[ExcelRowNumber]
		--					  ,[KPI]
		--					  ,[FinancialYear]
		--					  ,[FinancialPeriod]
		--					  ,[Scenario]
		--					  ,[ScenarioSub]
		--					  ,[PeriodRef]
		--					  ,[Month_Name]
		--					  ,[Month_Short]
		--					  ,[YearTxt]
		--					  ,[MonthNoTxt]
		--					  ,[QuarterNo]
		--					  ,[SixMonthNo]
		--					  ,[TransactionDate]
		--					  ,[Amount]
		--					  ,[Amount_Absolute]
		--					  ,[Percentage]
		--					  ,[Days]
		--					  ,case when [QuarterNo] = 1 then [Amount] else 0 end [Q1Total]
		--					  ,case when [QuarterNo] = 2 then [Amount] else 0 end [Q2Total]
		--					  ,case when [QuarterNo] = 3 then [Amount] else 0 end [Q3Total]
		--					  ,case when [QuarterNo] = 4 then [Amount] else 0 end [Q4Total]
		--					  ,case when [SixMonthNo] = 1 then [Amount] else 0 end [1stSixMonthTotal]
		--					  ,case when [SixMonthNo] = 2 then [Amount] else 0 end [2ndSixMonthTotal]
		--					  ,[SourceFile]
		--					  ,[SourceURL]
		--					  ,[Worksheet]
		--					  ,[LoadDate]
		--from					#2025
		--union all
		--select				[ROCERawDataID] [RawDataID]
		--					  ,[ExcelRowNumber]
		--					  ,[KPI]
		--					  ,[FinancialYear]
		--					  ,[FinancialPeriod]
		--					  ,[Scenario]
		--					  ,[ScenarioSub]
		--					  ,[PeriodRef]
		--					  ,[Month_Name]
		--					  ,[Month_Short]
		--					  ,[YearTxt]
		--					  ,[MonthNoTxt]
		--					  ,[QuarterNo]
		--					  ,[SixMonthNo]
		--					  ,[TransactionDate]
		--					  ,[Amount]
		--					  ,[Amount_Absolute]
		--					  ,[Percentage]
		--					  ,[Days]
		--					  ,case when [QuarterNo] = 1 then [Amount] else 0 end [Q1Total]
		--					  ,case when [QuarterNo] = 2 then [Amount] else 0 end [Q2Total]
		--					  ,case when [QuarterNo] = 3 then [Amount] else 0 end [Q3Total]
		--					  ,case when [QuarterNo] = 4 then [Amount] else 0 end [Q4Total]
		--					  ,case when [SixMonthNo] = 1 then [Amount] else 0 end [1stSixMonthTotal]
		--					  ,case when [SixMonthNo] = 2 then [Amount] else 0 end [2ndSixMonthTotal]
		--					  ,[SourceFile]
		--					  ,[SourceURL]
		--					  ,[Worksheet]
		--					  ,[LoadDate]
		--from					#2026

		--truncate table [staging].[ROCERawData]


				declare	@ScenarioF			nvarchar(10)		=		'Forecast'
				set		@ScenarioSub								=		'Forecast1'
				set		@FinancialYear								=		2024	
				set		@FinancialYearTxt							=		'2024'
				set		@PeriodRef									=		202400
				set		@Worksheet									=		'ROCE Value'

				-- 2024 ROCE Act-Forecast
				drop table if exists #AF2024
				
				select	[ROCERawDataID],
							[ExcelRowNumber],
							[KPI]																								[KPI],
							@FinancialYear																					[FinancialYear],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 4
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 5
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 6
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 7
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 8
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 9
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 10
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 11
								  else 12 end																				[FinancialPeriod],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'Forecast'
								  else 'Actual' end																		[Scenario],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'Forecast 1'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'Forecast 2'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'Forecast 3'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'Forecast 4'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'Forecast 5'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'Forecast 6'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'Forecast 7'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'Forecast 8'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'Forecast 9'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'Forecast 10'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'Forecast 10'
								  else 'Actual' end																		[ScenarioSub],
							@PeriodRef																						[PeriodRef],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'January'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'February'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'March'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'April'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'May'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'June'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'July'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'August'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'September'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'October'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'November'
								  else 'December' end																	[Month_Name],
							replace(ActualTC,@FinancialYearTxt,'')													[Month_Short],
							@FinancialYearTxt																				[YearTxt],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then '01'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then '02'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then '03'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then '04'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then '05'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then '06'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then '07'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then '08'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then '09'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then '10'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then '11'
								  else '12' end																			[MonthNoTxt],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 4
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 4
								  else 4 end																				[QuarterNo],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 2
								  else 2 end																				[SixMonthNo],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then cast(concat(@FinancialYearTxt,'-01-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then cast(concat(@FinancialYearTxt,'-02-28') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then cast(concat(@FinancialYearTxt,'-03-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then cast(concat(@FinancialYearTxt,'-04-30') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then cast(concat(@FinancialYearTxt,'-05-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then cast(concat(@FinancialYearTxt,'-06-30') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then cast(concat(@FinancialYearTxt,'-07-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then cast(concat(@FinancialYearTxt,'-08-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then cast(concat(@FinancialYearTxt,'-09-30') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then cast(concat(@FinancialYearTxt,'-10-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then cast(concat(@FinancialYearTxt,'-11-30') as date)
								  else cast(concat(@FinancialYearTxt,'-12-31') as date) end					[TransactionDate],
							cast(Actual as decimal(28,2)) 															[Amount],
							abs(cast(Actual as decimal(28,2)))														[Amount_Absolute],
							cast(Actual as decimal(28,2))																[Percentage],
							0																									[Days],
							@SourceFile																						[SourceFile],
							@SourceURL																						[SourceURL],
							@Worksheet																						[Worksheet],
							getdate()																						[LoadDate]
				into		#AF2024
				from		(select	[ROCERawDataID], [ExcelRowNumber], [KPI], 
										replace([Jan2024],'%','') [Jan2024], replace([Feb2024],'%','') [Feb2024], replace([Mar2024],'%','') [Mar2024], 
										replace([Apr2024],'%','') [Apr2024], replace([May2024],'%','') [May2024], replace([Jun2024],'%','') [Jun2024],
										replace([Jul2024],'%','') [Jul2024], replace([Aug2024],'%','') [Aug2024], replace([Sep2024],'%','') [Sep2024], 
										replace([Oct2024],'%','') [Oct2024], replace([Nov2024],'%','') [Nov2024], replace([Dec2024],'%','') [Dec2024]
							 from		[staging].[ROCERawData] (nolock) R
							 where	[KPI]		=	'Report Value ROCE Core') ROCE
							 unpivot	
							 ( Actual FOR [ActualTC] in (
										 [Jan2024]
										,[Feb2024]
										,[Mar2024]
										,[Apr2024]
										,[May2024]
										,[Jun2024]
										,[Jul2024]
										,[Aug2024]
										,[Sep2024]
										,[Oct2024]
										,[Nov2024]
										,[Dec2024])) AS ROCE

										update	#AF2024
										set		PeriodRef = PeriodRef + FinancialPeriod


				set		@ScenarioF									=		'Forecast'
				set		@ScenarioSub								=		'Forecast1'
				set		@FinancialYear								=		2025	
				set		@FinancialYearTxt							=		'2025'
				set		@PeriodRef									=		202500
				set		@Worksheet									=		'ROCE Value'

				-- 2024 ROCE Act-Forecast
				drop table if exists #AF2025
				
				select	[ROCERawDataID],
							[ExcelRowNumber],
							[KPI]																								[KPI],
							@FinancialYear																					[FinancialYear],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 4
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 5
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 6
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 7
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 8
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 9
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 10
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 11
								  else 12 end																				[FinancialPeriod],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'Forecast'
								  else 'Actual' end																		[Scenario],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'Forecast 1'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'Forecast 2'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'Forecast 3'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'Forecast 4'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'Forecast 5'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'Forecast 6'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'Forecast 7'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'Forecast 8'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'Forecast 9'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'Forecast 10'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'Forecast 10'
								  else 'Actual' end																		[ScenarioSub],
							@PeriodRef																						[PeriodRef],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'January'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'February'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'March'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'April'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'May'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'June'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'July'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'August'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'September'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'October'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'November'
								  else 'December' end																	[Month_Name],
							replace(ActualTC,@FinancialYearTxt,'')													[Month_Short],
							@FinancialYearTxt																				[YearTxt],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then '01'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then '02'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then '03'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then '04'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then '05'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then '06'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then '07'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then '08'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then '09'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then '10'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then '11'
								  else '12' end																			[MonthNoTxt],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 4
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 4
								  else 4 end																				[QuarterNo],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 2
								  else 2 end																				[SixMonthNo],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then cast(concat(@FinancialYearTxt,'-01-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then cast(concat(@FinancialYearTxt,'-02-28') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then cast(concat(@FinancialYearTxt,'-03-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then cast(concat(@FinancialYearTxt,'-04-30') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then cast(concat(@FinancialYearTxt,'-05-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then cast(concat(@FinancialYearTxt,'-06-30') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then cast(concat(@FinancialYearTxt,'-07-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then cast(concat(@FinancialYearTxt,'-08-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then cast(concat(@FinancialYearTxt,'-09-30') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then cast(concat(@FinancialYearTxt,'-10-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then cast(concat(@FinancialYearTxt,'-11-30') as date)
								  else cast(concat(@FinancialYearTxt,'-12-31') as date) end					[TransactionDate],
							cast(Actual as decimal(28,2)) 															[Amount],
							abs(cast(Actual as decimal(28,2)))														[Amount_Absolute],
							cast(Actual as decimal(28,2))																[Percentage],
							0																									[Days],
							@SourceFile																						[SourceFile],
							@SourceURL																						[SourceURL],
							@Worksheet																						[Worksheet],
							getdate()																						[LoadDate]
				into		#AF2025
				from		(select	[ROCERawDataID], [ExcelRowNumber], [KPI], 
										replace([Jan2025],'%','') [Jan2025], replace([Feb2025],'%','') [Feb2025], replace([Mar2025],'%','') [Mar2025], 
										replace([Apr2025],'%','') [Apr2025], replace([May2025],'%','') [May2025], replace([Jun2025],'%','') [Jun2025],
										replace([Jul2025],'%','') [Jul2025], replace([Aug2025],'%','') [Aug2025], replace([Sep2025],'%','') [Sep2025], 
										replace([Oct2025],'%','') [Oct2025], replace([Nov2025],'%','') [Nov2025], replace([Dec2025],'%','') [Dec2025]
							 from		[staging].[ROCERawData] (nolock) R
							 where	[KPI]		=	'Report Value ROCE Core') ROCE
							 unpivot	
							 ( Actual FOR [ActualTC] in (
										 [Jan2025]
										,[Feb2025]
										,[Mar2025]
										,[Apr2025]
										,[May2025]
										,[Jun2025]
										,[Jul2025]
										,[Aug2025]
										,[Sep2025]
										,[Oct2025]
										,[Nov2025]
										,[Dec2025])) AS ROCE

										update	#AF2025
										set		PeriodRef = PeriodRef + FinancialPeriod

				set		@ScenarioF									=		'Forecast'
				set		@ScenarioSub								=		'Forecast1'
				set		@FinancialYear								=		2026	
				set		@FinancialYearTxt							=		'2026'
				set		@PeriodRef									=		202600
				set		@Worksheet									=		'ROCE Value'

				-- 2024 ROCE Act-Forecast
				drop table if exists #AF2026
				
				select	[ROCERawDataID],
							[ExcelRowNumber],
							[KPI]																								[KPI],
							@FinancialYear																					[FinancialYear],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 4
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 5
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 6
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 7
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 8
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 9
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 10
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 11
								  else 12 end																				[FinancialPeriod],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'Forecast'
								  else 'Actual' end																		[Scenario],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'Forecast 1'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'Forecast 2'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'Forecast 3'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'Forecast 4'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'Forecast 5'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'Forecast 6'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'Forecast 7'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'Forecast 8'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'Forecast 9'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'Forecast 10'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'Forecast 10'
								  else 'Actual' end																		[ScenarioSub],
							@PeriodRef																						[PeriodRef],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'January'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'February'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'March'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'April'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'May'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'June'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'July'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'August'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'September'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'October'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'November'
								  else 'December' end																	[Month_Name],
							replace(ActualTC,@FinancialYearTxt,'')													[Month_Short],
							@FinancialYearTxt																				[YearTxt],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then '01'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then '02'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then '03'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then '04'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then '05'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then '06'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then '07'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then '08'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then '09'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then '10'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then '11'
								  else '12' end																			[MonthNoTxt],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 4
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 4
								  else 4 end																				[QuarterNo],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 2
								  else 2 end																				[SixMonthNo],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then cast(concat(@FinancialYearTxt,'-01-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then cast(concat(@FinancialYearTxt,'-02-28') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then cast(concat(@FinancialYearTxt,'-03-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then cast(concat(@FinancialYearTxt,'-04-30') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then cast(concat(@FinancialYearTxt,'-05-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then cast(concat(@FinancialYearTxt,'-06-30') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then cast(concat(@FinancialYearTxt,'-07-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then cast(concat(@FinancialYearTxt,'-08-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then cast(concat(@FinancialYearTxt,'-09-30') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then cast(concat(@FinancialYearTxt,'-10-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then cast(concat(@FinancialYearTxt,'-11-30') as date)
								  else cast(concat(@FinancialYearTxt,'-12-31') as date) end					[TransactionDate],
							cast(Actual as decimal(28,2)) 															[Amount],
							abs(cast(Actual as decimal(28,2)))														[Amount_Absolute],
							cast(Actual as decimal(28,2))																[Percentage],
							0																									[Days],
							@SourceFile																						[SourceFile],
							@SourceURL																						[SourceURL],
							@Worksheet																						[Worksheet],
							getdate()																						[LoadDate]
				into		#AF2026
				from		(select	[ROCERawDataID], [ExcelRowNumber], [KPI], 
										replace([Jan2026],'%','') [Jan2026], replace([Feb2026],'%','') [Feb2026], replace([Mar2026],'%','') [Mar2026], 
										replace([Apr2026],'%','') [Apr2026], replace([May2026],'%','') [May2026], replace([Jun2026],'%','') [Jun2026],
										replace([Jul2026],'%','') [Jul2026], replace([Aug2026],'%','') [Aug2026], replace([Sep2026],'%','') [Sep2026], 
										replace([Oct2026],'%','') [Oct2026], replace([Nov2026],'%','') [Nov2026], replace([Dec2026],'%','') [Dec2026]
							 from		[staging].[ROCERawData] (nolock) R
							 where	[KPI]		=	'Report Value ROCE Core') ROCE
							 unpivot	
							 ( Actual FOR [ActualTC] in (
										 [Jan2026]
										,[Feb2026]
										,[Mar2026]
										,[Apr2026]
										,[May2026]
										,[Jun2026]
										,[Jul2026]
										,[Aug2026]
										,[Sep2026]
										,[Oct2026]
										,[Nov2026]
										,[Dec2026])) AS ROCE

										update	#AF2026
										set		PeriodRef = PeriodRef + FinancialPeriod

				set		@ScenarioF									=		'Forecast'
				set		@ScenarioSub								=		'Forecast1'
				set		@FinancialYear								=		2027	
				set		@FinancialYearTxt							=		'2027'
				set		@PeriodRef									=		202700
				set		@Worksheet									=		'ROCE Value'

				-- 2024 ROCE Act-Forecast
				drop table if exists #AF2027
				
				select	[ROCERawDataID],
							[ExcelRowNumber],
							[KPI]																								[KPI],
							@FinancialYear																					[FinancialYear],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 4
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 5
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 6
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 7
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 8
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 9
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 10
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 11
								  else 12 end																				[FinancialPeriod],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'Forecast'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'Forecast'
								  else 'Actual' end																		[Scenario],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'Forecast 1'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'Forecast 2'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'Forecast 3'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'Forecast 4'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'Forecast 5'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'Forecast 6'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'Forecast 7'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'Forecast 8'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'Forecast 9'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'Forecast 10'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'Forecast 10'
								  else 'Actual' end																		[ScenarioSub],
							@PeriodRef																						[PeriodRef],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 'January'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 'February'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 'March'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 'April'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 'May'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 'June'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 'July'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 'August'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 'September'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 'October'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 'November'
								  else 'December' end																	[Month_Name],
							replace(ActualTC,@FinancialYearTxt,'')													[Month_Short],
							@FinancialYearTxt																				[YearTxt],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then '01'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then '02'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then '03'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then '04'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then '05'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then '06'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then '07'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then '08'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then '09'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then '10'
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then '11'
								  else '12' end																			[MonthNoTxt],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 3
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 4
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 4
								  else 4 end																				[QuarterNo],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then 1
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then 2
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then 2
								  else 2 end																				[SixMonthNo],
							case when replace(ActualTC,@FinancialYearTxt,'') = 'Jan' then cast(concat(@FinancialYearTxt,'-01-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Feb' then cast(concat(@FinancialYearTxt,'-02-28') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Mar' then cast(concat(@FinancialYearTxt,'-03-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Apr' then cast(concat(@FinancialYearTxt,'-04-30') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'May' then cast(concat(@FinancialYearTxt,'-05-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jun' then cast(concat(@FinancialYearTxt,'-06-30') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Jul' then cast(concat(@FinancialYearTxt,'-07-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Aug' then cast(concat(@FinancialYearTxt,'-08-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Sep' then cast(concat(@FinancialYearTxt,'-09-30') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Oct' then cast(concat(@FinancialYearTxt,'-10-31') as date)
								  when replace(ActualTC,@FinancialYearTxt,'') = 'Nov' then cast(concat(@FinancialYearTxt,'-11-30') as date)
								  else cast(concat(@FinancialYearTxt,'-12-31') as date) end					[TransactionDate],
							cast(Actual as decimal(28,2)) 															[Amount],
							abs(cast(Actual as decimal(28,2)))														[Amount_Absolute],
							cast(Actual as decimal(28,2))																[Percentage],
							0																									[Days],
							@SourceFile																						[SourceFile],
							@SourceURL																						[SourceURL],
							@Worksheet																						[Worksheet],
							getdate()																						[LoadDate]
				into		#AF2027
				from		(select	[ROCERawDataID], [ExcelRowNumber], [KPI], 
										replace([Jan2027],'%','') [Jan2027], replace([Feb2027],'%','') [Feb2027], replace([Mar2027],'%','') [Mar2027], 
										replace([Apr2027],'%','') [Apr2027], replace([May2027],'%','') [May2027], replace([Jun2027],'%','') [Jun2027],
										replace([Jul2027],'%','') [Jul2027], replace([Aug2027],'%','') [Aug2027], replace([Sep2027],'%','') [Sep2027], 
										replace([Oct2027],'%','') [Oct2027], replace([Nov2027],'%','') [Nov2027], replace([Dec2027],'%','') [Dec2027]
							 from		[staging].[ROCERawData] (nolock) R
							 where	[KPI]		=	'Report Value ROCE Core') ROCE
							 unpivot	
							 ( Actual FOR [ActualTC] in (
										 [Jan2027]
										,[Feb2027]
										,[Mar2027]
										,[Apr2027]
										,[May2027]
										,[Jun2027]
										,[Jul2027]
										,[Aug2027]
										,[Sep2027]
										,[Oct2027]
										,[Nov2027]
										,[Dec2027])) AS ROCE

										update	#AF2027
										set		PeriodRef = PeriodRef + FinancialPeriod

insert into	fact.ROCEWCAPDays	(
								[RawDataID]
							  ,[ExcelRowNumber]
							  ,[KPI]
							  ,[FinancialYear]
							  ,[FinancialPeriod]
							  ,[Scenario]
							  ,[ScenarioSub]
							  ,[PeriodRef]
							  ,[Month_Name]
							  ,[Month_Short]
							  ,[YearTxt]
							  ,[MonthNoTxt]
							  ,[QuarterNo]
							  ,[SixMonthNo]
							  ,[TransactionDate]
							  ,[Amount]
							  ,[Amount_Absolute]
							  ,[Actual]
							  ,[Budget]
							  ,[Forecast]
							  ,[Percent]
							  ,[ActualPercent]
							  ,[BudgetPercent]
							  ,[ForecastPercent]
							  ,[Days]
							  ,[Q1Total]
							  ,[Q2Total]
							  ,[Q3Total]
							  ,[Q4Total]
							  ,[1stSixMonthTotal]
							  ,[2ndSixMonthTotal]
							  ,[SourceFile]
							  ,[SourceURL]
							  ,[Worksheet]
							  ,[LoadDate])
		select				[ROCERawDataID] [RawDataID]
							  ,[ExcelRowNumber]
							  ,[KPI]
							  ,[FinancialYear]
							  ,[FinancialPeriod]
							  ,[Scenario]
							  ,[ScenarioSub]
							  ,[PeriodRef]
							  ,[Month_Name]
							  ,[Month_Short]
							  ,[YearTxt]
							  ,[MonthNoTxt]
							  ,[QuarterNo]
							  ,[SixMonthNo]
							  ,[TransactionDate]
							  ,[Amount]
							  ,[Amount_Absolute]
							  ,case when left(Scenario,1) = 'A' then [Amount] else 0 end [Actual]
							  ,0 [Budget]
							  ,case when left(Scenario,1) = 'F' then [Amount] else 0 end [Forecast]
							  ,[Percentage] [Percent]
							  ,case when left(Scenario,1) = 'A' then [Percentage] else 0 end [ActualPercent]
							  ,0 [BudgetPercent]
							  ,case when left(Scenario,1) = 'F' then [Percentage] else 0 end [ForecastPercent]
							  ,[Days]
							  ,case when [QuarterNo] = 1 then [Amount] else 0 end [Q1Total]
							  ,case when [QuarterNo] = 2 then [Amount] else 0 end [Q2Total]
							  ,case when [QuarterNo] = 3 then [Amount] else 0 end [Q3Total]
							  ,case when [QuarterNo] = 4 then [Amount] else 0 end [Q4Total]
							  ,case when [SixMonthNo] = 1 then [Amount] else 0 end [1stSixMonthTotal]
							  ,case when [SixMonthNo] = 2 then [Amount] else 0 end [2ndSixMonthTotal]
							  ,[SourceFile]
							  ,[SourceURL]
							  ,[Worksheet]
							  ,[LoadDate]
		from					#AF2024
		union all
		select				[ROCERawDataID] [RawDataID]
							  ,[ExcelRowNumber]
							  ,[KPI]
							  ,[FinancialYear]
							  ,[FinancialPeriod]
							  ,[Scenario]
							  ,[ScenarioSub]
							  ,[PeriodRef]
							  ,[Month_Name]
							  ,[Month_Short]
							  ,[YearTxt]
							  ,[MonthNoTxt]
							  ,[QuarterNo]
							  ,[SixMonthNo]
							  ,[TransactionDate]
							  ,[Amount]
							  ,[Amount_Absolute]
							  ,case when left(Scenario,1) = 'A' then [Amount] else 0 end [Actual]
							  ,0 [Budget]
							  ,case when left(Scenario,1) = 'F' then [Amount] else 0 end [Forecast]
							  ,[Percentage] [Percent]
							  ,case when left(Scenario,1) = 'A' then [Percentage] else 0 end [ActualPercent]
							  ,0 [BudgetPercent]
							  ,case when left(Scenario,1) = 'F' then [Percentage] else 0 end [ForecastPercent]
							  ,[Days]
							  ,case when [QuarterNo] = 1 then [Amount] else 0 end [Q1Total]
							  ,case when [QuarterNo] = 2 then [Amount] else 0 end [Q2Total]
							  ,case when [QuarterNo] = 3 then [Amount] else 0 end [Q3Total]
							  ,case when [QuarterNo] = 4 then [Amount] else 0 end [Q4Total]
							  ,case when [SixMonthNo] = 1 then [Amount] else 0 end [1stSixMonthTotal]
							  ,case when [SixMonthNo] = 2 then [Amount] else 0 end [2ndSixMonthTotal]
							  ,[SourceFile]
							  ,[SourceURL]
							  ,[Worksheet]
							  ,[LoadDate]
		from					#AF2025
		union all
		select				[ROCERawDataID] [RawDataID]
							  ,[ExcelRowNumber]
							  ,[KPI]
							  ,[FinancialYear]
							  ,[FinancialPeriod]
							  ,[Scenario]
							  ,[ScenarioSub]
							  ,[PeriodRef]
							  ,[Month_Name]
							  ,[Month_Short]
							  ,[YearTxt]
							  ,[MonthNoTxt]
							  ,[QuarterNo]
							  ,[SixMonthNo]
							  ,[TransactionDate]
							  ,[Amount]
							  ,[Amount_Absolute]
							  ,case when left(Scenario,1) = 'A' then [Amount] else 0 end [Actual]
							  ,0 [Budget]
							  ,case when left(Scenario,1) = 'F' then [Amount] else 0 end [Forecast]
							  ,[Percentage] [Percent]
							  ,case when left(Scenario,1) = 'A' then [Percentage] else 0 end [ActualPercent]
							  ,0 [BudgetPercent]
							  ,case when left(Scenario,1) = 'F' then [Percentage] else 0 end [ForecastPercent]
							  ,[Days]
							  ,case when [QuarterNo] = 1 then [Amount] else 0 end [Q1Total]
							  ,case when [QuarterNo] = 2 then [Amount] else 0 end [Q2Total]
							  ,case when [QuarterNo] = 3 then [Amount] else 0 end [Q3Total]
							  ,case when [QuarterNo] = 4 then [Amount] else 0 end [Q4Total]
							  ,case when [SixMonthNo] = 1 then [Amount] else 0 end [1stSixMonthTotal]
							  ,case when [SixMonthNo] = 2 then [Amount] else 0 end [2ndSixMonthTotal]
							  ,[SourceFile]
							  ,[SourceURL]
							  ,[Worksheet]
							  ,[LoadDate]
		from					#AF2026
		union all
		select				[ROCERawDataID] [RawDataID]
							  ,[ExcelRowNumber]
							  ,[KPI]
							  ,[FinancialYear]
							  ,[FinancialPeriod]
							  ,[Scenario]
							  ,[ScenarioSub]
							  ,[PeriodRef]
							  ,[Month_Name]
							  ,[Month_Short]
							  ,[YearTxt]
							  ,[MonthNoTxt]
							  ,[QuarterNo]
							  ,[SixMonthNo]
							  ,[TransactionDate]
							  ,[Amount]
							  ,[Amount_Absolute]
							  ,case when left(Scenario,1) = 'A' then [Amount] else 0 end [Actual]
							  ,0 [Budget]
							  ,case when left(Scenario,1) = 'F' then [Amount] else 0 end [Forecast]
							  ,[Percentage] [Percent]
							  ,case when left(Scenario,1) = 'A' then [Percentage] else 0 end [ActualPercent]
							  ,0 [BudgetPercent]
							  ,case when left(Scenario,1) = 'F' then [Percentage] else 0 end [ForecastPercent]
							  ,[Days]
							  ,case when [QuarterNo] = 1 then [Amount] else 0 end [Q1Total]
							  ,case when [QuarterNo] = 2 then [Amount] else 0 end [Q2Total]
							  ,case when [QuarterNo] = 3 then [Amount] else 0 end [Q3Total]
							  ,case when [QuarterNo] = 4 then [Amount] else 0 end [Q4Total]
							  ,case when [SixMonthNo] = 1 then [Amount] else 0 end [1stSixMonthTotal]
							  ,case when [SixMonthNo] = 2 then [Amount] else 0 end [2ndSixMonthTotal]
							  ,[SourceFile]
							  ,[SourceURL]
							  ,[Worksheet]
							  ,[LoadDate]
		from					#AF2027

		truncate table [staging].[ROCERawData]