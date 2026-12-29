insert into [staging].[OrderEfficiency] (
			[AUFNR]	
			,[KTEXT]	
			,[ERDAT]	
			,[GSTRP]	
			,[PLNNR]	
			,[KTSCH]	
			,[LTXA1]	
			,[VORNR]	
			,[ARBEI]	
			,[ARBEH]	
			,[ISMNW]	
			,[TXT30P]
			,[UDATEP]
			,[UTIMEP]
			,[TXT30C]
			,[UDATEC]
			,[UTIMEC])
select				 O.[AUFNR]		--[Order]							
					,O.[KTEXT]		--[Description]					
					,O.[ERDAT]		--[Created On]					
					,H.[GSTRP]		--[Basic Start Date]				
					,H.[PLNNR]		--[Group]							
					,V.[KTSCH]		--[Standard Text Key]				
					,V.[LTXA1]		--[Operation Short Text]			
					,V.[VORNR]		--[Activity]						
					,A.[ARBEI]		--[Work]							
					,A.[ARBEH]		--[Units]							
					,A.[ISMNW]		--[Actual Work]					
					,StatusP		--[Printed Status]
					,PrintedDate	--[Printed Date]
					,PrintedTime	--[Printed Time]
					,StatusC		--[Confirmed Status]
					,ConfirmedDate	--[Confirmed Date]
					,ConfirmedTime	--[Confirmed Time]
from				 [dbo].[AUFK] O						-- Order Master
left outer join		 [dbo].[AFKO] H						-- Order Header
   on				 O.[AUFNR]	=		H.[AUFNR]
left outer join		 [dbo].[AFVC] V						-- operation data
   on				 H.[BEDID]	=		V.[BEDID]
left outer join		 [dbo].[VIAUF_AFVC] A				-- detailed operation and activity data for production, maintenance, and process orders
   on				 O.[AUFNR]	=		A.[AUFNR]
left outer join		(select		[L].[OBJNR], [T].[TXT30] StatusP, [L].[UDATE] PrintedDate, [L].[UTIME] PrintedTime, cast((concat([L].[UDATE],' ',[L].[UTIME])) as datetime) PrintedDateTime
					from		[dbo].[JCDS] L
					inner join	[dbo].[TJ02T] T
					   on		[L].[STAT] = [T].[ISTAT]
					 where		[L].[STAT] = 'I0007'
					) P
   on				O.[OBJNR]	=	[P].[OBJNR]
left outer join		(select		[L].[OBJNR], [T].[TXT30] StatusC, [L].[UDATE] ConfirmedDate, [L].[UTIME] ConfirmedTime, cast((concat([L].[UDATE],' ',[L].[UTIME])) as datetime) ConfirmedDateTime
					from		[dbo].[JCDS] L
					inner join	[dbo].[TJ02T] T
					   on		[L].[STAT] = [T].[ISTAT]
					where		[L].[STAT] = 'I0009'
					) C
   on				O.[OBJNR]	=	[C].[OBJNR]
where				H.[PLNNR]   in	('CWSLINE', 'CWSMANU', 'CWSWALK')


