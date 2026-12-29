



drop table #ROCEVal
drop table #ROCE
drop table #ROCEFormat

select *
into #ROCE
from [staging].[ROCERawData]
where [ExcelRowNumber] = 23

SELECT [ROCERawDataID],
	   [ExcelRowNumber],
	   [KPI],
	   MonthDesc,
	   Amount
into #ROCEVal
FROM #ROCE
UNPIVOT
(
    Amount FOR MonthDesc IN ([Jan2024], [Feb2024], [Mar2024], [Apr2024], [May2024], [Jun2024], [Jul2024], [Aug2024], [Sep2024], [Oct2024], [Nov2024], [Dec2024], [Jan2025], [Feb2025], [Mar2025], [Apr2025], [May2025], [Jun2025], [Jul2025], [Aug2025], [Sep2025], [Oct2025], [Nov2025], [Dec2025], [Jan2026], [Feb2026], [Mar2026], [Apr2026], [May2026], [Jun2026], [Jul2026], [Aug2026], [Sep2026], [Oct2026], [Nov2026], [Dec2026], [Jan2027], [Feb2027], [Mar2027], [Apr2027], [May2027], [Jun2027], [Jul2027], [Aug2027], [Sep2027], [Oct2027], [Nov2027], [Dec2027])
) AS UnpivotAlias;

select [ROCERawDataID],
	   [ExcelRowNumber],
	   [KPI],
	   MonthDesc,
	   cast(replace(Amount,'%','') as decimal(28,3))
	   --cast(Amount as decimal(28,3)) [ROCE]
from #ROCEVal


select	[ROCERawDataID],
		[ExcelRowNumber],
		[KPI],
		cast(right(MonthDesc,4) as int)	[FinancialYear],		
		case when left(MonthDesc,3) = 'Jan' then 1
			 when left(MonthDesc,3) = 'Feb' then 2
			 when left(MonthDesc,3) = 'Mar' then 3
			 when left(MonthDesc,3) = 'Apr' then 4
			 when left(MonthDesc,3) = 'May' then 5
			 when left(MonthDesc,3) = 'Jun' then 6
			 when left(MonthDesc,3) = 'Jul' then 7
			 when left(MonthDesc,3) = 'Aug' then 8
			 when left(MonthDesc,3) = 'Sep' then 9
			 when left(MonthDesc,3) = 'Oct' then 10
			 when left(MonthDesc,3) = 'Nov' then 11
			 else 12 end [FinancialPeriod],	
		'Actual' [Scenario],			
		'Actual' [ScenarioSub],		
		(cast(right(MonthDesc,4) as int) *100) + case when left(MonthDesc,3) = 'Jan' then 1
			 when left(MonthDesc,3) = 'Feb' then 2
			 when left(MonthDesc,3) = 'Mar' then 3
			 when left(MonthDesc,3) = 'Apr' then 4
			 when left(MonthDesc,3) = 'May' then 5
			 when left(MonthDesc,3) = 'Jun' then 6
			 when left(MonthDesc,3) = 'Jul' then 7
			 when left(MonthDesc,3) = 'Aug' then 8
			 when left(MonthDesc,3) = 'Sep' then 9
			 when left(MonthDesc,3) = 'Oct' then 10
			 when left(MonthDesc,3) = 'Nov' then 11
			 else 12 end [PeriodRef],		
		case when left(MonthDesc,3) = 'Jan' then 'January'
			 when left(MonthDesc,3) = 'Feb' then 'February'
			 when left(MonthDesc,3) = 'Mar' then 'March'
			 when left(MonthDesc,3) = 'Apr' then 'April'
			 when left(MonthDesc,3) = 'May' then 'May'
			 when left(MonthDesc,3) = 'Jun' then 'June'
			 when left(MonthDesc,3) = 'Jul' then 'July'
			 when left(MonthDesc,3) = 'Aug' then 'August'
			 when left(MonthDesc,3) = 'Sep' then 'September'
			 when left(MonthDesc,3) = 'Oct' then 'October'
			 when left(MonthDesc,3) = 'Nov' then 'November'
			 else 'December' end [Month_Name],		
		left(MonthDesc,3) [Month_Short],		
		cast(right(MonthDesc,4) as nvarchar(4)) [YearTxt],			
		case when left(MonthDesc,3) = 'Jan' then '01'
			 when left(MonthDesc,3) = 'Feb' then '02'
			 when left(MonthDesc,3) = 'Mar' then '03'
			 when left(MonthDesc,3) = 'Apr' then '04'
			 when left(MonthDesc,3) = 'May' then '05'
			 when left(MonthDesc,3) = 'Jun' then '06'
			 when left(MonthDesc,3) = 'Jul' then '07'
			 when left(MonthDesc,3) = 'Aug' then '08'
			 when left(MonthDesc,3) = 'Sep' then '09'
			 when left(MonthDesc,3) = 'Oct' then '10'
			 when left(MonthDesc,3) = 'Nov' then '11'
			 else '12' end [MonthNoTxt],
		case when left(MonthDesc,3) = 'Jan' then 1
			 when left(MonthDesc,3) = 'Feb' then 1
			 when left(MonthDesc,3) = 'Mar' then 1
			 when left(MonthDesc,3) = 'Apr' then 2
			 when left(MonthDesc,3) = 'May' then 2
			 when left(MonthDesc,3) = 'Jun' then 2
			 when left(MonthDesc,3) = 'Jul' then 3
			 when left(MonthDesc,3) = 'Aug' then 3
			 when left(MonthDesc,3) = 'Sep' then 3
			 when left(MonthDesc,3) = 'Oct' then 4
			 when left(MonthDesc,3) = 'Nov' then 4
			 else 4 end QuarterNo,
			case when left(MonthDesc,3) = 'Jan' then 1
			 when left(MonthDesc,3) = 'Feb' then 1
			 when left(MonthDesc,3) = 'Mar' then 1
			 when left(MonthDesc,3) = 'Apr' then 1
			 when left(MonthDesc,3) = 'May' then 1
			 when left(MonthDesc,3) = 'Jun' then 1
			 when left(MonthDesc,3) = 'Jul' then 2
			 when left(MonthDesc,3) = 'Aug' then 2
			 when left(MonthDesc,3) = 'Sep' then 2
			 when left(MonthDesc,3) = 'Oct' then 2
			 when left(MonthDesc,3) = 'Nov' then 2
			 else 2 end SixMonthNo,
		cast(concat(cast(right(MonthDesc,4) as nvarchar(4)),'-',case when left(MonthDesc,3) = 'Jan' then '01'
			 when left(MonthDesc,3) = 'Feb' then '02'
			 when left(MonthDesc,3) = 'Mar' then '03'
			 when left(MonthDesc,3) = 'Apr' then '04'
			 when left(MonthDesc,3) = 'May' then '05'
			 when left(MonthDesc,3) = 'Jun' then '06'
			 when left(MonthDesc,3) = 'Jul' then '07'
			 when left(MonthDesc,3) = 'Aug' then '08'
			 when left(MonthDesc,3) = 'Sep' then '09'
			 when left(MonthDesc,3) = 'Oct' then '10'
			 when left(MonthDesc,3) = 'Nov' then '11'
			 else '12' end,'-',case when left(MonthDesc,3) = 'Jan' then '31'
			 when left(MonthDesc,3) = 'Feb' then '28'
			 when left(MonthDesc,3) = 'Mar' then '31'
			 when left(MonthDesc,3) = 'Apr' then '30'
			 when left(MonthDesc,3) = 'May' then '31'
			 when left(MonthDesc,3) = 'Jun' then '30'
			 when left(MonthDesc,3) = 'Jul' then '31'
			 when left(MonthDesc,3) = 'Aug' then '31'
			 when left(MonthDesc,3) = 'Sep' then '30'
			 when left(MonthDesc,3) = 'Oct' then '31'
			 when left(MonthDesc,3) = 'Nov' then '30'
			 else '31' end) as datetime) [TransactionDate],	
		cast(replace(Amount,'%','') as decimal(28,3)) [Amount],			
		abs(cast(replace(Amount,'%','') as decimal(28,3))) [Amount_Absolute],	
		(cast(replace(Amount,'%','') as decimal(28,3)))/100 [Percentage],		
		0 [Days],		
		'07 Performance overview ROCE and WC July 2026'	   [SourceFile],		
		'https://exxaro.sharepoint.com/:f:/s/FinancialData/IgC5Uh_8BEalR40wbhO0SDZpAQ3417xVglfl382oYXjDHwU?e=LYimD1'	   [SourceURL],			
		'ROCE Value'	   [Worksheet],			
		getdate()	[LoadDate]
into	#ROCEFormat
from	#ROCEVal

insert into [fact].[ROCEWCAPDays](
		[RawDataID],			
		[ExcelRowNumber],	
		[KPI],	
		[FinancialYear],		
		[FinancialPeriod],	
		[Scenario],			
		[ScenarioSub],		
		[PeriodRef],			
		[Month_Name],		
		[Month_Short],		
		[YearTxt],			
		[MonthNoTxt],	
		QuarterNo,
		SixMonthNo,
		[TransactionDate],	
		[Amount],	
		[Amount_Absolute],	
		[Percentage],		
		[Days],				
		[Q1Total],			
		[Q2Total],			
		[Q3Total],			
		[Q4Total],			
		[1stSixMonthTotal],	
		[2ndSixMonthTotal],	
		[SourceFile],		
		[SourceURL],			
		[Worksheet],			
		[LoadDate])
select [ROCERawDataID],																			
		[ExcelRowNumber],																		
		[KPI],																					
		[FinancialYear],																		
		[FinancialPeriod],																		
		[Scenario],																				
		[ScenarioSub],																			
		[PeriodRef],																			
		[Month_Name],																			
		[Month_Short],																			
		[YearTxt],																				
		[MonthNoTxt],																			
		QuarterNo,																				
		SixMonthNo,																				
		[TransactionDate],																		
		[Amount],																				
		[Amount_Absolute],																		
		[Percentage],																			
		[Days],																					
		case when QuarterNo = 1 then [Amount] else 0 end  [Q1Total],							
		case when QuarterNo = 2 then [Amount] else 0 end  [Q2Total],							
		case when QuarterNo = 3 then [Amount] else 0 end  [Q3Total],							
		case when QuarterNo = 4 then [Amount] else 0 end  [Q4Total],							
		case when SixMonthNo = 1 then [Amount] else 0 end [1stSixMonthTotal],					
		case when SixMonthNo = 2 then [Amount] else 0 end [2ndSixMonthTotal],					
		[SourceFile],																			
		[SourceURL],																			
		[Worksheet],																			
		[LoadDate]																				
from #ROCEFormat

drop table #ROCEVal
drop table #ROCE
drop table #ROCEFormat

truncate table [staging].[ROCERawData]

--Budget
select *
into #ROCE
from [staging].[ROCERawData]
where [ExcelRowNumber] = 23

SELECT [ROCERawDataID],
	   [ExcelRowNumber],
	   [KPI],
	   MonthDesc,
	   Amount
into #ROCEVal
FROM #ROCE
UNPIVOT
(
    Amount FOR MonthDesc IN ([Jan2024], [Feb2024], [Mar2024], [Apr2024], [May2024], [Jun2024], [Jul2024], [Aug2024], [Sep2024], [Oct2024], [Nov2024], [Dec2024], [Jan2025], [Feb2025], [Mar2025], [Apr2025], [May2025], [Jun2025], [Jul2025], [Aug2025], [Sep2025], [Oct2025], [Nov2025], [Dec2025], [Jan2026], [Feb2026], [Mar2026], [Apr2026], [May2026], [Jun2026], [Jul2026], [Aug2026], [Sep2026], [Oct2026], [Nov2026], [Dec2026], [Jan2027], [Feb2027], [Mar2027], [Apr2027], [May2027], [Jun2027], [Jul2027], [Aug2027], [Sep2027], [Oct2027], [Nov2027], [Dec2027])
) AS UnpivotAlias;

select [ROCERawDataID],
	   [ExcelRowNumber],
	   [KPI],
	   MonthDesc,
	   cast(replace(Amount,'%','') as decimal(28,3))
	   --cast(Amount as decimal(28,3)) [ROCE]
from #ROCEVal


select	[ROCERawDataID],
		[ExcelRowNumber],
		[KPI],
		cast(right(MonthDesc,4) as int)	[FinancialYear],		
		case when left(MonthDesc,3) = 'Jan' then 1
			 when left(MonthDesc,3) = 'Feb' then 2
			 when left(MonthDesc,3) = 'Mar' then 3
			 when left(MonthDesc,3) = 'Apr' then 4
			 when left(MonthDesc,3) = 'May' then 5
			 when left(MonthDesc,3) = 'Jun' then 6
			 when left(MonthDesc,3) = 'Jul' then 7
			 when left(MonthDesc,3) = 'Aug' then 8
			 when left(MonthDesc,3) = 'Sep' then 9
			 when left(MonthDesc,3) = 'Oct' then 10
			 when left(MonthDesc,3) = 'Nov' then 11
			 else 12 end [FinancialPeriod],	
		'Budget' [Scenario],			
		'Budget' [ScenarioSub],		
		(cast(right(MonthDesc,4) as int) *100) + case when left(MonthDesc,3) = 'Jan' then 1
			 when left(MonthDesc,3) = 'Feb' then 2
			 when left(MonthDesc,3) = 'Mar' then 3
			 when left(MonthDesc,3) = 'Apr' then 4
			 when left(MonthDesc,3) = 'May' then 5
			 when left(MonthDesc,3) = 'Jun' then 6
			 when left(MonthDesc,3) = 'Jul' then 7
			 when left(MonthDesc,3) = 'Aug' then 8
			 when left(MonthDesc,3) = 'Sep' then 9
			 when left(MonthDesc,3) = 'Oct' then 10
			 when left(MonthDesc,3) = 'Nov' then 11
			 else 12 end [PeriodRef],		
		case when left(MonthDesc,3) = 'Jan' then 'January'
			 when left(MonthDesc,3) = 'Feb' then 'February'
			 when left(MonthDesc,3) = 'Mar' then 'March'
			 when left(MonthDesc,3) = 'Apr' then 'April'
			 when left(MonthDesc,3) = 'May' then 'May'
			 when left(MonthDesc,3) = 'Jun' then 'June'
			 when left(MonthDesc,3) = 'Jul' then 'July'
			 when left(MonthDesc,3) = 'Aug' then 'August'
			 when left(MonthDesc,3) = 'Sep' then 'September'
			 when left(MonthDesc,3) = 'Oct' then 'October'
			 when left(MonthDesc,3) = 'Nov' then 'November'
			 else 'December' end [Month_Name],		
		left(MonthDesc,3) [Month_Short],		
		cast(right(MonthDesc,4) as nvarchar(4)) [YearTxt],			
		case when left(MonthDesc,3) = 'Jan' then '01'
			 when left(MonthDesc,3) = 'Feb' then '02'
			 when left(MonthDesc,3) = 'Mar' then '03'
			 when left(MonthDesc,3) = 'Apr' then '04'
			 when left(MonthDesc,3) = 'May' then '05'
			 when left(MonthDesc,3) = 'Jun' then '06'
			 when left(MonthDesc,3) = 'Jul' then '07'
			 when left(MonthDesc,3) = 'Aug' then '08'
			 when left(MonthDesc,3) = 'Sep' then '09'
			 when left(MonthDesc,3) = 'Oct' then '10'
			 when left(MonthDesc,3) = 'Nov' then '11'
			 else '12' end [MonthNoTxt],
		case when left(MonthDesc,3) = 'Jan' then 1
			 when left(MonthDesc,3) = 'Feb' then 1
			 when left(MonthDesc,3) = 'Mar' then 1
			 when left(MonthDesc,3) = 'Apr' then 2
			 when left(MonthDesc,3) = 'May' then 2
			 when left(MonthDesc,3) = 'Jun' then 2
			 when left(MonthDesc,3) = 'Jul' then 3
			 when left(MonthDesc,3) = 'Aug' then 3
			 when left(MonthDesc,3) = 'Sep' then 3
			 when left(MonthDesc,3) = 'Oct' then 4
			 when left(MonthDesc,3) = 'Nov' then 4
			 else 4 end QuarterNo,
			case when left(MonthDesc,3) = 'Jan' then 1
			 when left(MonthDesc,3) = 'Feb' then 1
			 when left(MonthDesc,3) = 'Mar' then 1
			 when left(MonthDesc,3) = 'Apr' then 1
			 when left(MonthDesc,3) = 'May' then 1
			 when left(MonthDesc,3) = 'Jun' then 1
			 when left(MonthDesc,3) = 'Jul' then 2
			 when left(MonthDesc,3) = 'Aug' then 2
			 when left(MonthDesc,3) = 'Sep' then 2
			 when left(MonthDesc,3) = 'Oct' then 2
			 when left(MonthDesc,3) = 'Nov' then 2
			 else 2 end SixMonthNo,
		cast(concat(cast(right(MonthDesc,4) as nvarchar(4)),'-',case when left(MonthDesc,3) = 'Jan' then '01'
			 when left(MonthDesc,3) = 'Feb' then '02'
			 when left(MonthDesc,3) = 'Mar' then '03'
			 when left(MonthDesc,3) = 'Apr' then '04'
			 when left(MonthDesc,3) = 'May' then '05'
			 when left(MonthDesc,3) = 'Jun' then '06'
			 when left(MonthDesc,3) = 'Jul' then '07'
			 when left(MonthDesc,3) = 'Aug' then '08'
			 when left(MonthDesc,3) = 'Sep' then '09'
			 when left(MonthDesc,3) = 'Oct' then '10'
			 when left(MonthDesc,3) = 'Nov' then '11'
			 else '12' end,'-',case when left(MonthDesc,3) = 'Jan' then '31'
			 when left(MonthDesc,3) = 'Feb' then '28'
			 when left(MonthDesc,3) = 'Mar' then '31'
			 when left(MonthDesc,3) = 'Apr' then '30'
			 when left(MonthDesc,3) = 'May' then '31'
			 when left(MonthDesc,3) = 'Jun' then '30'
			 when left(MonthDesc,3) = 'Jul' then '31'
			 when left(MonthDesc,3) = 'Aug' then '31'
			 when left(MonthDesc,3) = 'Sep' then '30'
			 when left(MonthDesc,3) = 'Oct' then '31'
			 when left(MonthDesc,3) = 'Nov' then '30'
			 else '31' end) as datetime) [TransactionDate],	
		cast(replace(Amount,'%','') as decimal(28,3)) [Amount],			
		abs(cast(replace(Amount,'%','') as decimal(28,3))) [Amount_Absolute],	
		(cast(replace(Amount,'%','') as decimal(28,3)))/100 [Percentage],		
		0 [Days],		
		'07 Performance overview ROCE and WC July 2026'	   [SourceFile],		
		'https://exxaro.sharepoint.com/:f:/s/FinancialData/IgC5Uh_8BEalR40wbhO0SDZpAQ3417xVglfl382oYXjDHwU?e=LYimD1'	   [SourceURL],			
		'ROCE Value'	   [Worksheet],			
		getdate()	[LoadDate]
into	#ROCEFormat
from	#ROCEVal

insert into [fact].[ROCEWCAPDays](
		[RawDataID],			
		[ExcelRowNumber],	
		[KPI],	
		[FinancialYear],		
		[FinancialPeriod],	
		[Scenario],			
		[ScenarioSub],		
		[PeriodRef],			
		[Month_Name],		
		[Month_Short],		
		[YearTxt],			
		[MonthNoTxt],	
		QuarterNo,
		SixMonthNo,
		[TransactionDate],	
		[Amount],	
		[Amount_Absolute],	
		[Percentage],		
		[Days],				
		[Q1Total],			
		[Q2Total],			
		[Q3Total],			
		[Q4Total],			
		[1stSixMonthTotal],	
		[2ndSixMonthTotal],	
		[SourceFile],		
		[SourceURL],			
		[Worksheet],			
		[LoadDate])
select [ROCERawDataID],																			
		[ExcelRowNumber],																		
		[KPI],																					
		[FinancialYear],																		
		[FinancialPeriod],																		
		[Scenario],																				
		[ScenarioSub],																			
		[PeriodRef],																			
		[Month_Name],																			
		[Month_Short],																			
		[YearTxt],																				
		[MonthNoTxt],																			
		QuarterNo,																				
		SixMonthNo,																				
		[TransactionDate],																		
		[Amount],																				
		[Amount_Absolute],																		
		[Percentage],																			
		[Days],																					
		case when QuarterNo = 1 then [Amount] else 0 end  [Q1Total],							
		case when QuarterNo = 2 then [Amount] else 0 end  [Q2Total],							
		case when QuarterNo = 3 then [Amount] else 0 end  [Q3Total],							
		case when QuarterNo = 4 then [Amount] else 0 end  [Q4Total],							
		case when SixMonthNo = 1 then [Amount] else 0 end [1stSixMonthTotal],					
		case when SixMonthNo = 2 then [Amount] else 0 end [2ndSixMonthTotal],					
		[SourceFile],																			
		[SourceURL],																			
		[Worksheet],																			
		[LoadDate]																				
from #ROCEFormat