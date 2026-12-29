set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[QualitiesDomesticTran](
	[QualitiesDomesticTranID]	bigint identity(1,1) primary key,
	[TranDate]					datetime			not null,
	[CompanyID]					bigint				not null,
	[BusinessUnitID]			bigint				not null,
	[ProductID]					bigint				not null,
	[QualitiesID]				bigint				not null,
	[MarketID]					bigint				not null,
	[CustomerID]				bigint				not null,
	[Value]						decimal(28, 2)		default 0,
	[SourceLoadDateTime]		datetime			null,
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_qualitiesdomestictran_unique_qualitiesdomestictranid
on [fact].[QualitiesDomesticTran] ([QualitiesDomesticTranID])

create nonclustered index ncidx_qualitiesdomestictran_trandate
on [fact].[QualitiesDomesticTran] ([TranDate])




