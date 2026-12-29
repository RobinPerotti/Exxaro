set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Qualities]
create table [dim].[Qualities](
	[QualitiesID]			bigint identity(1,1) primary key,
	[Quality]				nvarchar(50)		not null,
	[Description]			nvarchar(255)		null,
	[QualityDisplay]		nvarchar(50)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_Qualities_unique_Qualitiesid 
on [dim].[Qualities] ([QualitiesID])

create nonclustered index incx_qualities_quality
on [dim].[Qualities] ([Quality])

create nonclustered index incx_qualities_description
on [dim].[Qualities] ([Description])

create nonclustered index incx_qualities_quality_display
on [dim].[Qualities] ([QualityDisplay])

--insert into [dim].[Qualities](
--[Quality], [Description], [QualityDisplay])
--select 'ASH',	'Ash Content'				,		'Ash'
--union all select 'CV'	,'Calorific Value'				,	'CV'
--union all select 'SI'	,'International System of Units',		'SI'
--union all select 'S'	,	'Sulphur Content'			,		'Sulphur'
--union all select 'MC'	,'Total Moisture Content'		,	'Total Moisture'
--union all select 'VM'	,'Volatile Matter'				,	'Volatile Matter'
