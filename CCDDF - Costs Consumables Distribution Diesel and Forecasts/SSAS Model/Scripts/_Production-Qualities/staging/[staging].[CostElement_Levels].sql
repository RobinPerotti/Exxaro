set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostElement_Levels](
	[CELevelsID]			bigint identity(1,1) primary key,
	[MANDT]					nvarchar(256)	null,
	[CompanyCode]			nvarchar(100)	null,
	[Parent]					nvarchar(256)	null,
	[GroupNode]				nvarchar(256)	null,
	[CostElement]			nvarchar(256)	null,
	[Level]					nvarchar(256)	null,
	[ControllingArea]		nvarchar(256)	null,
	[LoadDate]				datetime			default getdate(),
) on [PRIMARY]
go


create unique index idx_costelement_levels_unique_celevelsid
on [staging].[CostElement_Levels] ([CELevelsID])

create nonclustered index incx_costelement_levels_costelement
on [staging].[CostElement_Levels] ([CostElement])

