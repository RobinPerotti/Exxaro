set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[MainSort](
	[MainSortID]		bigint identity(1,1) primary key,
	[Theme]				nvarchar(50)			not null,
	[KPI]					nvarchar(255)			null,
	[ThemeSequence]	int						null,
	[KPISequence]		int						null,
	[LoadDate]			datetime					null,
) ON [PRIMARY]
GO


