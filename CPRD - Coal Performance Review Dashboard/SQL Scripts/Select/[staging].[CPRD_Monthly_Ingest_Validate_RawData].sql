set ansi_nulls on
go
set quoted_identifier on
go

create procedure	[staging].[CPRD_Monthly_Ingest_Validate_RawData]
						(
						@SourceFileName         nvarchar(1000),   -- File Name - Uaed to Set Details for Proxess.
                  @ScenarioList           nvarchar(1000),   -- Comma Sperated Values of Scenarios/WorkSheets to Load
                  @ReplaceExisting        int               -- 0 = Dont Replace, 1 = Delete if Exists and Re-Insert.
                  )                                         
as
begin
/* Initiation Of Process */
	set nocount on;

      /*	**************************************************************************************************************************	*/
      /*	NAME:          [staging].[CPRD_Monthly_Ingest_Validate_RawData]        																		*/
      /*	PURPOSE:       The Raw Data landed in CPDRawData, Apply Template and Vlidate against previous Loads.								*/
      /*	**************************************************************************************************************************	*/
      /*	AUTHOR:        Robin Perotti																																*/
      /*	CREATED:       2026-07-17																																	*/
      /*	**************************************************************************************************************************	*/
      /*	DEPENDENCIES:  XX Coal Performance Dashboard Data XXXXXXX YEAR (incl FCXX) Values.xlsx	(Teams Share)								*/
      /*						XX Performance Overview ROCE and WC XXXXXXX YEAR Values.xlsx (Teams Share)												*/
      /*	               [fact].[CPDTemplate]				[dbo].[ProcessLog]																            */
      /*	               [staging].[CPDValidatedData]  [dbo].[ProcessLogStep]															            */
      /*	**************************************************************************************************************************	*/             
      /*	PARAMETERS:		@SourceFileName - Required - Filename Sets the Year, Period and Default Scenario.			                  */             
      /*						@ScenarioList - Optional - Scenario/Worksheet List to be ingested. 											         */
      /*                @ReplaceExisting 0 = Fail If Year/Scenario Exists, 1 = Delete if Exists and Re-Insert.                      */
      /*	USAGE:			exec [staging].[CPRD_Monthly_Ingest_Validate_RawData] @SourceFileName, 'FC1,FC2,FC3,Budget', 1					*/ 
      /*	==========================================================================================================================	*/          
      /*	MODIFICATION HISTORY:																																		*/          
      /*	Date				|	Developer						|	Description																						*/          
      /*	-------------- |----------------------------	|----------------------------------------------------------------------------	*/          
      /*	2026-07-17		|	Robin Perotti					|	Initial creation.																				*/          
      /*	**************************************************************************************************************************	*/          
      /* ???????????????? DECLARE AND SET PARAMETERS ???????????????? */
      declare     @CurrentProc            nvarchar(500)     =  concat(quotename(object_schema_name(@@procid)),'.',quotename(object_name(@@procid)))
      declare     @SourceURL              nvarchar(1000)    =  'https://exxaro.sharepoint.com/:f:/s/FinancialData/IgC5Uh_8BEalR40wbhO0SDZpAQ3417xVglfl382oYXjDHwU?e=LYimD1'
                 ,@FinancialYear		      int		         -- Financial Year for the Ingestion From FileName
                 ,@FinancialYearTxt       nvarchar(4)
                 ,@FinancialPeriod		   int		         -- Financial Period for the Ingestion From FileName
                 ,@FinancialPeriodTxt     nvarchar(2)		   
                 ,@Scenario			      nvarchar(15)	   -- Actual, Budget, Forecast From @ScenarioList or From FileName
                 ,@ScenarioSub		      nvarchar(15)		-- Forecast_1 - 12 @ScenarioList 
                 ,@ScenarioCode           nvarchar(10)
                 ,@ScenarioSubCode        nvarchar(10)
                 ,@Worksheet              nvarchar(50)
                 ,@ValidationStatus       int               =  1
      declare     @Forecast               nvarchar(20)      = 'Forecast' 
                 ,@Budget                 nvarchar(20)      = 'Budget' 
                 ,@Actual                 nvarchar(20)      = 'Actual' 
                 ,@BaseDate               datetime          =  getdate()
                 ,@MonthName              nvarchar(25)
      -- Declare Process Log Header Parameters
      declare     @ProcessName            nvarchar(256)  =  'exec '+ @CurrentProc
                 ,@ProcessDescription     nvarchar(4000) =  'Remove Data for Selections if it Exists. Apply the CPD Template, Validate And insert into CPDValidated.'	
                 ,@ProcessStartDatetime   datetime       =  getdate()				
                 ,@ProcessStartStep       int            =  1				
                 ,@ProcessUser            nvarchar(200)  =  current_user
                 ,@ProcessLogID           bigint                         

      -- Declare Process Log Step Parameters
      declare     @StepName               nvarchar(256)  =  ''
                 ,@StepDesc               nvarchar(max)  =  ''
                 ,@Comment                nvarchar(max)  =  ''
                 ,@Status                 int            =  1      -- 1 = In Process, 2 = Failed, 3 = Completed Successfully
                 ,@StartDatetime          datetime       =  @ProcessStartDatetime
                 ,@EndDatetime            datetime       =  null
                 ,@RowsInserted           int            =  0
                 ,@RowsUpdated            int            =  0
                 ,@RowsDeleted            int            =  0
                 ,@StartStep              int	         =  1
                 ,@StepNo                 int            =  0
                 ,@StepID                 int

   /* <><><><><><><><><> CREATE PROCESS LOG HEADER <><><><><><><><><> */
   begin
         --       Create Log Header for the Process
         exec     [dbo].[ProcessLog_Save] @ProcessName, @ProcessDescription, @ProcessStartDatetime, @ProcessStartStep, @ProcessUser, @ProcessLogID output

         if @StepNo = 0
            /* 11111111111111111 VALIDATE & SET PARAMETERS 11111111111111111 */
            begin
                  -- Set Details for Next Step
                  select   @StepName      =  'VALIDATE & SET PARAMETERS',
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
                  exec      [dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @StartDatetime, @EndDatetime,   
                                                       @RowsInserted, @RowsUpdated, @RowsDeleted, @StepNo, @StepID output

                  if isnull(@ReplaceExisting,9) =  9
                           begin
                                 set      @ReplaceExisting  =  0
                           end

                  if ((isnull(@SourceFileName,'') =  '') and (@ReplaceExisting = 1))
                           begin
                              /* File Name Components --'|##| Coal Performance Dashboard Data |#####| |####| (incl FC|#|) Values.xlsx' 
                              -- |#|            - Fount afet "FC" The Default Forecast To be Loaded.
                              -- |##|           - 2 digit Text Representation of Current Period
                              -- |####|         - year
                              -- |#####|        - Month Name */                             
                              -- Set The File Name to Template Filename
                              set      @SourceFileName  =  '|##| Coal Performance Dashboard Data |#####| |####| (incl FC|#|) Values.xlsx'
                              
                              -- Set the FinancialYear and FinancialPeriod Number to Current Month
                              select   @FinancialYear       =  year(@BaseDate),		   
                                       @FinancialPeriod     =  month(@BaseDate)	
                                       
                              select   @FinancialYearTxt    =  cast(@FinancialYear as nvarchar(4)),
                                       @FinancialPeriodTxt  =  concat(case when len(@FinancialPeriod) = 1 then '0' else '' end ,cast(@FinancialPeriod as nvarchar(2)))
                               
                              set      @ScenarioSubCode     =  concat('FC',cast(@FinancialPeriod as nvarchar(2)))
                              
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
                              select   @SourceFileName   =  replace(@SourceFileName, '|##|' ,   @FinancialPeriodTxt)

                              -- |#|      - Replace The last Charcter with the Month Number 
                              select   @SourceFileName   =  replace(@SourceFileName, '|#|' ,    cast(@FinancialPeriod as nvarchar(2)))

                              -- |####|   - Replcae the Four Characters with the Financial Year
                              select   @SourceFileName   =  replace(@SourceFileName, '|####|',  @FinancialYearTxt)
                              
                              -- |#####|  - Replace the 5 Hashes with the Month Name
                              select   @SourceFileName   =  replace(@SourceFileName, '|#####|', @MonthName)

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
            /* 22222222222222222 STEP 2 - CLEAR DATA/VALIDATE 22222222222222222 */
            begin
                  -- Set Details for Next Step
                  select      @StepName      =  'CLEAR DATA/VALIDATE',
                              @StepDesc      =  'Clear Previous Postings and Validate and Apply Template,',
                              @Comment       =  '',
                              @Status        =  1,    -- In Progress
                              @StartDatetime =  getdate(),
                              @EndDatetime   =  null,
                              @RowsInserted  =  0,
                              @RowsUpdated   =  0,
                              @RowsDeleted   =  0,
                              @StepNo        =  @StepNo + 1
                  set         @Comment       =  @Comment + concat('Validation Initiated for Step ',cast(@StepNo as nvarchar(4))) + char(13) + char(10)
                  
                  /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
                  --          Create Log Step
                  exec        [dbo].[ProcessLogStep_Save]   @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @StartDatetime, @EndDatetime,   
                                                            @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep, @StepID output

                  /* ????????????????????????????????????????????????????? DELETE EXISTING ???????????????????????????????????????????????????? */  
                        -- Delete Old Postings
                        delete from    [fact].[CoalPerformance]
                        where          FinancialYear           =     @FinancialYear    
                          and          Scenario                =     @ScenarioList
                          and          ScenarioSub             =     @ScenarioSub

                        select         @RowsDeleted            =     @@rowcount

                        -- Delete Old Postings
                        delete from    [staging].[CPDValidatedData]
                        where          FinancialYear           =     @FinancialYear    
                          and          Scenario                =     @ScenarioList
                          and          ScenarioSub             =     @ScenarioSub

                        select         @RowsDeleted            =     @@rowcount

                        -- Update The KPI Details For Transactions
                        update          [R]
                        set             [Header]               =     [M].[Header]
                                       ,[KPI]                  =     [M].[KPI]
                                       ,[KPI_Sub]              =     [M].[KPI_Sub]
                                       ,[KPI_Sub2]             =     [M].[KPI_Sub2]
                                       ,[KPI_Sub3]             =     [M].[KPI_Sub3]
                                       ,[KPI_Sub4]             =     [M].[KPI_Sub4]
                                       ,[KPI_Sub5]             =     [M].[KPI_Sub5]
                                       ,[Year]                 =     @FinancialYear
                                       ,[Scenario]             =     @Scenario
                                       ,[ScenarioSub]          =     @ScenarioSub
                                       ,[SourceFile]           =     @SourceFileName
                                       ,[SourceURL]            =     @SourceURL
                                       ,[Worksheet]            =     isnull(@Worksheet,@ScenarioSub)
                        from            [staging].[CPDRawData] [R]
                        inner join      [fact].[CPDTemplate] (nolock) [M]
                           on           [R].[ColumnN]          =     [M].[RowNumber]
                          and           [R].[ColumnA]          =     [M].[SheetDetail]
            
                        -- set the Updated row count
                        select         @RowsUpdated            =   @RowsUpdated + @@rowcount

                        -- Delete Invalid Rows
                        delete from [staging].[CPDRawData]
                        where       [KPI] is null

                        -- set the Deleted row count
                        select      @RowsDeleted            =   @RowsDeleted + @@rowcount

                  /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
                  -- End the Open Process Step
                  select      @Status        =  3,    -- Complete
                              @EndDatetime   =  getdate(),
                              @Comment       =  @Comment + cast(@StepNo as nvarchar(10)) + ' - Completed Successfully.'

                  exec        [dbo].[ProcessLogStep_Update] @StepID, @Status, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Comment

            /* 22222222222222222 STEP 2 - CLEAR DATA/VALIDATE 22222222222222222 */
            end

         if @StepNo = 2
            /* 33333333333333333 STEP 3 - INSERT NEW DATA TO STAGING.VALIDATED 33333333333333333 */
            begin
                  -- Set Details for Next Step
                  select      @StepName      =  'INSERT INTO CPD VALIDATED',
                              @StepDesc      =  'Insert New Postings To Validation TablesValidate and Apply Template,',
                              @Comment       =  '',
                              @Status        =  1,    -- In Progress
                              @StartDatetime =  getdate(),
                              @EndDatetime   =  null,
                              @RowsInserted  =  0,
                              @RowsUpdated   =  0,
                              @RowsDeleted   =  0,
                              @StepNo        =  @StepNo + 1
                  set         @Comment       =  @Comment + concat('Validation Initiated for Step ',cast(@StepNo as nvarchar(4))) + char(13) + char(10)
                  
                  /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
                  --          Create Log Step
                  exec        [dbo].[ProcessLogStep_Save]   @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @StartDatetime, @EndDatetime,   
                                                            @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep, @StepID output

                  /* ??????????????????????????????????????????????? INSERT NEW DATA TO STAGING.VALIDATED ????????????????????????????????????????????? */  

                     insert into       [staging].[CPDValidatedData]
                                      ([CPDRawDataID], [RowNumber], [Header], [KPI], [KPI_Sub], [KPI_Sub2], [KPI_Sub3], [KPI_Sub4], [KPI_Sub5]
                                      ,[FinancialYear], [FinancialPeriod], [Scenario], [ScenarioSub], [PeriodRef], [MonthName], [YearTxt]
                                      ,[MonthNoTxt], [Amount], [Amount_Absolute], [Actual], [Budget], [Forecast]
                                      ,[Q1toDate], [Q2toDate], [Q3toDate], [Q4toDate], [JantoJun], [JultoDec], [CurrentMonthYTD], [WholeYearYTD]
                                      ,[SourceFile], [SourceURL], [Worksheet], [TemplateCode], [ValidationStatus], [LoadDate])
                     select            [t].[CPDRawDataID]                                          [CPDRawDataID], 
                                       [ColumnN]                                                   [RowNumber],
                                       [Header]                                                    [Header], 
                                       [KPI]                                                       [KPI], 
                                       [KPI_Sub]                                                   [KPI_Sub], 
                                       [KPI_Sub2]                                                  [KPI_Sub2],
                                       [KPI_Sub3]                                                  [KPI_Sub3],
                                       [KPI_Sub4]                                                  [KPI_Sub4],
                                       [KPI_Sub5]                                                  [KPI_Sub5],
                                       [Year]                                                      [FinancialYear], 
                                       [V].[FinancialPeriod]                                       [FinancialPeriod],
                                       [Scenario]                                                  [Scenario], 
                                       [ScenarioSub]                                               [ScenarioSub],
                                       (([Year] * 100) + [V].[FinancialPeriod])                    [PeriodRef], 
                                       [V].[MonthName]                                             [MonthName],
                                       cast([Year] as nvarchar(4))                                 [YearTxt],
                                       concat(case when len([V].[FinancialPeriod]) = 1          
                                       then '0' else '' end,
                                       cast([V].[FinancialPeriod] as nvarchar(2)))                 [MonthNoTxt],
                                       [V].[Amount]                                                [Amount],
                                       abs([V].[Amount])                                           [Amount_Absolute],
                                       case [Scenario] when @Actual   then [V].[Amount] else 0 end [Actual], 
                                       case [Scenario] when @Budget   then [V].[Amount] else 0 end [Budget], 
                                       case [Scenario] when @Forecast then [V].[Amount] else 0 end [Forecast],
                                       try_cast([ColumnO] as float)                                [Q1toDate], 
                                       try_cast([ColumnP] as float)                                [Q2toDate], 
                                       try_cast([ColumnQ] as float)                                [Q3toDate], 
                                       try_cast([ColumnR] as float)                                [Q4toDate], 
                                       try_cast([ColumnS] as float)                                [JantoJun], 
                                       try_cast([ColumnT] as float)                                [JultoDec],
                                       try_cast([ColumnU] as float)                                [CurrentMonthYTD],
                                       try_cast([ColumnV] as float)                                [WholeYearYTD], 
                                       [t].[SourceFile]                                            [SourceFile], 
                                       [t].[SourceURL]                                             [SourceURL], 
                                       [t].[Worksheet]                                             [Worksheet], 
                                       [t].[TemplateCode]                                          [TemplateCode], 
                                       @ValidationStatus                                           [ValidationStatus],
                                       getdate()                                                   [LoadDate] 
                     from              [staging].[CPDRawData] (nolock) [t]
                     cross apply       (values  (1,  'January',   try_cast(t.[ColumnB] as float)),
                                                (2,  'February',  try_cast(t.[ColumnC] as float)),
                                                (3,  'March',     try_cast(t.[ColumnD] as float)),
                                                (4,  'April',     try_cast(t.[ColumnE] as float)),
                                                (5,  'May',       try_cast(t.[ColumnF] as float)),
                                                (6,  'June',      try_cast(t.[ColumnG] as float)),
                                                (7,  'July',      try_cast(t.[ColumnH] as float)),
                                                (8,  'August',    try_cast(t.[ColumnI] as float)),
                                                (9,  'September', try_cast(t.[ColumnJ] as float)),
                                                (10, 'October',   try_cast(t.[ColumnK] as float)),
                                                (11, 'November',  try_cast(t.[ColumnL] as float)),
                                                (12, 'December',  try_cast(t.[ColumnM] as float))
                                       ) [V] ([FinancialPeriod], [MonthName], [Amount])

                  /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
                  -- End the Open Process Step
                  select      @Status        =  3,    -- Complete
                              @EndDatetime   =  getdate(),
                              @Comment       =  @Comment + cast(@StepNo as nvarchar(10)) + ' - Completed Successfully.'

                  exec        [dbo].[ProcessLogStep_Update] @StepID, @Status, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Comment

            /* 33333333333333333 INSERT NEW DATA TO STAGING.VALIDATED 33333333333333333 */
            end

   /* <><><><><><><><><> COMPLETE PROCESS LOG HEADER <><><><><><><><><> */
   end


/* Completion Of Process */
end






               