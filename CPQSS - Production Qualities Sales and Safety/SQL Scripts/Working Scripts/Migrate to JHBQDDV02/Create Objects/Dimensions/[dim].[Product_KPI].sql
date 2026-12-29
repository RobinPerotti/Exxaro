set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[ProductKPI](
	[ProductKPIID]			bigint identity(1,1) primary key,
	[ProductKPICode]		nvarchar(10)		null,
	[ProductKPI]			nvarchar(120)		null,
	[LoadDate]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_productkpi_unique_productkpiid 
on [dim].[ProductKPI] ([ProductKPIID])




