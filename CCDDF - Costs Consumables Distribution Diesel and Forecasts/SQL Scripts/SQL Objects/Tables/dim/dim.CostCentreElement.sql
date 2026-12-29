
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [dim].[CostCentreElement]
create table [dim].[CostCentreElement](
	[CC_CE_ID]			bigint identity(1,1) primary key,
	[CC_CE_Code]		nvarchar(200)	not null,
	[CostCentreID]		bigint			not null,
	[CostElementID]	bigint			not null,
	[CompanyID]			bigint			null,
	[BusinessUnitID]	bigint			null,
	[LoadDateTime]		datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_costcentreelement_unique_cc_ce_id
on [dim].[CostCentreElement] ([CC_CE_ID])

create unique index idx_costcentreelement_unique_cc_ce_code
on [dim].[CostCentreElement] ([CC_CE_Code])

create nonclustered index idx_costcentreelement_costcentreid
on [dim].[CostCentreElement] ([CostCentreID])

create nonclustered index idx_costcentreelement_costelementid
on [dim].[CostCentreElement] ([CostElementID])

select	CC_CE_ID, CC_CE_Code, CostCentreID, CostElementID, CompanyID, BusinessUnitID, getdate() LoadDateTime
into		#CCE
from     [dim].[CostCentreElement] (nolock)


		set identity_insert [dim].[CostCentreElement] on

			insert into		[dim].[CostCentreElement]
								(CC_CE_ID, CC_CE_Code, CostCentreID, CostElementID, CompanyID, BusinessUnitID, LoadDateTime)
			select			CC_CE_ID, CC_CE_Code, CostCentreID, CostElementID, CompanyID, BusinessUnitID, getdate() LoadDateTime
			from				#CCE

		set identity_insert [dim].[CostCentreElement] off