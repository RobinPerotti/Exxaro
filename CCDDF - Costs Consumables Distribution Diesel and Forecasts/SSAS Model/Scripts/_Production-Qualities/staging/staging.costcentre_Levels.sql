set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostCentre_Levels](
	[CCLevelsID]			bigint identity(1,1) primary key,
	[Mandt]					nvarchar(256)		null,
	[CompanyCode]			nvarchar(100)		null,
	[BusinessUnitCode]	nvarchar(100)		null,
	[Parent]					nvarchar(256)		null,
	[GroupNode]				nvarchar(256)		null,
	[CostCentre]			nvarchar(256)		null,
	[Level]					nvarchar(256)		null,
	[ControllingArea]		nvarchar(256)		null,
	[LoadDate]				datetime				default 0
) on [PRIMARY]
go


create unique index idx_costcentre_levels_unique_cclevelsid
on [staging].[CostCentre_Levels] ([CCLevelsID])

create nonclustered index incx_costcentre_levels_companycode
on [staging].[CostCentre_Levels] ([CompanyCode])

create nonclustered index incx_costcentre_levels_BusinessUnitCode
on [staging].[CostCentre_Levels] ([BusinessUnitCode])
