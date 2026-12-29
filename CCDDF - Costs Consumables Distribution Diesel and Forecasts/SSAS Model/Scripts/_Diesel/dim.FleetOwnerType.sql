set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[FleetOwnerType]
create table [dim].[FleetOwnerType](
			[FleetOwnerTypeID]	bigint identity(1,1) primary key,
			[FleetOwnerType]	nvarchar(100)		null,
			[LoadDate]			datetime			default getdate()
) on [PRIMARY]
go


create unique index idx_fleetownertype_unique_fleetownertypeid
on [dim].[FleetOwnerType] ([FleetOwnerTypeID])

create nonclustered index ncidx_fleetownertype_fleet_owner_type                                  
on [dim].[FleetOwnerType] ([FleetOwnerType]) 