set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Products]
create table [dim].[ProductKPI](
	[ProductID]				bigint identity(1,1) primary key,
	[Product]				nvarchar(20)		not null,
	[Description]			nvarchar(255)		not null,
	[ProductDisplay]		nvarchar(255)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_productkpi_unique_productid 
on [dim].[ProductKPI] ([ProductID])

create nonclustered index incx_productkpi_product
on [dim].[ProductKPI] ([Product])

create nonclustered index incx_productkpi_description
on [dim].[ProductKPI] ([Description])

create nonclustered index incx_productkpi_product_display
on [dim].[ProductKPI] ([ProductDisplay])

--insert into [dim].[ProductKPI](
--[Product], [Description], [ProductDisplay])
--select			 'PSC',		'Power Station Coal'								, 'PSC'
--union all select 'RB1',		'Premium/High-Grade Thermal Coal'					, 'RB1'
--union all select 'RB2',		'Mid-Grade Thermal Coal'							, 'RB2'
--union all select 'RB3',		'Standard Grade Thermal Coal'						, 'RB3'
--union all select 'RB4',		'Low-Grade - Cost-Effective Export Thermal Coal'	, 'RB4'
--union all select  'MET',	'metallurgical coal'								,	'MET'
--union all select  'SSCC',	'Semi-Soft Coking Coal'			,'SSCC'