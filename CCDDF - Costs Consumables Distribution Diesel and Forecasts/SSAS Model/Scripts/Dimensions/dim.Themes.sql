set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Themes]
create table [dim].[Themes](
	[ThemeID]				bigint identity(1,1) primary key,
	[ThemeCode]				nvarchar(50)		not null,
	[ThemeDescription]		nvarchar(255)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_Themes_unique_Themeid 
on [dim].[Themes] ([ThemeID])

create nonclustered index ncidx_Themes_Theme_code
on [dim].[Themes] ([ThemeCode])

create nonclustered index ncidx_Themes_Theme_description
on [dim].[Themes] ([ThemeDescription])





