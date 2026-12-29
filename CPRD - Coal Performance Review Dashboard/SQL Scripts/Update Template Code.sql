
update	[staging].[CPDValidatedData]
set		[Factor]			=	case when isnull(T.[Factor],1) = 0 then 1 else isnull(T.[Factor],1) end,
			[RawAmount]		=	[Amount] * case when isnull(T.[Factor],1) = 0 then 1 else isnull(T.[Factor],1) end,
			[TemplateCode]	=	concat(cast(year([staging].[CPDValidatedData].[LoadDateTime]) as nvarchar(4)),
									case when len(month([staging].[CPDValidatedData].[LoadDateTime])) = 1 then '0' else '' end, cast(month([staging].[CPDValidatedData].[LoadDateTime]) as nvarchar(2)),
									case when len(day([staging].[CPDValidatedData].[LoadDateTime])) = 1 then '0' else '' end, cast(day([staging].[CPDValidatedData].[LoadDateTime]) as nvarchar(2)),
									case when len(datepart(hour,([staging].[CPDValidatedData].[LoadDateTime]))) = 1 then '0' else '' end, cast(datepart(hour,([staging].[CPDValidatedData].[LoadDateTime])) as nvarchar(2)),
									case when len(datepart(minute,([staging].[CPDValidatedData].[LoadDateTime]))) = 1 then '0' else '' end, cast(datepart(minute,([staging].[CPDValidatedData].[LoadDateTime])) as nvarchar(2)))
from		[staging].[CPDValidatedData]
left outer join [fact].[CPDTemplate] T
			on	[staging].[CPDValidatedData].[RowNumber] = T.RowNumber13