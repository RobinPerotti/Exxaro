	create table #TableRowCount (	TableName		nvarchar(100)	null, 
									TableRowCount	int				null
								)
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'ActualBudgetCosts' as TableName, count(*) as TableRowCount from [staging].[ActualBudgetCosts]

	insert into #TableRowCount (TableName, TableRowCount)
	select 'ActualBudgetCostsStg' as TableName, count(*) as TableRowCount from [staging].[ActualBudgetCostsStg]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'COSP' as TableName, count(*) as TableRowCount from [staging].[COSP]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'COSP_VTYPE' as TableName, count(*) as TableRowCount from [staging].[COSP_VTYPE]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'COSS' as TableName, count(*) as TableRowCount from [staging].[COSS]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'CostCenter' as TableName, count(*) as TableRowCount from [staging].[CostCenter]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'CostCenterDescription' as TableName, count(*) as TableRowCount from [staging].[CostCenterDescription]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'CostCenterHierarchy' as TableName, count(*) as TableRowCount from [staging].[CostCenterHierarchy]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'CostElement' as TableName, count(*) as TableRowCount from [staging].[CostElement]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'CostElementDescription' as TableName, count(*) as TableRowCount from [staging].[CostElementDescription]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'CostElementHierarchy' as TableName, count(*) as TableRowCount from [staging].[CostElementHierarchy]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'Costs_All' as TableName, count(*) as TableRowCount from [staging].[Costs_All]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'COVP' as TableName, count(*) as TableRowCount from [staging].[COVP]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'CSKA' as TableName, count(*) as TableRowCount from [staging].[CSKA]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'CSKB' as TableName, count(*) as TableRowCount from [staging].[CSKB]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'CSKS' as TableName, count(*) as TableRowCount from [staging].[CSKS]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'CSKT' as TableName, count(*) as TableRowCount from [staging].[CSKT]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'CSKU' as TableName, count(*) as TableRowCount from [staging].[CSKU]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'SETHEADERT' as TableName, count(*) as TableRowCount from [staging].[SETHEADERT]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'SETLEAF' as TableName, count(*) as TableRowCount from [staging].[SETLEAF]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'SETNODE' as TableName, count(*) as TableRowCount from [staging].[SETNODE]
	
	insert into #TableRowCount (TableName, TableRowCount)
	select 'TKA09' as TableName, count(*) as TableRowCount from [staging].[TKA09]

	select		TableName, TableRowCount
	from		#TableRowCount
	order by	TableName, TableRowCount

	