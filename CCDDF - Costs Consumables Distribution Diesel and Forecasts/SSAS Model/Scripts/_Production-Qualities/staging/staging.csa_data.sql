set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[CSA_data]
create table [staging].[CSA_data](
	[CSADataID]					bigint identity(1,1) primary key,
	[BU]							nvarchar(100)		null,
	[Product]					nvarchar(100)		null,
	[Quality]					nvarchar(100)		null,
	[ContractualAgreement]	nvarchar(200)		null,
	[Market]						nvarchar(100)		null,
	[Customer]					nvarchar(200)		null,
	[Value]						decimal(28, 2)		default 0,
	[LoadDateTime]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_csa_data_unique_csadataid
on [staging].[csa_data] ([CSADataID])

create nonclustered index incx_csa_data_bu
on [staging].[csa_data] ([BU])

create nonclustered index incx_csa_data_product
on [staging].[csa_data] ([Product])

create nonclustered index incx_csa_data_quality
on [staging].[csa_data] ([Quality])

create nonclustered index incx_csa_data_contractualagreement
on [staging].[csa_data] ([ContractualAgreement])

create nonclustered index incx_csa_data_market
on [staging].[csa_data] ([Market])

create nonclustered index incx_csa_data_customer
on [staging].[csa_data] ([Customer])
