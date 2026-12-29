set ansi_nulls on
go

set quoted_identifier on
go

create view [dbo].[uwv_Mining] 
as
		select		MiningDate,
					BusinessUnit Company,
					BusinessUnit, 
					Scenario, 
					Unit, 
					KPI, 
					BusinessKey, 
					Amount, 
					LoadDate
		from		[staging].[Mining] (nolock)

GO


