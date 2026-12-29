set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[DisplayName](
	[DisplayNameID]		bigint identity(1,1) primary key,
	[DisplayName]		nvarchar(255)	not null,
	[LoadDate]			datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_displayname_unique_displaynameid 
on [dim].[DisplayName] ([DisplayNameID])

create nonclustered index ncidx_displayname_displayname
on [dim].[DisplayName] ([DisplayName])


