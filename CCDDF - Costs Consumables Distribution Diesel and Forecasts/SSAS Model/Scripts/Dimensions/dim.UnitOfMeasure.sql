set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[UnitOfMeasure]
create table [dim].[UnitOfMeasure](
	[UnitOfMeasureID]				bigint identity(1,1) primary key,
	[UnitOfMeasureCode]			nvarchar(10)		null,
	[UnitOfMeasure]					nvarchar(255)		null,
	[LoadDate]							datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_unitofmeasure_unique_unitofmeasureid 
on [dim].[UnitOfMeasure] ([UnitOfMeasureID])


