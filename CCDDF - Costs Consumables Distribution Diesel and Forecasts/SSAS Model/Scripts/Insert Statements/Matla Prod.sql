declare @BaseDate datetime = getdate()
declare @NoOfMonths int = -3
declare @DeletaAfterDate datetime = eomonth(dateadd(month,@NoOfMonths,@BaseDate))
declare @PendingFromDate datetime =  dateadd(month, datediff(month, 0, @BaseDate), 0)
declare @PendingToDate datetime =  eomonth(@BaseDate)

SELECT				B.[Date] [TranDate],
						CoBu.[CompanyID],
						CoBu.[BusinessUnitID],
						S.ScenarioID, 
						U.[UnitOfMeasureID], 
						K.KPIID,	 
						C.CategoryID,
						B.ReconValue, 
						B.[Value] [Amount],
						0 [Quantity],
						B.SourceInsertDate,
						getdate()	[LoadDate]
FROM					[staging].[ProductionBelfast] (nolock) B
left outer join	[dim].[Scenario] (nolock) S
	on					B.Scenario = S.Scenario
left outer join	[dim].[UnitOfMeasure] (nolock) U
	on					B.Unit = U.UnitOfMeasureCode
left outer join	[dim].[ProductionKPI] (nolock) K
	on					B.KPI = K.KPI
left outer join	[dim].[Category] (nolock) C
	on					B.Category = C.[CategoryName]
cross join        (select Co.CompanyID, Bu.BusinessUnitID
                   from       [dim].[Company] (nolock) Co
                   inner join [dim].[BusinessUnit] (nolock) Bu
                     on       Co.CompanyCode = Bu.CompanyCode
                   where      Co.CompanyCode = 'BC01') CoBu
where					B.[Date]		<=		@PendingToDate