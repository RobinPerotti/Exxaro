create function [dbo].[fn_CWS_Order_Efficiency]
    (
        @FromDate                   date
    )
    returns @CWS_Order_Efficiency   table
                (
                    [Order]						nvarchar(12)    null
                   ,[Description]				nvarchar(40)    null
                   ,[Created On]				nvarchar(10)    null
                   ,[Basic Start Date]			nvarchar(10)    null
                   ,[Group]						nvarchar(8)     null
                   ,[Standard Text Key]			nvarchar(7)     null
                   ,[Operation Short Text]		nvarchar(40)    null
                   ,[Activity]					nvarchar(4)     null
                   ,[Work]						decimal(28,1)   null
                   ,[Units]						nvarchar(3)     null
                   ,[Actual Work]				decimal(28,3)   null
                   ,[Printed Status]            nvarchar(30)    null
                   ,[Printed Date]              nvarchar(10)    null
                   ,[Printed Time]              nvarchar(8)     null
                   ,[Confirmed Status]          nvarchar(30)    null
                   ,[Confirmed Date]            nvarchar(10)    null
                   ,[Confirmed Time]            nvarchar(8)     null
                )
    as
    begin

            /*	************************************************************************************************************** */
            /*		NAME:	    [dbo].[fn_CWS_Order_Efficiency]												                   */
            /*		PURPOSE:	Returns Workshop Order Efficiency Data.												           */
            /*	************************************************************************************************************** */
            /*		AUTHOR:	    Robin Perotti												                                   */
            /*		CREATED	    2026/07/03												                                       */
            /*	************************************************************************************************************** */
            /*		DEPENDENCIES:	SAP Data Relating to Orders and Workshop Details	                                       */
            /*		LAKE_SAP_ECC  	[dbo].[AUFK]  						Order Master                                           */
            /*			            [dbo].[AFKO]  						Order Header                                           */
            /*			            [dbo].[AFVC]  						Operation Data                                         */
            /*						[dbo].[VIAUF_AFVC] 				    Work - Plan Information                                */
            /*						[dbo].[JEST]                        Individual Object Statuses                             */
            /*						[dbo].[TJ02T]                       User Status Descriptions                               */
            /*						[dbo].[JCDS]                        Historical Log Data                                    */
            /*	************************************************************************************************************** */
            /*		PARAMETERS:	    @From Date  - If Not Supplied All Records are included.									   */
            /*		USAGE:	        select * from [dbo].[fn_CWS_Order_Efficiency](null)										   */
            /*		RETURNS:	    [Order], [Description], [Created On], [Basic Start Date], [Group], [Standard Text Key],    */
            /*                      [Operation Short Text], [Activity], [Work], [Units], [Actual Work], [Printed Status],      */
            /*                      [Printed Date], [Printed Time], [Confirmed Status], [Confirmed Date], [Confirmed Time]	   */
            /*	============================================================================================================== */
            /*		MODIFICATION HISTORY:													                                   */
            /*		Date	    Developer			    Description									                           */
            /*	-------------------------------------------------------------------------------------------------------------- */
            /*		2026/06/16	Robin Perotti			Initial Creation                                                       */
            /*	************************************************************************************************************** */
                                                                                                                            
                                                                                                                            

            if isnull(@FromDate,'') =   ''
                begin
                    select  @FromDate   =   cast(min([ERDAT]) as date)
                    from    [dbo].[AUFK]
                end

                    -- Insert Requited Data
                    insert into @CWS_Order_Efficiency
                                        (
                                         [Order]					
                                        ,[Description]			
                                        ,[Created On]			
                                        ,[Basic Start Date]		
                                        ,[Group]					
                                        ,[Standard Text Key]		
                                        ,[Operation Short Text]	
                                        ,[Activity]				
                                        ,[Work]					
                                        ,[Units]					
                                        ,[Actual Work]			
                                        ,[Printed Status]        
                                        ,[Printed Date]          
                                        ,[Printed Time]          
                                        ,[Confirmed Status]      
                                        ,[Confirmed Date]        
                                        ,[Confirmed Time]        
                                        )
                    select				 O.[AUFNR]		[Order]							
					                    ,O.[KTEXT]		[Description]					
					                    ,O.[ERDAT]		[Created On]					
					                    ,H.[GSTRP]		[Basic Start Date]				
					                    ,H.[PLNNR]		[Group]							
					                    ,V.[KTSCH]		[Standard Text Key]				
					                    ,V.[LTXA1]		[Operation Short Text]			
					                    ,V.[VORNR]		[Activity]						
					                    ,A.[ARBEI]		[Work]							
					                    ,A.[ARBEH]		[Units]							
					                    ,A.[ISMNW]		[Actual Work]					
					                    ,StatusP		[Printed Status]
					                    ,PrintedDate	[Printed Date]
					                    ,PrintedTime	[Printed Time]
					                    ,StatusC		[Confirmed Status]
					                    ,ConfirmedDate	[Confirmed Date]
					                    ,ConfirmedTime	[Confirmed Time]
                    from				 [dbo].[AUFK] O						-- Order Master
                    left outer join		 [dbo].[AFKO] H						-- Order Header
                       on				 O.[AUFNR]	=		H.[AUFNR]
                    left outer join		 [dbo].[AFVC] V						-- operation data
                       on				 H.[BEDID]	=		V.[BEDID]
                    left outer join		 [dbo].[VIAUF_AFVC] A				-- detailed operation and activity data for production, maintenance, and process orders
                       on				 O.[AUFNR]	=		A.[AUFNR]
                    left outer join		(select		[J].[OBJNR], [T].[TXT30] StatusP, [L].[UDATE] PrintedDate, [L].[UTIME] PrintedTime, cast((concat([L].[UDATE],' ',[L].[UTIME])) as datetime) PrintedDateTime
					                     from		[dbo].[JEST] J
					                     inner join	[dbo].[TJ02T] T
					                        on		[J].[STAT] = [T].[ISTAT]
					                     inner join	[dbo].[JCDS] L
					                        on		[J].[STAT] = [L].[STAT]
					                       and		[J].[OBJNR] = [L].[OBJNR]
					                       and		[J].[CHGNR] = [L].[CHGNR]
					                     where		[J].[STAT] = 'I0007'
					                    ) P
                       on				O.[OBJNR]	=	[P].[OBJNR]
                    left outer join		(select		[J].[OBJNR], [T].[TXT30] StatusC, [L].[UDATE] ConfirmedDate, [L].[UTIME] ConfirmedTime, cast((concat([L].[UDATE],' ',[L].[UTIME])) as datetime) ConfirmedDateTime
					                     from		[dbo].[JEST] J
					                     inner join	[dbo].[TJ02T] T
					                        on		[J].[STAT] = [T].[ISTAT]
					                     inner join	[dbo].[JCDS] L
					                        on		[J].[STAT] = [L].[STAT]
					                       and		[J].[OBJNR] = [L].[OBJNR]
					                       and		[J].[CHGNR] = [L].[CHGNR]
					                     where		[J].[STAT] = 'I0009'
					                    ) C
                       on				O.[OBJNR]	=	[C].[OBJNR]
                    where               O.[ERDAT]   >=  @FromDate
    
    return

end
