set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[CCategory]
create table [dim].[DimensionMap](
	[DimensionMapID]			bigint identity(1,1) primary key,
	[BusinessUnitID]			int					null,
	BusinessUnit				nvarchar(50)		null,
	BusinessUnitCode				nvarchar(50)		null,
	[FieldName]						nvarchar(50)		null,
	[BusinessUnitText]		nvarchar(255)		null,
	[GlobalText]				nvarchar(255)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_dimensionmap_unique_dimensionmapid 
on [dim].[DimensionMap] ([DimensionMapID])

create nonclustered index ncidx_dimensionmap_businessunit
on [dim].[DimensionMap] (BusinessUnit)

create nonclustered index ncidx_dimensionmap_businessunitcode
on [dim].[DimensionMap] (BusinessUnitCode)


--insert into [dim].[Category](
--[CategoryCode], [CategoryName])
--select 'MIN', 'Mining'
--union all select 'PRD', 'Production'


