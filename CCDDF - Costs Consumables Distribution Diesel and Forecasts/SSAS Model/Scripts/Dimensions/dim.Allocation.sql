set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Allocation](
	[AllocationID]		bigint identity(1,1) primary key,
	[Allocation]		nvarchar(50)	  not null,
	[CC_CE_ID]			bigint			  null,
	[CostCentreID]		bigint			  null,
	[CostElementID]		bigint			  null,
	[FixVar]			nvarchar(50)	  null,
	[FixVarName]		nvarchar(255)	  null,
	[LoadDate]          datetime		  default getdate(),
) on [PRIMARY]
go

create unique index idx_allocation_unique_allocationid 
on [dim].[Allocation] ([AllocationID])

create nonclustered index incx_allocation_allocation
on [dim].[Allocation] ([Allocation])