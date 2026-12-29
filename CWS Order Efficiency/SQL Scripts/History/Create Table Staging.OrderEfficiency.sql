create table	[staging].[OrderEfficiency] (
				[OrderEfficiencyID]		bigint identity(1,1) primary key,
				[AUFNR]					nvarchar(12)		null,
				[KTEXT]					nvarchar(40)		null,
				[ERDAT]					nvarchar(10)		null,
				[GSTRP]					nvarchar(10)		null,
				[PLNNR]					nvarchar(8)			null,
				[KTSCH]					nvarchar(7)			null,
				[LTXA1]					nvarchar(40)		null,
				[VORNR]					nvarchar(4)			null,
				[ARBEI]					decimal(28,1)		null,
				[ARBEH]					nvarchar(3)			null,
				[ISMNW]					decimal(28,3)		null,
				[TXT30P]				nvarchar(30)		null,
				[UDATEP]				nvarchar(10)		null,
				[UTIMEP]				nvarchar(8)			null,
				[TXT30C]				nvarchar(30)		null,
				[UDATEC]				nvarchar(10)		null,
				[UTIMEC]				nvarchar(8)			null,
				[LOADDATE]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_orderefficiency_unique_orderefficiencyid 
on [staging].[OrderEfficiency] ([OrderEfficiencyID])












