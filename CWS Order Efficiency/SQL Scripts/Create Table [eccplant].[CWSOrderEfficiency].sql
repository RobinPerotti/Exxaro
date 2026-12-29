
create table [eccplant].[CWSOrderEfficiency] (
			[CWSOrderEfficiencyID]	bigint identity(1,1) primary key,
			[Order]					nvarchar(12)		not null,
			[Description]			nvarchar(40)		null,
			[Created On]			date				null,
			[Basic Start Date]		date				null,
			[Group]					nvarchar(8)			null,
			[Standard Text Key]		nvarchar(7)			null,
			[Operation Short Text]	nvarchar(40)		null,
			[Activity]				nvarchar(4)			null,
			[Work]					decimal(28,1)		default 0,
			[Units]					nvarchar(3)			null,
			[Actual Work]			decimal(28,3)		default 0,
			[Printed Status]		nvarchar(30)		null,
			[Printed Date]			date				null,
			[Printed Time]			time				null,
			[Confirmed Status]		nvarchar(30)		null,
			[Confirmed Date]		date				null,
			[Confirmed Time]		time				null,
			[LOADDATE]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_cwsorderefficiency_unique_cwsorderefficiencyid 
on [eccplant].[CWSOrderEfficiency] ([CWSOrderEfficiencyID])

create unique index idx_cwsorderefficiency_order_Number
on [eccplant].[CWSOrderEfficiency] ([Order])