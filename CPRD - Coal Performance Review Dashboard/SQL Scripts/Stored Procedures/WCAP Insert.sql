drop table #ROCE

select [WCAPRawDataID]
      ,[ExcelRowNumber]
      ,[HypAcct]
      ,[GrpNon1]
      ,[GrpNon2]
      ,[GrpNon3]
      ,[GrpNon4]
      ,[ICPNone]
      ,[G_Blank]
      ,[KPI]
      ,[I_Blank]
      ,isnull([Jan2024],0) [Jan2024]
      ,isnull([Feb2024],0) [Feb2024]
      ,isnull([Mar2024],0) [Mar2024]
      ,isnull([Apr2024],0) [Apr2024]
      ,isnull([May2024],0) [May2024]
      ,isnull([Jun2024],0) [Jun2024]
      ,isnull([Jul2024],0) [Jul2024]
      ,isnull([Aug2024],0) [Aug2024]
      ,isnull([Sep2024],0) [Sep2024]
      ,isnull([Oct2024],0) [Oct2024]
      ,isnull([Nov2024],0) [Nov2024]
      ,isnull([Dec2024],0) [Dec2024]
      ,isnull([Jan2025],0) [Jan2025]
      ,isnull([Feb2025],0) [Feb2025]
      ,isnull([Mar2025],0) [Mar2025]
      ,isnull([Apr2025],0) [Apr2025]
      ,isnull([May2025],0) [May2025]
      ,isnull([Jun2025],0) [Jun2025]
      ,isnull([Jul2025],0) [Jul2025]
      ,isnull([Aug2025],0) [Aug2025]
      ,isnull([Sep2025],0) [Sep2025]
      ,isnull([Oct2025],0) [Oct2025]
      ,isnull([Nov2025],0) [Nov2025]
      ,isnull([Dec2025],0) [Dec2025]
      ,isnull([Jan2026],0) [Jan2026]
      ,isnull([Feb2026],0) [Feb2026]
      ,isnull([Mar2026],0) [Mar2026]
      ,isnull([Apr2026],0) [Apr2026]
      ,isnull([May2026],0) [May2026]
      ,isnull([Jun2026],0) [Jun2026]
      ,isnull([Jul2026],0) [Jul2026]
      ,isnull([Aug2026],0) [Aug2026]
      ,isnull([Sep2026],0) [Sep2026]
      ,isnull([Oct2026],0) [Oct2026]
      ,isnull([Nov2026],0) [Nov2026]
      ,isnull([Dec2026],0) [Dec2026]
      ,isnull([Jan2027],0) [Jan2027]
      ,isnull([Feb2027],0) [Feb2027]
      ,isnull([Mar2027],0) [Mar2027]
      ,isnull([Apr2027],0) [Apr2027]
      ,isnull([May2027],0) [May2027]
      ,isnull([Jun2027],0) [Jun2027]
      ,isnull([Jul2027],0) [Jul2027]
      ,isnull([Aug2027],0) [Aug2027]
      ,isnull([Sep2027],0) [Sep2027]
      ,isnull([Oct2027],0) [Oct2027]
      ,isnull([Nov2027],0) [Nov2027]
      ,isnull([Dec2027],0) [Dec2027]
into #ROCE
from [staging].[WCAPRawData]
where [ExcelRowNumber] between 84 and 87

drop table #ROCEVal

SELECT [WCAPRawDataID],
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

update #ROCEVal
set [Amount] = 0
where amount in ('#NAME?', '#DIV/0!','-')

select * from #ROCEVal

select	[WCAPRawDataID],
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
		0 [Percentage],		
		cast(replace(Amount,'%','') as decimal(28,3)) [Days],		
		'07 Performance overview ROCE and WC July 2026'	   [SourceFile],		
		'https://exxaro.sharepoint.com/:f:/s/FinancialData/IgC5Uh_8BEalR40wbhO0SDZpAQ3417xVglfl382oYXjDHwU?e=LYimD1'	   [SourceURL],			
		'WCAP Value'	   [Worksheet],			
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
select [WCAPRawDataID],																			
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

truncate Table [staging].[WCAPRawData].