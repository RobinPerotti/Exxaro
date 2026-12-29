
set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[PeriodRefernce](
		[PeriodRefID]			int identity(1,1) primary key,
		[PeriodRef]				int				null,
		[Year]					int				null,
		[Quarter Ref]			int				null,
		[6Month Ref]			int				null,
		[MonthNo]				int				null,
		[QuarterNo]				int				null,
		[6Month No]				int				null,
		[Month Year]			nvarchar(15)	null,
		[Year Quarter]			nvarchar(15)	null,
		[6Month Year]			nvarchar(50)	null,
		[Short Month Year]		nvarchar(15)	null,
		[Short Year Quarter]	nvarchar(15)	null,
		[Short 6Month Year]		nvarchar(30)	null,
		[Month]					nvarchar(2)		null,
		[Quarter]				nvarchar(2)		null,
		[Month Start]			datetime		null,
		[Month End]				datetime		null,
		[Quarter Start]			datetime		null,
		[Quarter End]			datetime		null,
		[6Month Start]			datetime		null,
		[6Month End]			datetime		null,
		[Year Start]			datetime		null,
		[Year End]				datetime		null,
) on [PRIMARY]
go

create unique index idx_periodrefernce_unique_periodrefid
on [dim].[PeriodRefernce] ([PeriodRefID])


