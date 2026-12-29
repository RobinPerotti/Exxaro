set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Controller](
					[ControllerID]								bigint identity(1,1) primary key,
					[SK_DimController]						bigint				not null,
					[BusinessUnitID]							bigint				not null,						--[SK_DimBusinessUnit]
					[BK_ControllerID]							bigint				null,
					[ProtocolDeviceID]						bigint				null,
					[Name]												nvarchar(50)	null,
					[Code]												nvarchar(30)	null,
					[Description]									nvarchar(50)	null,
					[LocationID]									bigint				null,
					[LocationType]								bigint				null,
					[Latitude]										bigint				null,
					[Longitude]										bigint				null,
					[PortID]											bigint				null,
					[SecondaryPortID]							bigint				null,
					[Address]											bigint				null,
					[StartDate]										datetime			NULL,
					[EndDate]											datetime			NULL,
					[IsCurrent]										bit						null,
					[LoadDate]										datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_controller_unique_controllerid 
on [dim].[Controller] ([ControllerID])

create nonclustered index incx_controller_sk_dimcontroller                                      
on [dim].[Controller] ([SK_DimController])  

create nonclustered index incx_controller_BusinessUnitID                                      
on [dim].[Controller] ([BusinessUnitID])  

create nonclustered index incx_controller_description                                       
on [dim].[Controller] ([Description])  

create nonclustered index incx_controller_name                                      
on [dim].[Controller] ([Name])  

create nonclustered index incx_controller_code                                       
on [dim].[Controller] ([Code])  
