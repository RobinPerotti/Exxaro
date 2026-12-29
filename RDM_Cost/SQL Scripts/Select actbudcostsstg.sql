select top 10 [Ledger]
					,[ObjectNumber]
					,[ControllingArea]
					,[CostCenter]
					,CompanyCode
					,[FinYear]
					,[ValueType]
					,[Version]
					,[CostElement]
					,[BusinessTransaction]
					,[ValueTypeReporting]
					,[MeasureTypeReporting]
					,[ValueTypeDetailReporting]
					,[StatisticsID]
					,[ValuatioNView]
					,[DebitCredit]
					,[Currency]
					,[PeriodBlock]
					,[UnitOfMeasure]
					,case when datepart(month, [DocumentDate]) = 1 then 'Jan'
						  when datepart(month, [DocumentDate]) = 2 then 'Feb'  
						  when datepart(month, [DocumentDate]) = 3 then 'Mar'  
						  when datepart(month, [DocumentDate]) = 4 then 'Apr'  
						  when datepart(month, [DocumentDate]) = 5 then 'May'  
						  when datepart(month, [DocumentDate]) = 6 then 'Jun'  
						  when datepart(month, [DocumentDate]) = 7 then 'Jul'  
						  when datepart(month, [DocumentDate]) = 8 then 'Aug'  
						  when datepart(month, [DocumentDate]) = 9 then 'Sep'  
						  when datepart(month, [DocumentDate]) = 10 then 'Oct'  
						  when datepart(month, [DocumentDate]) = 11 then 'Nov'  
						  else 'Dec' end [MonthShort]
					,datepart(month, [DocumentDate]) [Month]
					,[Amount] [Value]
					,[TransactionType] [Type]
					,null [DebitType]
					,null [TimeStamp]
					,[FunctionalArea]
					,[Segment]
					,[Fund]
					,[Grant]
					,[BudgetPeriod]
					,getdate() [LoadDate]
			 from	[staging].[ActBudCostStg]