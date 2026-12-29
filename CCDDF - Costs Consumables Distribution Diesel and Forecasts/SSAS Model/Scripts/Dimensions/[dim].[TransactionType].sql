set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[TransactionType](
	[TransactionTypeID]		bigint identity(1,1) primary key,
	[TransactionTypeCode]	nvarchar(10)	not null,
	[TransactionType]			nvarchar(50)	not null,
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_transactiontype_unique_transactiontypeid 
on [dim].[TransactionType] ([TransactionTypeID])

create nonclustered index ncidx_transactiontype_transactiontypecode
on [dim].[TransactionType] ([TransactionTypeCode])

create nonclustered index ncidx_transactiontype_transactiontype
on [dim].[TransactionType] ([TransactionType])
