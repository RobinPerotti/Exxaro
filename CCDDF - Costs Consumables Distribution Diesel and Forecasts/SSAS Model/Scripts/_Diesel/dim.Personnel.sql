set ansi_nulls on
go

set quoted_identifier on
go

create table  [dim].[Personnel](
					[PersonnelID]								bigint identity(1,1) primary key,
					[SK_DimPersonnel]						bigint					not null,
					[SK_DimBusinessUnit]				bigint					not null,
					[BK_PersonnelID]						bigint					null,
					[Code]											nvarchar(100)		null,
					[Firstname]									nvarchar(100)		null,
					[Surname]										nvarchar(100)		null,
					[PersonnelType]							nvarchar(100)		null,
					[FullName]									nvarchar(100)		null,
					[PersonnelFleetOwnerID]			bigint					null,
					[StartDate]									datetime				null,
					[EndDate]										datetime				null,
					[IsCurrent]									bit							null,
					[LoadDate]									datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_personnel_unique_personnelid
on [dim].[Personnel] ([PersonnelID])

create nonclustered index incx_personnel_sk_dimpersonnel                                
on [dim].[Personnel] ([SK_DimPersonnel]) 


