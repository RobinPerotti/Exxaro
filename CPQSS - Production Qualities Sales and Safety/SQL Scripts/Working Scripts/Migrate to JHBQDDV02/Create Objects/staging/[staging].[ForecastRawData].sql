
set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[ForecastRawData](
	[FcstRawDataID]				bigint identity(1,1) not null,
	[Scenario]					nvarchar(15)		null,
	[Year]						nvarchar(4)			null,
	[Version]					nvarchar(15)		null,
	[Entity]					nvarchar(10)		null,
	[Entity_Alias]				nvarchar(85)		null,
	[Account]					nvarchar(15)		null,
	[Account_Alias]				nvarchar(85)		null,
	[Customer]					nvarchar(15)		null,
	[ProductServices]			nvarchar(25)		null,
	[PlanElement]				nvarchar(15)		null,
	[Currency]					nvarchar(5)			null,
	[Jan]						decimal(28,2)		default 0,
	[Feb]						decimal(28,2)		default 0,
	[Mar]						decimal(28,2)		default 0,
	[Apr]						decimal(28,2)		default 0,
	[May]						decimal(28,2)		default 0,
	[Jun]						decimal(28,2)		default 0,
	[Jul]						decimal(28,2)		default 0,
	[Aug]						decimal(28,2)		default 0,
	[Sep]						decimal(28,2)		default 0,
	[Oct]						decimal(28,2)		default 0,
	[Nov]						decimal(28,2)		default 0,
	[Dec]						decimal(28,2)		default 0,
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
GO


