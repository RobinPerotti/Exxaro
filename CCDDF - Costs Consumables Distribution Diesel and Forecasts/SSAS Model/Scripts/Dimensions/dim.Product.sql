set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Product]
create table [dim].[Product](
	[ProductID]				bigint identity(1,1) primary key,
	[ProductCode]			nvarchar(50)		not null,
	[ProductName]			nvarchar(255)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_product_unique_productid 
on [dim].[Product] ([ProductID])

create nonclustered index incx_product_product_code
on [dim].[Product] ([ProductCode])

create nonclustered index incx_product_product_name
on [dim].[Product] ([ProductName])


--insert into [dim].[Product](
--[ProductCode], [ProductName])
--select 'PSC', 'Power Station Coal'
--union all select 'RB1',		'Premium/High-Grade Thermal Coal'
--union all select 'RB2',		'Mid-Grade Thermal Coal'
--union all select 'RB3',		'Standard Grade Thermal Coal'
--union all select 'RB4',		'Low-Grade - Cost-Effective Export Thermal Coal'
