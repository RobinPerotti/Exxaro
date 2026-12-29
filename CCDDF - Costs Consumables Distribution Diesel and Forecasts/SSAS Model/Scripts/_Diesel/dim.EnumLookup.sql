set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[EnumLookup](
					[EnumLookupID]								bigint identity(1,1) primary key,
					[SK_DimEnumLookup]						bigint					not null,
					[EnumType]										nvarchar(255)		null,
					[EnumValue]										int							null,
					[ValueName]										nvarchar(255)		null,
					[EnumID]											varbinary(32)		null,
					[LoadDate]										datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_controller_unique_enumlookupid
on [dim].[EnumLookup] ([EnumLookupID])

create nonclustered index incx_controller_k_dimenumlookup                                     
on [dim].[EnumLookup] ([SK_DimEnumLookup]) 
