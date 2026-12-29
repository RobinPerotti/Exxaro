set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[AssetFunction](
	[AssetFunctionID]	bigint identity(1,1) primary key,
	[AssetFunction]			nvarchar(100)	  not null,
	[LoadDate]          datetime		  default getdate(),
) on [PRIMARY]
go

create unique index idx_assetFunction_unique_assetFunctionid 
on [dim].[AssetFunction] ([AssetFunctionID])

create nonclustered index incx_assetFunction_assetFunction
on [dim].[AssetFunction] ([AssetFunction])