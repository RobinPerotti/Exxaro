set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[QualitiesTranDOM](
	[QualitiesTranDOMID]		bigint identity(1,1) primary key,
	[TranDate]					datetime				not null,
	[CompanyID]					bigint				not null,
	[BusinessUnitID]			bigint				not null,
	[MarketID]					bigint				not null,
	[ProductID]					bigint				null,
	[QualitiesID]				bigint				null,
	[CustomerID]				bigint				null,
	[Amount]					decimal(28, 2)		default 0,
	[Quantity]					decimal(28, 2)		default 0,
	[SourceLoadDateTime]		datetime			null,
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_qualitiestrandom_unique_qualitiestrandomid
on [fact].[QualitiesTranDOM] ([QualitiesTranDOMID])

create nonclustered index ncidx_qualitiestrandom_trandate
on [fact].[QualitiesTranDOM] ([TranDate])

create nonclustered index ncidx_qualitiestrandom_companyid
on [fact].[QualitiesTranDOM] ([CompanyID])

create nonclustered index ncidx_qualitiestrandom_businessunitid
on [fact].[QualitiesTranDOM] ([BusinessUnitID])

create nonclustered index ncidx_qualitiestrandom_marketid
on [fact].[QualitiesTranDOM] ([MarketID])

create nonclustered index ncidx_qualitiestrandom_productid
on [fact].[QualitiesTranDOM] ([ProductID])

create nonclustered index ncidx_qualitiestrandom_qualitiesid
on [fact].[QualitiesTranDOM] ([QualitiesID])

create nonclustered index ncidx_qualitiestrandom_customerid
on [fact].[QualitiesTranDOM] ([CustomerID])



--INSERT INTO [fact].[QualitiesTranDOM]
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
--FROM		fact.qualitiesdomestictran