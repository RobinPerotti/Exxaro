select			t.[name]					TableName
			   ,schema_name(t.schema_id)	SchemaName
			   ,sum(p.[Rows])				TableRowCount
from			sys.tables t
inner join		sys.partitions p 
	on			t.object_id		=	p.object_id

where t.[name] in	('ActualBudgetCosts'
					,'ActualBudgetCostsStg'
					,'COSP'
					,'COSP_VTYPE'
					,'COSS'
					,'CostCenter'
					,'CostCenterDescription'
					,'CostCenterHierarchy'
					,'CostElement'
					,'CostElementDescription'
					,'CostElementHierarchy'
					,'Costs_All'
					,'COVP'
					,'CSKA'
					,'CSKB'
					,'CSKS'
					,'CSKT'
					,'CSKU'
					,'SETHEADERT'
					,'SETLEAF'
					,'SETNODE'
					,'TKA09'
					)
group by		t.[name], t.schema_id
order by		t.[name]

