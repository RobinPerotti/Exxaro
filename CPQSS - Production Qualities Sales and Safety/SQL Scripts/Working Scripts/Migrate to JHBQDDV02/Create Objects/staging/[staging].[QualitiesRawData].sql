set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[QualitiesRawData](
	[QualitiesRawDataID]	bigint identity(1,1) not null,
	[RBCTDestinationDate]	datetime			not null,
	[BU]					nvarchar(10)		not null,
	[Category]				nvarchar(100)		not null,
	[TrainNo]				nvarchar(100)		not null,
	[Ash]					float				null,
	[Sulphur]				float				null,
	[TotalMoisture]			float				null,
	[CV]					float				null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

