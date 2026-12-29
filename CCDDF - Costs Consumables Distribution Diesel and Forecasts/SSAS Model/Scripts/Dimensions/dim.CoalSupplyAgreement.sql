set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[CoalSupplyAgreement]
create table [dim].[CoalSupplyAgreement](
	[CoalSupplyAgreementID]	bigint identity(1,1) primary key,
	[ContractualAgreement]	nvarchar(200)		not null,
	[AgreementShort]		nvarchar(20)		not null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_coalsupplyagreement_unique_coalsupplyagreementid
on [dim].[CoalSupplyAgreement] ([CoalSupplyAgreementID])

create nonclustered index incx_coalsupplyagreement_contractual_agreement
on [dim].[CoalSupplyAgreement] ([ContractualAgreement])

create nonclustered index incx_coalsupplyagreement_agreement_short
on [dim].[CoalSupplyAgreement] ([AgreementShort])


--insert into [dim].[Agreements](
--[AgreementCode], [AgreementName])
--select 'PEN' ,	'Penalty'
--union all select 'PM'	 ,'Premium Maximum'
--union all select 'PT'	 ,'Premium Trigger'
--union all select 'REJ' ,	'Rejection'
--union all select 'TGT' ,	'Target'
