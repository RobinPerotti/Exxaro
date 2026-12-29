set ansi_nulls on
go
set quoted_identifier on
go

create procedure	[staging].[CPRD_Get_Excel_Ingestion_Variables]
						(
						@BaseDate         datetime             -- default getdatet()
                 ,@ReplaceExisting  int         =  1     -- 0 - Dont Replace, 1 - Delete old Postings and Re-Insert.
                  )                                         
as
begin
/* Initiation Of Process */
	set nocount on;

      /*	**************************************************************************************************************************	*/
      /*	NAME:          [staging].[CPRD_Get_Excel_Ingestion_Variables]        	(CPRD - HFM Excel Monthly Ingestion)					*/
      /*	PURPOSE:       Based on the System Dat Genrate and Supply Variables for CPRD Ingestion.								            */
      /*	**************************************************************************************************************************	*/
      /*	AUTHOR:        Robin Perotti																																*/
      /*	CREATED:       2026-09-17																																	*/
      /*	**************************************************************************************************************************	*/
      /*	DEPENDENCIES:  XX Coal Performance Dashboard Data XXXXXXX YEAR (incl FCXX) Values.xlsx	(Teams Share)								*/
      /*						XX Performance Overview ROCE and WC XXXXXXX YEAR Values.xlsx (Teams Share)												*/
      /*	               [fact].[CPDTemplate]				[staging].[CPDRawData]  [dbo].[ProcessLog]												*/
      /*	               [staging].[CPDValidatedData]                          [dbo].[ProcessLogStep]											*/
      /*	**************************************************************************************************************************	*/             
      /*	PARAMETERS:		@BaseDate - Optional - System Date - If Not Supplied - getdate()			                                    */             
      /*	USAGE:			exec [staging].[CPRD_Get_Excel_Ingestion_Variables] @BaseDate, 					                                 */ 
      /*	==========================================================================================================================	*/          
      /*	MODIFICATION HISTORY:																																		*/          
      /*	Date				|	Developer						|	Description																						*/          
      /*	-------------- |----------------------------	|----------------------------------------------------------------------------	*/          
      /*	2026-09-17		|	Robin Perotti					|	Initial creation.																				*/          
      /*	**************************************************************************************************************************	*/       
      
 /* <><><><><><><><><> DEFINE AND SET PARAMETERS <><><><><><><><><> */
   begin

               /* ???????????????? DECLARE AND SET PARAMETERS ???????????????? */
               declare     @CurrentProc            nvarchar(500)     =  concat(quotename(object_schema_name(@@procid)),'.',quotename(object_name(@@procid)))
               declare     @SourceURL              nvarchar(1000)    =  'https://exxaro.sharepoint.com/:f:/s/FinancialData/IgC5Uh_8BEalR40wbhO0SDZpAQ3417xVglfl382oYXjDHwU?e=LYimD1'
                          ,@SourceFileName         nvarchar(1000)    =  ''
                          ,@SourceROCEFileName     nvarchar(1000)    =  ''
                          ,@LocalPath              nvarchar(200)     =  'F:\Development\CPRD\'     -- Production Path - 'F:\Production\DataIsKing\CoalPerformance\'
                          ,@FullSourcePath         nvarchar(1000)
                          ,@FullDestinationPath    nvarchar(1000)
                          ,@ROCESourcePath         nvarchar(1000)
                          ,@ROCEDestinationPath    nvarchar(1000)
                          ,@FinancialYear		      int		         -- Financial Year for the Ingestion From FileName
                          ,@FinancialYearTxt       nvarchar(4)
                          ,@FinancialPeriod		   int		         -- Financial Period for the Ingestion From FileName
                          ,@FinancialPeriodTxt     nvarchar(2)		   
                          ,@Scenario			      nvarchar(15)	=  'Forecast'   -- Actual, Budget, Forecast From @ScenarioList or From FileName
                          ,@ScenarioSub		      nvarchar(15)		            -- Forecast_1 - 12 @ScenarioList 
                          ,@ScenarioCode           nvarchar(10)
                          ,@ScenarioSubCode        nvarchar(10)
                          ,@ScenarioList           nvarchar(1000)
                          ,@Worksheet              nvarchar(50)
                          ,@ValidationStatus       int               =  1
               declare     @MonthName              nvarchar(25)
      
               -- Declare Process Log Header Parameters
               declare     @ProcessName            nvarchar(256)  =  'exec '+ @CurrentProc
                          ,@ProcessDescription     nvarchar(4000) =  'Using the BaseDate Parameter, Generate the FileName to Import, as well as the Work Sheet Name.'	
                          ,@ProcessStartDatetime   datetime       =  getdate()				
                          ,@ProcessStartStep       int            =  1				
                          ,@ProcessUser            nvarchar(200)  =  current_user
                          ,@ProcessLogID           bigint                         

               -- Declare Process Log Step Parameters
               declare     @StepName               nvarchar(256)  =  ''
                          ,@StepDesc               nvarchar(max)  =  ''
                          ,@Comment                nvarchar(max)  =  ''
                          ,@Status                 int            =  1                    -- 1 = In Process, 2 = Failed, 3 = Completed Successfully
                          ,@StartDatetime          datetime       =  @ProcessStartDatetime
                          ,@EndDatetime            datetime       =  null
                          ,@RowsInserted           int            =  0
                          ,@RowsUpdated            int            =  0
                          ,@RowsDeleted            int            =  0
                          ,@StepNo                 int            =  0
                          ,@StepID                 int
      
                           -- Set Deafults if not supplied
                           if isnull(@BaseDate,'') =  ''
                                 begin
                                       select   @BaseDate         =  getdate()
                                 end

                           if isnull(@ReplaceExisting,9) =  9
                                 begin
                                      set      @ReplaceExisting   =  0
                                 end

   /* <><><><><><><><><> DEFINE AND SET PARAMETERS <><><><><><><><><> */
   end


         /* <><><><><><><><><> CREATE PROCESS LOG HEADER <><><><><><><><><> */
         begin
         --       Create Log Header for the Process
         exec     [dbo].[ProcessLog_Save] @ProcessName, @ProcessDescription, @ProcessStartDatetime, @ProcessStartStep, @ProcessUser, @ProcessLogID output

         if @StepNo = 0
            /* 11111111111111111 VALIDATE & SET PARAMETERS 11111111111111111 */
            begin
                  -- Set Details for Next Step
                  select   @StepName      =  'STEP 1 - VALIDATE & SET PARAMETERS',
                           @StepDesc      =  'Check Supplied Parameters check if valid and Declare and Set remaining Parameters.',
                           @Comment       =  '',
                           @Status        =  1,    -- In Progress
                           @StartDatetime =  getdate(),
                           @EndDatetime   =  null,
                           @RowsInserted  =  0,
                           @RowsUpdated   =  0,
                           @RowsDeleted   =  0,
                           @StepNo        =  @StepNo + 1
                  set      @Comment       =  @Comment + concat('Validation Initiated for Step ',cast(@StepNo as nvarchar(4))) + char(13) + char(10)
                  
                  /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
                  -- Create Log Step
                  exec      [dbo].[ProcessLogStep_Save]  @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @StartDatetime, @EndDatetime,   
                                                         @RowsInserted, @RowsUpdated, @RowsDeleted, @StepNo, @StepID output



                  if ((isnull(@SourceFileName,'') =  '') and (@ReplaceExisting = 1))
                           begin
                              /* File Name Components --'|##| Coal Performance Dashboard Data |#####| |####| (incl FC|#|) Values.xlsx' 
                              -- |#|            - Month Number after "FC" The Default Forecast To be Loaded.
                              -- |##|           - 2 digit Text Representation of Current Period
                              -- |####|         - Financial Year
                              -- |#####|        - Month Name */                             
                              -- Set The File Name to Template Filename
                              set      @SourceFileName      =  '|##| Coal Performance Dashboard Data |#####| |####| (incl FC|#|) Values.xlsx'
                              
                              -- Set the FinancialYear and FinancialPeriod Number to Current Month
                              select   @FinancialYear       =  year(@BaseDate),		   
                                       @FinancialPeriod     =  month(@BaseDate)	
                                       
                              select   @FinancialYearTxt    =  cast(@FinancialYear as nvarchar(4)),
                                       @FinancialPeriodTxt  =  concat(case when len(@FinancialPeriod) = 1 then '0' else '' end ,cast(@FinancialPeriod as nvarchar(2)))
                               
                              set      @ScenarioSubCode     =  concat('FC',cast(@FinancialPeriod as nvarchar(2)))
                              set      @Worksheet           =  @ScenarioSubCode

                              -- Set the Month Name From the Curent Period Number.
                              select   @MonthName           =  case @FinancialPeriod   when  1  then     'January'
                                                                                       when  2  then     'February'
                                                                                       when  3  then     'March'
                                                                                       when  4  then     'April'
                                                                                       when  5  then     'May'
                                                                                       when  6  then     'June'
                                                                                       when  7  then     'July'
                                                                                       when  8  then     'August' 
                                                                                       when  9  then     'September'
                                                                                       when  10 then     'October'
                                                                                       when  11 then     'November' 
                                                                                       else              'December'  end
                                 
                              -- |##|     - Replace The first two Charcters with the Text Month Number
                              select   @SourceFileName      =  replace(@SourceFileName, '|##|' ,   @FinancialPeriodTxt)

                              -- |#|      - Replace The last Charcter with the Month Number 
                              select   @SourceFileName      =  replace(@SourceFileName, '|#|' ,    cast(@FinancialPeriod as nvarchar(2)))

                              -- |####|   - Replcae the Four Characters with the Financial Year
                              select   @SourceFileName      =  replace(@SourceFileName, '|####|',  @FinancialYearTxt)
                              
                              -- |#####|  - Replace the 5 Hashes with the Month Name
                              select   @SourceFileName      =  replace(@SourceFileName, '|#####|', @MonthName)

                        end
                      
                        -- If No SourceFileName Throw Error and Exit
                        if isnull(@SourceFileName,'')   =  ''
                              begin 
                                    -- Close Step and Write Error
                                    select @EndDatetime = getdate(), @Comment = 'Parameter For Source File Name was not supplied.'
                                    ;throw 51000, 'The parameter @SourceFileName cannot be NULL.', 1;
                                 return; 
                              end 
                     
                     -- Set Scenario From FileName if Blank
                     if ((isnull(@ScenarioList,'') = '') and isnull(@ScenarioCode,'') <> '')
                              begin 
                                    select      @ScenarioList        =  [Sc].[Scenario],
                                                @ScenarioSub         =  [SS].[Scenario],
                                                @Scenario            =  [Sc].[Scenario]
                                    from        [dim].[ScenarioDetail] (nolock) [SS]
                                    inner join  [dim].[Scenario] (nolock) [Sc]
                                       on       [SS].[ScenarioID]    =  [Sc].[ScenarioID]
                                    where       [SS].[ScenarioCode]  =  @ScenarioSubCode
                              end 

                  /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
                  -- End the Open Process Step
                  select      @Status        =  3,    -- Complete
                              @EndDatetime   =  getdate(),
                              @Comment       =  @Comment + cast(@StepNo as nvarchar(10)) + ' - Completed Successfully.'

                  exec        [dbo].[ProcessLogStep_Update] @StepID, @Status, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Comment

            /* 11111111111111111 STEP 1 - VALIDATE & SET PARAMETERS 11111111111111111 */
            end

         if @StepNo = 1
            /* 22222222222222222 STEP 2 - VALIDATE & SET ROCE PARAMETERS 22222222222222222 */
            begin
                  -- Set Details for Next Step
                  select   @StepName      =  'STEP 2 - VALIDATE & SET PARAMETERS',
                           @StepDesc      =  'Check Supplied Parameters check if valid and Declare and Set remaining Parameters for ROCE/WC.',
                           @Comment       =  '',
                           @Status        =  1,    -- In Progress
                           @StartDatetime =  getdate(),
                           @EndDatetime   =  null,
                           @RowsInserted  =  0,
                           @RowsUpdated   =  0,
                           @RowsDeleted   =  0,
                           @StepNo        =  @StepNo + 1
                  set      @Comment       =  @Comment + concat('Validation Initiated for Step ',cast(@StepNo as nvarchar(4))) + char(13) + char(10)
                  
                  /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
                  -- Create Log Step
                  exec      [dbo].[ProcessLogStep_Save]  @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @StartDatetime, @EndDatetime,   
                                                         @RowsInserted, @RowsUpdated, @RowsDeleted, @StepNo, @StepID output

                           begin
                              /* File Name Components --'|##| Coal Performance Dashboard Data |#####| |####| (incl FC|#|) Values.xlsx' 
                              -- |#|            - Month Number after "FC" The Default Forecast To be Loaded.
                              -- |##|           - 2 digit Text Representation of Current Period
                              -- |####|         - Financial Year
                              -- |#####|        - Month Name */                             
                              -- Set The File Name to Template Filename
                              set      @SourceROCEFileName  =  '|##| Performance overview ROCE and WC |#####| |####| Values.xlsx'
                              
                              -- Set the FinancialYear and FinancialPeriod Number to Current Month
                              select   @FinancialYear       =  year(@BaseDate),		   
                                       @FinancialPeriod     =  month(@BaseDate)	
                                       
                              select   @FinancialYearTxt    =  cast(@FinancialYear as nvarchar(4)),
                                       @FinancialPeriodTxt  =  concat(case when len(@FinancialPeriod) = 1 then '0' else '' end ,cast(@FinancialPeriod as nvarchar(2)))

                              -- Set the Month Name From the Curent Period Number.
                              select   @MonthName           =  case @FinancialPeriod   when  1  then     'January'
                                                                                       when  2  then     'February'
                                                                                       when  3  then     'March'
                                                                                       when  4  then     'April'
                                                                                       when  5  then     'May'
                                                                                       when  6  then     'June'
                                                                                       when  7  then     'July'
                                                                                       when  8  then     'August' 
                                                                                       when  9  then     'September'
                                                                                       when  10 then     'October'
                                                                                       when  11 then     'November' 
                                                                                       else              'December'  end
                                 
                              -- |##|     - Replace The first two Charcters with the Text Month Number
                              select   @SourceROCEFileName  =  replace(@SourceROCEFileName, '|##|' ,   @FinancialPeriodTxt)

                              -- |####|   - Replcae the Four Characters with the Financial Year
                              select   @SourceROCEFileName  =  replace(@SourceROCEFileName, '|####|',  @FinancialYearTxt)
                              
                              -- |#####|  - Replace the 5 Hashes with the Month Name
                              select   @SourceROCEFileName  =  replace(@SourceROCEFileName, '|#####|', @MonthName)

                        end
                        
                        begin
                              select   @FullSourcePath      =  concat(@SourceURL,@SourceFileName)
                              select   @FullDestinationPath =  concat(@SourceURL,@SourceFileName)
                              select   @ROCESourcePath      =  concat(@SourceURL,@SourceFileName)
                              select   @ROCEDestinationPath =  concat(@SourceURL,@SourceFileName)
                        end

                        -- If No SourceFileName Throw Error and Exit
                        if isnull(@SourceROCEFileName,'')   =  ''
                              begin 
                                    -- Close Step and Write Error
                                    select @EndDatetime = getdate(), @Comment = 'Parameter For Source File Name was not supplied.'
                                    ;throw 51000, 'The parameter @SourceROCEFileName cannot be NULL.', 1;
                                 return; 
                              end 

                  /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
                  -- End the Open Process Step
                  select      @Status        =  3,    -- Complete
                              @EndDatetime   =  getdate(),
                              @Comment       =  @Comment + cast(@StepNo as nvarchar(10)) + ' - Completed Successfully.'

                  exec        [dbo].[ProcessLogStep_Update] @StepID, @Status, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Comment

            /* 22222222222222222 STEP 2 - VALIDATE & SET ROCE PARAMETERS 22222222222222222 */
            end

        /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Complete Process ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
         select      @Status           =  3, 
                     @Comment          =  'Completed Successfully',
                     @EndDatetime      =  getdate()
                     
         select      @RowsInserted     =  sum([InsertedRows]),
                     @RowsUpdated      =  sum([UpdatedRows]),
                     @RowsDeleted      =  sum([DeletedRows])
         from        [dbo].[ProcessLogStep] (nolock)
         where       [ProcessLogID]    =  @ProcessLogID

         --          Complete Last Step
         exec        [dbo].[ProcessLog_Update]  @ProcessLogID, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Status, @Comment

         /* <><><><><><><><><> COMPLETE PROCE                     SS LOG HEADER <><><><><><><><><> */
         end
            
            -- Return Required Variables
         select       @SourceURL                [SourceUrl]
                     ,@SourceFileName           [SourceFileName]
                     ,@FullSourcePath           [FullSourcePath]     
                     ,@FullDestinationPath      [FullDestinationPath]
                     ,@ROCESourcePath           [ROCESourcePath]     
                     ,@ROCEDestinationPath      [ROCEDestinationPath]
                     ,@FinancialYear            [FinancialYear]     
                     ,@FinancialPeriod          [FinancialPeriod]   
                     ,@FinancialYearTxt         [FinancialYearTxt]  
                     ,@FinancialPeriodTxt       [FinancialPeriodTxt]
                     ,@                         [ScenarioSubCode]   
                     ,@MonthName                [FullMonthName]
                     ,@LocalPath                [LocalPath]
                     ,@Worksheet                [WorkSheet]

/* Completion Of Process */
end