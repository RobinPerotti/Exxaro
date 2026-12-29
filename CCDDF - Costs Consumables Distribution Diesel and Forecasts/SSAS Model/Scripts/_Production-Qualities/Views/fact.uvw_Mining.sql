set ansi_nulls on
go

set quoted_identifier on
go

create view [fact].[uwv_Mining] 
as
		select				MiningDate,
							Co.CompanyName Company,
							Bu.BusinessUnitName [BusinessUnit], 
							Sc.Scenario, 
							U.UnitOfMeasureCode, 
							U.UnitOfMeasure,
							K.KPI, 
							F.BusinessKey, 
							F.Amount, 
							getdate() LoadDate
		from				[fact].[MiningTran] F (nolock)
		left outer join		[dim].[BusinessUnit] Bu (nolock)
			on				F.BusinessUnitID = Bu.BusinessUnitID
		left outer join		[dim].[Company] Co (nolock)
			on				Bu.CompanyCode = Co.CompanyCode
		left outer join		[dim].Scenario Sc (nolock)
			on				F.ScenarioID = Sc.ScenarioID
		left outer join		[dim].[UnitOfMeasure] U (nolock)
			on				F.UnitOfMeasureID = U.UnitOfMeasureID
		left outer join		[dim].ProductionKPI K (nolock)
			on				F.KPIID = K.KPIID
		union all
		select				MiningDate,
							Co.CompanyName Company,
							Bu.BusinessUnitName [BusinessUnit], 
							Sc.Scenario, 
							U.UnitOfMeasureCode, 
							U.UnitOfMeasure,
							K.KPI, 
							F.BusinessKey, 
							F.Amount, 
							getdate() LoadDate
		from				[pending].[MiningTran] F (nolock)
		left outer join		[dim].[BusinessUnit] Bu (nolock)
			on				F.BusinessUnitID = Bu.BusinessUnitID
		left outer join		[dim].[Company] Co (nolock)
			on				Bu.CompanyCode = Co.CompanyCode
		left outer join		[dim].Scenario Sc (nolock)
			on				F.ScenarioID = Sc.ScenarioID
		left outer join		[dim].[UnitOfMeasure] U (nolock)
			on				F.UnitOfMeasureID = U.UnitOfMeasureID
		left outer join		[dim].ProductionKPI K (nolock)
			on				F.KPIID = K.KPIID

go


