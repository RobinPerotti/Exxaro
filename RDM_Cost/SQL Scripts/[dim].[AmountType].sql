set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[AmountType](
			[AmountTypeID]				bigint identity(1,1) primary key,
			[AmountTypeName]			nvarchar(255) not null,
) on [PRIMARY]
go			

create unique index idx_amounttype_unique_amounttypeid 
on [dim].[AmountType] ([AmountTypeID])

create index idx_amounttype_amounttypename
on [dim].[AmountType] ([AmountTypeName])


--insert into [dim].[AmountType]
--(AmountTypeName)
--SELECT [Amount_Type_Name]
--  FROM [dbo].[Dim_Amount_Type]