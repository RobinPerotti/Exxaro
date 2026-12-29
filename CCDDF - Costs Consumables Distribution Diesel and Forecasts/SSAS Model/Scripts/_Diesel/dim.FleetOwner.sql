set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[FleetOwner]
create table [dim].[FleetOwner](
			[FleetOwnerID]		bigint identity(1,1) primary key,
			[BusinessUnitID]	bigint				not null,
			[ComapnyID]			bigint				not null,
			[FleetOwnerCode]	nvarchar(25)		not null,
			[FleetOwnerName]	nvarchar(50)		not null,
			[FleetOwnerTypeID]	bigint				null,
			[StartDate]			datetime			null,
			[EndDate]			datetime			null,
			[IsCurrent]			bit					default 0,
			[LoadDate]			datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_fleetowner_unique_fleet_owner_id 
on [dim].[FleetOwner] ([FleetOwnerID])

create nonclustered index ncidx_fleetowner_fleet_owner_code                                       
on [dim].[FleetOwner] ([FleetOwnerCode])  

create nonclustered index ncidx_fleetowner_fleet_owner_name                                   
on [dim].[FleetOwner] ([FleetOwnerName])  

create nonclustered index ncidx_fleetowner_fleet_owner_type_id                                  
on [dim].[FleetOwner] ([FleetOwnerTypeID]) 


--insert into dim.FleetOwner (
--[BusinessUnitID],	
--[ComapnyID],			
--[FleetOwnerCode],	
--[FleetOwnerName],	
--[FleetOwnerTypeID],	
--[StartDate],			
--[EndDate],			
--[IsCurrent],			
--[LoadDate])
--select	BU.BusinessUnitID,
--		Co.CompanyID,
--		upper(left([code],15))	[FleetOwnerCode],
--		[Name]					[FleetOwnerName],
--		[FleetOwnerType]		[FleetOwnerTypeID],
--		[StartDate],
--		[EndDate],
--		[IsCurrent],
--		getdate()
--from [diesel].[DimFleetOwner] o
--left outer join [diesel].[DimBusinessUnit] B
--on o.SK_DimFleetOwner = B.SK_DimBusinessUnit
--left outer join [RDM_Finance].[dim].[BusinessUnit] BU
--  on B.BusinessUnit = BU.BusinessUnitName
--  inner join [RDM_Finance].[dim].[Company] Co
--  on BU.CompanyCode = Co.CompanyCode