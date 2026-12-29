set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [pending].[QualitiesTranDOM]
create table [pending].[QualitiesTranDOM](
	[QualitiesTranDOMID]		bigint identity(1,1) primary key,
	[TranDate]					datetime			not null,
	[CompanyID]					bigint				not null,
	[BusinessUnitID]			bigint				not null,
	[MarketID]					bigint				not null,
	[ProductID]					bigint				not null,
	[QualitiesID]				bigint				not null,
	[CustomerID]				bigint				not null,
	[Amount]					decimal(28, 2)		default 0,
	[Quantity]					decimal(28, 2)		default 0,
	[SourceLoadDateTime]		datetime			null,
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_qualitiestrandom_unique_qualitiestrandomid
on [pending].[QualitiesTranDOM] ([QualitiesTranDOMID])

create nonclustered index ncidx_qualitiestrandom_trandate
on [pending].[QualitiesTranDOM] ([TranDate])

create nonclustered index ncidx_qualitiestrandom_companyid
on [pending].[QualitiesTranDOM] ([CompanyID])

create nonclustered index ncidx_qualitiestrandom_businessunitid
on [pending].[QualitiesTranDOM] ([BusinessUnitID])

create nonclustered index ncidx_qualitiestrandom_marketid
on [pending].[QualitiesTranDOM] ([MarketID])

create nonclustered index ncidx_qualitiestrandom_productid
on [pending].[QualitiesTranDOM] ([ProductID])

create nonclustered index ncidx_qualitiestrandom_qualitiesid
on [pending].[QualitiesTranDOM] ([QualitiesID])

create nonclustered index ncidx_qualitiestrandom_customerid
on [pending].[QualitiesTranDOM] ([CustomerID])

--INSERT INTO [pending].[QualitiesTranDOM]
--           ([TranDate]
--           ,[CompanyID]
--           ,[BusinessUnitID]
--           ,[MarketID]
--           ,[ProductID]
--           ,[QualitiesID]
--           ,[CustomerID]
--           ,[Amount]
--           ,[Quantity]
--           ,[SourceLoadDateTime]
--           ,[LoadDate])
--SELECT		TranDate, CompanyID, BusinessUnitID, ProductID, QualitiesID, MarketID, CustomerID, 
--			[Value], 0, SourceLoadDateTime, LoadDate
--FROM		pending.qualitiesdomestictran
