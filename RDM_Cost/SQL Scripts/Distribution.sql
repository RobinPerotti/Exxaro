set ansi_nulls on
go

set quoted_identifier on
go

create table [raw].[Distribution](
			[DistributionID]			bigint identity(1,1)	not null,
			[Name]						nvarchar(255)			null,
			[Document Number]			nvarchar(50)			null,
			[Object_number]				nvarchar(50)			null,
			[Amount]					decimal(18, 2)			default 0,
			[Currency_Key]				nvarchar(10)			null,
			[Controlling Area]			nvarchar(20)			null,
			[Company Code]				nvarchar(20)			null,
			[Department]				nvarchar(100)			null,
			[CostElement]				nvarchar(50)			null,
			[CostElement Name]			nvarchar(255)			null,
			[Cost Center]				nvarchar(50)			null,
			[Cost Center Name]			nvarchar(255)			null,
			[Document Date]				date					null,
			[Posting Date]				date					null,
			[Year]						int						null,
			[Month]						int						null,
			[MartLoadDate]				datetime				default getdate(),
			[MartUpdateDate]			datetime				null,
primary key clustered 
(
	[DistributionID] asc
)with (statistics_norecompute = off, ignore_dup_key = off, optimize_for_sequential_key = off) on [PRIMARY]
) on [PRIMARY]
go

create unique index idx_distribution_unique_distributionid 
on [raw].[Distribution] (DistributionID)

create index idx_distribution_document_number
on [raw].[Distribution]		([Document Number])

create index idx_distribution_object_number
on [raw].[Distribution]		([Object_number])

create index idx_distribution_controlling_area
on [raw].[Distribution]		([Controlling Area])

create index idx_distribution_company_code
on [raw].[Distribution]		([Company Code])

create index idx_distribution_department
on [raw].[Distribution]		([Department])

create index idx_distribution_costelement
on [raw].[Distribution]		([CostElement])

create index idx_distribution_cost_center
on [raw].[Distribution]		([Cost Center])

create index idx_distribution_financial_year
on [raw].[Distribution]		([Year])
