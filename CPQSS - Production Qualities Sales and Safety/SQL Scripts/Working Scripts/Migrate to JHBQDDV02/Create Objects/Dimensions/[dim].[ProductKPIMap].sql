set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[ProductKPIMap](
	[ProdKPIMapID]			bigint identity(1,1) primary key,
	[ProductCode]			nvarchar(10)		null,
	[Product]				nvarchar(120)		null,
	[KPICode]				nvarchar(10)		null,
	[KPI]					nvarchar(120)		null,
	[LoadDate]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_productkpimap_unique_prodkpimapid 
on [dim].[ProductKPIMap] ([ProdKPIMapID])




