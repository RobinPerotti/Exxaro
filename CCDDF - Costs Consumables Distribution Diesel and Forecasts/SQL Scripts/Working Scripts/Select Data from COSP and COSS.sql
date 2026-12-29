select		Client, ControllingArea, DocumentNumber, ObjectNumber, LedgerNumber, FunctionalArea, ValueTypeCode, TranDetVersion, BusinessTransaction, DebitCredit, DebitType, Segment, Fund, [Grant], BudgetPeriod, UnitOfMeasure, GLAccount, 
			CostCentre, CostElement, DocumentDate, FinancialYear, MonthNo, MonthShort, Currency, sum(Amount) [Amount], Narration, TranDetTimestamp, CompanyCode, Scenario, TranDetType, BUFromObjectNo
--into		#SummaryCost
from		(select		MANDT Client, substring(PAROB,3,4) ControllingArea, PAROB DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 1) *100) + 1) DocumentDate, GJAHR FinancialYear, 1 MonthNo, 'Jan' MonthShort,
						TWAER Currency, sum(WTG001) Amount, USPOB Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSS] [EP]
			group by	MANDT, substring(PAROB, 3, 4), PAROB, OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, USPOB, TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG001])				<>			0
			union all
			select		MANDT Client, substring(PAROB,3,4) ControllingArea, PAROB DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 2) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						2 MonthNo, 'Feb' MonthShort, TWAER Currency, 
						sum(WTG002) Amount, USPOB Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSS] [EP]
			group by	MANDT, substring(PAROB, 3, 4), PAROB, OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, USPOB, TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG002])				<>			0
			union all
			select		MANDT Client, substring(PAROB,3,4) ControllingArea, PAROB DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 3) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						3 MonthNo, 'Mar' MonthShort, TWAER Currency, 
						sum(WTG003) Amount, USPOB Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSS] [EP]
			group by	MANDT, substring(PAROB, 3, 4), PAROB, OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, USPOB, TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG003])				<>			0
			  			union all
			select		MANDT Client, substring(PAROB,3,4) ControllingArea, PAROB DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 4) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						4 MonthNo, 'Apr' MonthShort, TWAER Currency, 
						sum(WTG004) Amount, USPOB Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSS] [EP]
			group by	MANDT, substring(PAROB, 3, 4), PAROB, OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, USPOB, TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG004])				<>			0
			union all
			select		MANDT Client, substring(PAROB,3,4) ControllingArea, PAROB DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 5) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						5 MonthNo, 'May' MonthShort, TWAER Currency, 
						sum(WTG005) Amount, USPOB Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSS] [EP]
			group by	MANDT, substring(PAROB, 3, 4), PAROB, OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, USPOB, TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG005])				<>			0
			union all
			select		MANDT Client, substring(PAROB,3,4) ControllingArea, PAROB DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 6) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						6 MonthNo, 'Jun' MonthShort, TWAER Currency, 
						sum(WTG006) Amount, USPOB Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSS] [EP]
			group by	MANDT, substring(PAROB, 3, 4), PAROB, OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, USPOB, TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG006])				<>			0
			union all
			select		MANDT Client, substring(PAROB,3,4) ControllingArea, PAROB DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 7) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						7 MonthNo, 'Jul' MonthShort, TWAER Currency, 
						sum(WTG007) Amount, USPOB Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSS] [EP]
			group by	MANDT, substring(PAROB, 3, 4), PAROB, OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, USPOB, TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG007])				<>			0
			union all
			select		MANDT Client, substring(PAROB,3,4) ControllingArea, PAROB DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 8) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						8 MonthNo, 'Aug' MonthShort, TWAER Currency, 
						sum(WTG008) Amount, USPOB Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSS] [EP]
			group by	MANDT, substring(PAROB, 3, 4), PAROB, OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, USPOB, TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG008])				<>			0
			union all
			select		MANDT Client, substring(PAROB,3,4) ControllingArea, PAROB DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 9) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						9 MonthNo, 'Sep' MonthShort, TWAER Currency, 
						sum(WTG009) Amount, USPOB Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSS] [EP]
			group by	MANDT, substring(PAROB, 3, 4), PAROB, OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, USPOB, TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG009])				<>			0
			union all
			select		MANDT Client, substring(PAROB,3,4) ControllingArea, PAROB DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 10) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						10 MonthNo, 'Oct' MonthShort, TWAER Currency, 
						sum(WTG010) Amount, USPOB Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSS] [EP]
			group by	MANDT, substring(PAROB, 3, 4), PAROB, OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, USPOB, TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG010])				<>			0
			union all
			select		MANDT Client, substring(PAROB,3,4) ControllingArea, PAROB DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 11) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						11 MonthNo, 'Nov' MonthShort, TWAER Currency, 
						sum(WTG011) Amount, USPOB Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSS] [EP]
			group by	MANDT, substring(PAROB, 3, 4), PAROB, OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, USPOB, TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG011])				<>			0
			union all
			select		MANDT Client, substring(PAROB,3,4) ControllingArea, PAROB DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 12) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						12 MonthNo, 'Dec' MonthShort, TWAER Currency, 
						sum(WTG012) Amount, USPOB Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSS] [EP]
			group by	MANDT, substring(PAROB, 3, 4), PAROB, OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, USPOB, TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG012])				<>			0
union all	-- COSP
			select		MANDT Client, substring(OBJNR,3,4) ControllingArea, concat(substring(OBJNR,4,6),substring(OBJNR,7,3)) DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 1) *100) + 1) DocumentDate, GJAHR FinancialYear, 1 MonthNo, 'Jan' MonthShort,
						TWAER Currency, sum(WTG001) Amount, concat(OBJNR,substring(OBJNR,7,3)) Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSP] [EP]
			group by	MANDT, substring(OBJNR,3,4), concat(substring(OBJNR,4,6),substring(OBJNR,7,3)), OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, concat(OBJNR,substring(OBJNR,7,3)), TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG001])				<>			0
			union all
			select		MANDT Client, substring(OBJNR,3,4) ControllingArea, concat(substring(OBJNR,4,6),substring(OBJNR,7,3)) DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 2) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						2 MonthNo, 'Feb' MonthShort, TWAER Currency, 
						sum(WTG002) Amount, concat(OBJNR,substring(OBJNR,7,3)) Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSP] [EP]
			group by	MANDT, substring(OBJNR,3,4), concat(substring(OBJNR,4,6),substring(OBJNR,7,3)), OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, concat(OBJNR,substring(OBJNR,7,3)), TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG002])				<>			0
			union all
			select		MANDT Client, substring(OBJNR,3,4) ControllingArea, concat(substring(OBJNR,4,6),substring(OBJNR,7,3)) DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 3) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						3 MonthNo, 'Mar' MonthShort, TWAER Currency, 
						sum(WTG003) Amount, concat(OBJNR,substring(OBJNR,7,3)) Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSP] [EP]
			group by	MANDT, substring(OBJNR,3,4), concat(substring(OBJNR,4,6),substring(OBJNR,7,3)), OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, concat(OBJNR,substring(OBJNR,7,3)), TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG003])				<>			0
			  			union all
			select		MANDT Client, substring(OBJNR,3,4) ControllingArea, concat(substring(OBJNR,4,6),substring(OBJNR,7,3)) DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 4) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						4 MonthNo, 'Apr' MonthShort, TWAER Currency, 
						sum(WTG004) Amount, concat(OBJNR,substring(OBJNR,7,3)) Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSP] [EP]
			group by	MANDT, substring(OBJNR,3,4), concat(substring(OBJNR,4,6),substring(OBJNR,7,3)), OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, concat(OBJNR,substring(OBJNR,7,3)), TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG004])				<>			0
			union all
			select		MANDT Client, substring(OBJNR,3,4) ControllingArea, concat(substring(OBJNR,4,6),substring(OBJNR,7,3)) DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 5) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						5 MonthNo, 'May' MonthShort, TWAER Currency, 
						sum(WTG005) Amount, concat(OBJNR,substring(OBJNR,7,3)) Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSP] [EP]
			group by	MANDT, substring(OBJNR,3,4), concat(substring(OBJNR,4,6),substring(OBJNR,7,3)), OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, concat(OBJNR,substring(OBJNR,7,3)), TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG005])				<>			0
			union all
			select		MANDT Client, substring(OBJNR,3,4) ControllingArea, concat(substring(OBJNR,4,6),substring(OBJNR,7,3)) DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 6) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						6 MonthNo, 'Jun' MonthShort, TWAER Currency, 
						sum(WTG006) Amount, concat(OBJNR,substring(OBJNR,7,3)) Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSP] [EP]
			group by	MANDT, substring(OBJNR,3,4), concat(substring(OBJNR,4,6),substring(OBJNR,7,3)), OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, concat(OBJNR,substring(OBJNR,7,3)), TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG006])				<>			0
			union all
			select		MANDT Client, substring(OBJNR,3,4) ControllingArea, concat(substring(OBJNR,4,6),substring(OBJNR,7,3)) DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 7) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						7 MonthNo, 'Jul' MonthShort, TWAER Currency, 
						sum(WTG007) Amount, concat(OBJNR,substring(OBJNR,7,3)) Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSP] [EP]
			group by	MANDT, substring(OBJNR,3,4), concat(substring(OBJNR,4,6),substring(OBJNR,7,3)), OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, concat(OBJNR,substring(OBJNR,7,3)), TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG007])				<>			0
			union all
			select		MANDT Client, substring(OBJNR,3,4) ControllingArea, concat(substring(OBJNR,4,6),substring(OBJNR,7,3)) DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 8) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						8 MonthNo, 'Aug' MonthShort, TWAER Currency, 
						sum(WTG008) Amount, concat(OBJNR,substring(OBJNR,7,3)) Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSP] [EP]
			group by	MANDT, substring(OBJNR,3,4), concat(substring(OBJNR,4,6),substring(OBJNR,7,3)), OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, concat(OBJNR,substring(OBJNR,7,3)), TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG008])				<>			0
			union all
			select		MANDT Client, substring(OBJNR,3,4) ControllingArea, concat(substring(OBJNR,4,6),substring(OBJNR,7,3)) DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 9) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						9 MonthNo, 'Sep' MonthShort, TWAER Currency, 
						sum(WTG009) Amount, concat(OBJNR,substring(OBJNR,7,3)) Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSP] [EP]
			group by	MANDT, substring(OBJNR,3,4), concat(substring(OBJNR,4,6),substring(OBJNR,7,3)), OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, concat(OBJNR,substring(OBJNR,7,3)), TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG009])				<>			0
			union all
			select		MANDT Client, substring(OBJNR,3,4) ControllingArea, concat(substring(OBJNR,4,6),substring(OBJNR,7,3)) DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 10) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						10 MonthNo, 'Oct' MonthShort, TWAER Currency, 
						sum(WTG010) Amount, concat(OBJNR,substring(OBJNR,7,3)) Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSP] [EP]
			group by	MANDT, substring(OBJNR,3,4), concat(substring(OBJNR,4,6),substring(OBJNR,7,3)), OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, concat(OBJNR,substring(OBJNR,7,3)), TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG010])				<>			0
			union all
			select		MANDT Client, substring(OBJNR,3,4) ControllingArea, concat(substring(OBJNR,4,6),substring(OBJNR,7,3)) DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 11) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						11 MonthNo, 'Nov' MonthShort, TWAER Currency, 
						sum(WTG011) Amount, concat(OBJNR,substring(OBJNR,7,3)) Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSP] [EP]
			group by	MANDT, substring(OBJNR,3,4), concat(substring(OBJNR,4,6),substring(OBJNR,7,3)), OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, concat(OBJNR,substring(OBJNR,7,3)), TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG011])				<>			0
			union all
			select		MANDT Client, substring(OBJNR,3,4) ControllingArea, concat(substring(OBJNR,4,6),substring(OBJNR,7,3)) DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, 
						substring(cast(timestmp as nvarchar(100)),4,7) GLAccount, substring(OBJNR, 7, 10) CostCentre, KSTAR CostElement,
						((((GJAHR * 100) + 12) *100) + 1) DocumentDate, GJAHR FinancialYear, 
						12 MonthNo, 'Dec' MonthShort, TWAER Currency, 
						sum(WTG012) Amount, concat(OBJNR,substring(OBJNR,7,3)) Narration, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
						case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, left(OBJNR, 2) TranDetType, 
						substring(OBJNR, 7, 2) BUFromObjectNo
			from		[dbo].[COSP] [EP]
			group by	MANDT, substring(OBJNR, 3, 4), OBJNR, LEDNR, FKBER, WRTTP, VERSN, VRGNG, BEKNZ, BELTP, SEGMENT, GEBER, GRANT_NBR, BUDGET_PD, MEINH, substring(cast(TIMESTMP as nvarchar(100)), 4, 7), 
						substring(OBJNR, 7, 10), KSTAR, (GJAHR * 100 + 1) * 100 + 1, GJAHR, TWAER, concat(OBJNR,substring(OBJNR,7,3)), TIMESTMP, BUKRS, LEFT(OBJNR, 2), substring(OBJNR, 7, 2)
			having		substring([EP].[OBJNR],1,2)	in			('KS','KL')
			  and		[EP].[WRTTP]					=			'04'
			  and		[EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')
			  and		[EP].[GJAHR]					in			(2025,2026)
			  and		sum([EP].[WTG012])				<>			0
			  ) as COSS_COSP
group by Client, ControllingArea, DocumentNumber, ObjectNumber, LedgerNumber, FunctionalArea, ValueTypeCode, TranDetVersion, BusinessTransaction, DebitCredit, DebitType, Segment, Fund, [Grant], BudgetPeriod, UnitOfMeasure, GLAccount, CostCentre, CostElement, DocumentDate, FinancialYear, MonthNo, MonthShort, Currency, Narration, TranDetTimestamp, CompanyCode, Scenario, TranDetType, BUFromObjectNo




select	Client, 'IM01' ControllingArea, DocumentNumber, ObjectNumber, LedgerNumber, FunctionalArea, [EP].ValueTypeCode, [EP].TranDetVersion, [EP].BusinessTransaction, 
				'010' [ValueTypeReporting], '001000' [MeasureTypeReporting], '06' [ValueTypeDetailReporting], '0' [StatisticsID], '' [ValuationView], DebitCredit, DebitType, 
				Segment, Fund, [Grant], BudgetPeriod, UnitOfMeasure, GLAccount, CostCentre, CostElement, cast(concat(left(cast(DocumentDate as nvarchar(10)),4),'-',substring(cast(DocumentDate as nvarchar(10)),5,2),'-',right(cast(DocumentDate as nvarchar(10)),2)) as date) DocumentDate, FinancialYear, MonthNo, MonthShort, Currency, 
				sum(Amount) [Amount], Narration, TranDetTimestamp, CompanyCode, Scenario, TranDetType, BUFromObjectNo
from			#SummaryCost [EP]
--left outer join (select		isnull(VTYPE_BIW,'010') ValueTypeReporting, isnull(MEASTYPE_BIW,'001000') MeasureTypeReporting, isnull(VTDETAIL_BIW,'01') ValueTypeDetailReporting, 
--							isnull(VTSTAT_BIW,'0') StatisticsID, WRTTP_OLTP ValueTypeCode, VRGNG_OLTP BusinessTransaction
--				 from		[dbo].[COSP_VTYPE]) [T]
--   on			[EP].[ValueTypeCode]						=			[T].[ValueTypeCode]
--  and			[EP].[BusinessTransaction]					=			[T].[BusinessTransaction]
--left outer join (select		isnull([VALUTYP],'') [ValuationView], [KOKRS] [ControllingArea], [VERSN] [TranDetVersion]
--				 from		[dbo].[TKA09]) [K]
--   on			isnull([EP].[ControllingArea],'IM01')		=			[K].[ControllingArea]	
--  and			[EP].[TranDetVersion]						=			[K].[TranDetVersion]	
  group by		Client, [EP].ControllingArea, DocumentNumber, ObjectNumber, LedgerNumber, FunctionalArea, [EP].ValueTypeCode, [EP].TranDetVersion, [EP].BusinessTransaction, DebitCredit, DebitType, 
				Segment, Fund, [Grant], BudgetPeriod, UnitOfMeasure, GLAccount, CostCentre, CostElement, DocumentDate, FinancialYear, MonthNo, MonthShort, Currency, 
				Narration, TranDetTimestamp, CompanyCode, Scenario, TranDetType, BUFromObjectNo


  				