set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[AssetType](
	[AssetTypeID]		bigint identity(1,1) primary key,
	[AssetType]			nvarchar(100)	  not null,
	[LoadDate]          datetime		  default getdate(),
) on [PRIMARY]
go

create unique index idx_assettype_unique_assettypeid 
on [dim].[AssetType] ([AssetTypeID])

create nonclustered index incx_assettype_assettype
on [dim].[AssetType] ([AssetType])