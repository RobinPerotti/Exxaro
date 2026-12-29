set ansi_nulls on
go
set quoted_identifier on
go

--exec [staging].[CCDD_Continuous_Synchronization_Load_Consumables]
alter procedure [staging].[CCDD_Continuous_Synchronization_Load_Consumables]
                           (
                           @SourceTableName  nvarchar(255)
                           )
as
begin
    set nocount on;

   /* ************************************************************************************************************************** */
   /*	NAME:          [staging].[CCDD_Continuous_Synchronization_Load_Consumables]  (Cost, Consumables, Distribution, Diesel)  	*/
   /*	PURPOSE:       Get Consumables Data Maintain Dimesnions and Load Concumables Data to Staging                               */
   /* ************************************************************************************************************************** */
   /*	AUTHOR:        Robin Perotti															                                                   */
   /*	CREATED:       2026-11-12																                                                   */
   /* ************************************************************************************************************************** */
   /*	DEPENDENCIES:  Source Table Name must exist in the [dbo].[SourceTables] Table with all the required Fields completed.      */
   /* ************************************************************************************************************************** */
   /*	PARAMETERS:    Required - @SourceTableName (Rolling-Window Reload) @ETLReference Returns the ETL Reference						*/
   /*	USAGE:         exec [staging].[CPQSS_Continuous_Syncronization_Clearing] @SourceTableName, @ETLReference output            */
   /* ========================================================================================================================== */
   /*	MODIFICATION HISTORY:																	                                                   */
   /*	Date		   |	Developer			      |	Description											                                       */
   /* ----------- |  ----------------------	|---------------------------------------------------------------------------------- */
   /* 2026-10-01	|	Robin Perotti		      |	Initial creation.									                                       */
   /* ************************************************************************************************************************** */

      -- Declare Process Log Header Parameters
      declare     @ProcessName            nvarchar(256)  =  '[staging].[CCDD_Continuous_Synchronization_Load_Consumables]'
                 ,@ProcessDescription     nvarchar(4000) =  'Get Consumables Data Maintain Dimesnions and Load Concumables Data to Staging.'	
                 ,@ProcessStartDatetime   datetime       =  getdate()				
                 ,@ProcessStartStep       int            =  1				
                 ,@ProcessUser            nvarchar(200)  =  current_user
                 ,@ProcessLogID           bigint             

      -- Declare Process Log Step Parameters
      declare     @StepName               nvarchar(256)  =  'Declare and Set Parameters'
                 ,@StepDesc               nvarchar(max)  =  'Declare the reqiored Parameters to be used in the Procesure. Set Defaults.'
                 ,@Comment                nvarchar(max)  =  ''
                 ,@Status                 int            =  1      -- 1 = In Process, 2 = Failed, 3 = Completed Successfully
                 ,@StartDatetime          datetime       =  @ProcessStartDatetime
                 ,@EndDatetime            datetime       =  null
                 ,@RowsInserted           int            =  0
                 ,@RowsUpdated            int            =  0
                 ,@RowsDeleted            int            =  0
                 ,@StartStep              int	         =  1
                 ,@StepID                 int
      
      declare     @SourceTableExists      int

            select      @SourceTableExists   =  count(1)
            from        [dbo].[SourceTables] (nolock)
            where       [SourceTableName]    =  @SourceTableName

            if @SourceTableExists   <  1
               begin
                     throw 50001,
                     'The supplied Source Table does not exist in dbo.SourceTables.',
                     1;
               end
                                                            
      /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
      -- Create Process Log Header
      exec       [dbo].[ProcessLog_Save] @ProcessName, @ProcessDescription, @ProcessStartDatetime, @ProcessStartStep, @ProcessUser, @ProcessLogID output

      -- Create Log Step
      exec       [dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @StartDatetime, @EndDatetime   
                                             ,@RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep, @StepID output

      /* @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ DECLARE PARAMETERS @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ */

      -- Declare Parameters for Table Information.
      declare  @StagingSchema       nvarchar(255)  ,@FactSchema         nvarchar(255)
              ,@StagingTableName    nvarchar(255)  ,@FactTableName      nvarchar(255)
              ,@StagingDateColumn   nvarchar(255)  ,@FactDateColumn     nvarchar(255)
              ,@StagingFullTable    nvarchar(255)  ,@FactFullTable      nvarchar(255)
              ,@LoadType            int            ,@NoOfMonths         int                          

      -- Declare Parameters for Row Counts and Watermarks.
      declare  @StagingStartRows    bigint         ,@FactStartRows      bigint
              ,@StagingDelRows      bigint         ,@FactDelRows        bigint
              ,@StagingEndRows      bigint         ,@FactEndRows        bigint
              ,@StagingLastDate     datetime       ,@FactLastDate       datetime
              ,@PendingToDate       datetime       ,@PendingAfterDate   datetime
      
      -- Declare Date and Dynamic SQL Parameters.
      declare  @DeleteAfterDate     datetime
              ,@DynSQL              nvarchar(max)
              ,@MaxDate             datetime =  cast('2999-12-31' as datetime)          
              ,@BaseDate            datetime =  getdate()
              ,@ETLReference        nvarchar(50)
              ,@Validate            int      =  1
      /* !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! SET PARAMETERS !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! */                    
                     
                     -- Get table processing information from dbo.SourceTables
                     select         @StagingSchema       =     [StagingSchema],
                                    @StagingTableName    =     [StagingTableName], 
                                    @StagingDateColumn   =     [StagingDateColumn],
                                    @FactSchema          =     [Fact/DimSchema],
                                    @FactTableName       =     [Fact/DimTableName],
                                    @FactDateColumn      =     [Fact/DimDateColumn],
                                    @LoadType            =     [LoadType],
                                    @NoOfMonths          =     [NoOfMonths]
                     from           [dbo].[SourceTables] (nolock)
                     where          [SourceTableName]    =     @SourceTableName
                     
                     -- Set Date Parameters for Deletion and Ingestion
                     if @NoOfMonths < 0
	                           begin
	      		                     select   @DeleteAfterDate  =  eomonth(dateadd(month,@NoOfMonths,@BaseDate))
                                    select   @PendingToDate    =  eomonth(@BaseDate)
                                    select   @ETLReference     =  cast(((((year(getdate()) * 100) + month(getdate())) *100) + day(getdate())) as nvarchar(20))
                                    select   @StagingFullTable =  concat(quotename(@StagingSchema),'.',quotename(@StagingTableName))
                                    select   @FactFullTable    =  concat(quotename(@FactSchema),'.',quotename(@FactTableName))
                              end

      /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
      -- End the Open Process Step
      select      @Status        =  3,    -- Complete
                  @EndDatetime   =  getdate()

      exec        [dbo].[ProcessLogStep_Update] @StepID, @Status, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Comment

   /* 00000000000000000 VALIDATE PARAMETERS 00000000000000000 */
if @Validate = 1
   begin
   /* VALIDATION */

                     -- Set Details for Next Step
                     select   @StepName      =  'Validate Parameters.',
                              @StepDesc      =  'Validate @SourceTableName, @LoadType, @NoOfMonths, @StagingDateColumn',
                              @Comment       =  'Complete Validation.',
                              @Status        =  1,    -- In Progress
                              @StartDatetime =  getdate(),
                              @EndDatetime   =  null,
                              @RowsInserted  =  0,
                              @RowsUpdated   =  0,
                              @RowsDeleted   =  0,
                              @StartStep     =  @StartStep + 1

                  -- Create Log Step
                  exec        [dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @StartDatetime, @EndDatetime   
                                                         ,@RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep, @StepID output


    /* ???????????????????????????????????????????????????????? VALIDATION ??????????????????????????????????????????????????????? */                      
   
                                       ---- Validate that the SourceTableName exists
                                       if    isnull(@SourceTableName,'') = ''
                                                begin
                                                         throw 50001,
                                                         'There is no Sorce Table supplied.',
                                                         1;
                                                end

                                       -- For a Partial load, validate NoOfMonths and DateColumn
                                       if    @LoadType = 2
                                                begin
                                                         if isnull(@NoOfMonths, 0) >= 0 
                                                               begin
                                                                        throw 50003,
                                                                        'Number Of Months to be Deleted and reloaded must be < 12 for a Partial load.',
                                                                        1;
                                                               end

                                                         if nullif(@StagingDateColumn, '') is null
                                                               begin
                                                                        throw 50004,
                                                                        'Staging Date Column is not stored in the [dbo].[ETLStats].',
                                                                         1;
                                                               end
                                                end

      /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
                        -- End the Open Process Step
                        select      @Status        =  3,    -- Complete
                                    @EndDatetime   =  getdate()

                        exec        [dbo].[ProcessLogStep_Update] @StepID, @Status, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Comment
    
   /* VALIDATION */
   end

   /* 22222222222222222 LOAD TYPE 2 - DELETE LAST X MONTHS and RELOAD 22222222222222222 */

      if @LoadType = 2
         begin
         /* LOAD TYPE 2 */
               -- Set Details for Next Step
               select   @StepName      =  'Staging Table' + quotename(@StagingSchema) + N'.' + quotename(@StagingTableName) + N';',
                        @StepDesc      =  'Count Rows from Staging Table, Delete the Rows Based on the Number of Months on the Table.',
                        @Comment       =  'COUNT & DELETE STAGING.',
                        @Status        =  1,    -- In Progress
                        @StartDatetime =  getdate(),
                        @EndDatetime   =  null,
                        @RowsInserted  =  0,
                        @RowsUpdated   =  0,
                        @RowsDeleted   =  0,
                        @StartStep     =  @StartStep + 1

            -- Create Log Step
            exec        [dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @StartDatetime, @EndDatetime   
                                                   ,@RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep, @StepID output

    /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ COUNT & DELETE STAGING ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
    
                   if @StagingTableName is not null
                     begin
                           -- 1.   Get Staging Start Row Count
                           set   @DynSQL  =  N'
                                             select @RowCount_OUT = COUNT_BIG(*)
                                             from '   
                                                      + quotename(@StagingSchema) 
                                                      + N'.' 
                                                      + quotename(@StagingTableName) 
                                                      + N';';

                                                      -- Execute Dynamic SQL 
                                                      exec  sys.sp_executesql
                                                            @DynSQL,
                                                            N'@RowCount_OUT bigint OUTPUT',
                                                            @RowCount_OUT  =  @StagingStartRows output;

                           -- 2.    Delete rows and capture @@ROWCOUNT
                           set   @DynSQL  =  N'
                                             delete from ' 
                                                      + quotename(@StagingSchema) 
                                                      + N'.' 
                                                      + quotename(@StagingTableName) 
                                                      + N'
                                                      where ' 
                                                      + quotename(@StagingDateColumn) 
                                                      + N' > @DeleteAfterDate
                                                      and ' 
                                                      + quotename(@StagingDateColumn) 
                                                      + N' < @MaxDate;
   
                                                      set   @DeletedRows_OUT  =  @@ROWCOUNT;';

                                                      -- Execute Dynamic SQL 
                                                      exec  sys.sp_executesql
                                                            @DynSQL,
                                                            N'@DeleteAfterDate date,
                                                            @MaxDate date,
                                                            @DeletedRows_OUT bigint OUTPUT',
                                                            @DeleteAfterDate  =  @DeleteAfterDate,
                                                            @MaxDate          =  @MaxDate,
                                                            @DeletedRows_OUT  =  @StagingDelRows output;

                           -- 3.    Get row count after deletion
                           set   @DynSQL  =  N'
                                             select @RowCount_OUT = COUNT_BIG(*)
                                             from ' 
                                                      + quotename(@StagingSchema) 
                                                      + N'.' 
                                                      + quotename(@StagingTableName) 
                                                      + N';';

                                                      -- Execute Dynamic SQL 
                                                      exec  sys.sp_executesql
                                                            @DynSQL,
                                                            N'@RowCount_OUT bigint OUTPUT',
                                                            @RowCount_OUT = @StagingEndRows output;

                           -- 4.    Get Last Date
                           set   @DynSQL  =  N'
                                             select @LastDate_OUT = max(' 
                                                      + quotename(@StagingDateColumn) 
                                                      + N')
                                             from ' 
                                                      + quotename(@StagingSchema) 
                                                      + N'.' 
                                                      + quotename(@StagingTableName) 
                                                      + N';';

                                                      -- Execute Dynamic SQL 
                                                      exec  sys.sp_executesql
                                                            @DynSQL,
                                                            N'@LastDate_OUT datetime OUTPUT',
                                                            @LastDate_OUT  =  @StagingLastDate output;
                     end

                     set   @RowsDeleted         =  @StagingDelRows
      
   /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
                     -- End the Open Process Step
                     select      @Status        =  3,    -- Complete
                                 @EndDatetime   =  getdate()

                     exec        [dbo].[ProcessLogStep_Update] @StepID, @Status, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Comment

                     -- Set Details for Next Step
                     select   @StepName      =  'Fact Table' + quotename(@FactSchema) + N'.' + quotename(@FactTableName) + N';',
                              @StepDesc      =  'Count Rows from Pending Table, Delete the Rows Based on the Number of Months on the Table.',
                              @Comment       =  'COUNT & DELETE FACT.',
                              @Status        =  1,    -- In Progress
                              @StartDatetime =  getdate(),
                              @EndDatetime   =  null,
                              @RowsInserted  =  0,
                              @RowsUpdated   =  0,
                              @RowsDeleted   =  0,
                              @StartStep     =  @StartStep + 1

                  -- Create Log Step
                  exec        [dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @StartDatetime, @EndDatetime   
                                                         ,@RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep, @StepID output

    /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ COUNT & DELETE FACT ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */

                         if @FactTableName is not null
                           begin
                                 -- 1.   Get Pending Start Row Count
                                 set   @DynSQL  =  N'
                                                   select @RowCount_OUT = COUNT_BIG(*)
                                                   from '   
                                                            + quotename(@FactSchema) 
                                                            + N'.' 
                                                            + quotename(@FactTableName) 
                                                            + N';';

                                                            -- Execute Dynamic SQL 
                                                            exec  sys.sp_executesql
                                                                  @DynSQL,
                                                                  N'@RowCount_OUT bigint OUTPUT',
                                                                  @RowCount_OUT  =  @FactStartRows output;

                                 -- 2.    Delete rows and capture @@ROWCOUNT
                                 set   @DynSQL  =  N'
                                                   delete from ' 
                                                            + quotename(@FactSchema) 
                                                            + N'.' 
                                                            + quotename(@FactTableName) 
                                                            + N'
                                                            where ' 
                                                            + quotename(@FactDateColumn) 
                                                            + N' > @DeleteAfterDate
                                                            and ' 
                                                            + quotename(@FactDateColumn) 
                                                            + N' < @MaxDate;
   
                                                            set   @DeletedRows_OUT  =  @@ROWCOUNT;';

                                                            -- Execute Dynamic SQL 
                                                            exec  sys.sp_executesql
                                                                  @DynSQL,
                                                                  N'@DeleteAfterDate date,
                                                                  @MaxDate date,
                                                                  @DeletedRows_OUT bigint OUTPUT',
                                                                  @DeleteAfterDate  =  @DeleteAfterDate,
                                                                  @MaxDate          =  @MaxDate,
                                                                  @DeletedRows_OUT  =  @FactDelRows output;

                                 -- 3.    Get row count after deletion
                                 set   @DynSQL  =  N'
                                                   select @RowCount_OUT = COUNT_BIG(*)
                                                   from ' 
                                                            + quotename(@FactSchema) 
                                                            + N'.' 
                                                            + quotename(@FactTableName) 
                                                            + N';';

                                                            -- Execute Dynamic SQL 
                                                            exec  sys.sp_executesql
                                                                  @DynSQL,
                                                                  N'@RowCount_OUT bigint OUTPUT',
                                                                  @RowCount_OUT = @FactEndRows output;

                                 -- 4.    Get Last Date
                                 set   @DynSQL  =  N'
                                                   select @LastDate_OUT = max(' 
                                                            + quotename(@FactDateColumn) 
                                                            + N')
                                                   from ' 
                                                            + quotename(@FactSchema) 
                                                            + N'.' 
                                                            + quotename(@FactTableName) 
                                                            + N';';

                                                            -- Execute Dynamic SQL 
                                                            exec  sys.sp_executesql
                                                                  @DynSQL,
                                                                  N'@LastDate_OUT datetime OUTPUT',
                                                                  @LastDate_OUT  =  @FactLastDate output;
                           end

                           set   @RowsDeleted         =  @FactDelRows
      
   /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
                           -- End the Open Process Step
                           select      @Status        =  3,    -- Complete
                                       @EndDatetime   =  getdate()

                           exec        [dbo].[ProcessLogStep_Update] @StepID, @Status, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Comment
         /* LOAD TYPE 2 */
         end

   /* 11111111111111111 LOAD TYPE 1 - INCREMENTAL OR MERGE LOAD DATA 11111111111111111 */

   if @LoadType = 1
         begin
         /* LOAD TYPE 1 */

   /* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
                              -- End the Open Process Step
                              select      @Status        =  3,    -- Complete
                                          @EndDatetime   =  getdate()

                              exec        [dbo].[ProcessLogStep_Update] @StepID, @Status, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Comment

                              -- Set Details for Next Step
                              select   @StepName      =  'Continuous Synchronization' + quotename(@StagingSchema) + N'.' + quotename(@StagingTableName) + N';',
                                       @StepDesc      =  'Insert New rows of Data and Merge Existing Rows',
                                       @Comment       =  'Continuous Synchronization - Merge Data',
                                       @Status        =  1,    -- In Progress
                                       @StartDatetime =  getdate(),
                                       @EndDatetime   =  null,
                                       @RowsInserted  =  0,
                                       @RowsUpdated   =  0,
                                       @RowsDeleted   =  0,
                                       @StartStep     =  @StartStep + 1

                           -- Create Log Step
                           exec        [dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @StartDatetime, @EndDatetime   
                                                                  ,@RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep, @StepID output

    /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ LOAD NEW ROWS AND MERGE EXISTING DATA ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */

                         ;with SourceData as (  select            [VP].[SGTXT]                                       [Narration],
                                                                  [VP].[BELNR]                                       [DocumentNumber],
                                                                  try_convert(decimal(18,2), [VP].[WTGBTR])          [Amount],
                                                                  try_convert(decimal(18,3), [VP].[MEGBTR])          [Quantity],
                                                                  [VP].[OWAER]                                       [Currency],
                                                                  [VP].[MEINH]                                       [UnitOfMeasure],
                                                                  [VP].[MEINB]                                       [PostedUnitOfMeasure],
                                                                  case when [VP].[WRTTP] = '01' then 'Budget'
                                                                       when [VP].[WRTTP] = '04' then 'Recon-Actual'
                                                                       else 'Forecast' end                           [Scenario],
                                                                  [S].[KOKRS]                                        [ControllingArea],
                                                                  [S].[BUKRS]                                        [CompanyCode],
                                                                  [S].[ABTEI]                                        [Department],
                                                                  [VP].[KSTAR]                                       [CostElement],
                                                                  case [VP].[KSTAR] when '0000405120' then 4
                                                                  when '0000405121' then 4 when '0000484936' then 4                
                                                                  when '0000404310' then 5 when '0000405170' then 5                 
                                                                  when '0000419030' then 5 when '0000484935' then 5
                                                                  when '0000416100' then 2 when '0000416200' then 2
                                                                  when '0000416210' then 2 when '0000416220' then 2
                                                                  when '0000416230' then 2 when '0000416260' then 2
                                                                  when '0000406105' then 7 when '0000405002' then 1
                                                                  when '0000405264' then 6 when '0000405264' then 8
                                                                   else null end                                     [ConsumableItemID],
                                                                  [S].[KOSTL]                                        [CostCentre],
                                                                  [VP].[MATNR]                                       [MaterialNumber],
                                                                  [VP].[EBELN]                                       [PurchasingDocumentNumber],
                                                                  try_convert(date, [VP].[BLDAT])                    [DocumentDate],
                                                                  try_convert(date, [VP].[BUDAT])                    [PostingDate],
                                                                  try_convert(int,  [VP].[GJAHR])                    [FinancialYear],
                                                                  try_convert(int,  [VP].[PERIO])                    [FinancialPeriod]
                                                from              [staging].[COVP] (nolock) [VP]
                                                left outer join   [staging].[CSKU] (nolock) [U] 
                                                  on              [U].[KSTAR]    =     [VP].[KSTAR]
                                                 and              [U].[KTOPL]    =     'ISCO'
                                                 and              [U].[SPRAS]    =     'E'
                                                left join         [staging].[CSKS] (nolock) [S] 
                                                   on             [S].[OBJNR]    =     [VP].[OBJNR]
                                                left join         [staging].[CSKT] (nolock) [T]
                                                   on             [T].[KOSTL]    =    [S].[KOSTL]
                                                  and             [T].[SPRAS]    =    'E'
                                                where             [VP].[KSTAR]   in   ('0000405120', '0000405121', '0000484936',
                                                                                        '0000404310', '0000405170', '0000419030',               
                                                                                        '0000484935', '0000416100', '0000416200',               
                                                                                        '0000416210', '0000416220', '0000416230',                
                                                                                        '0000416260', '0000406112', '0000405002',
                                                                                        '0000405264', '0000406105'))

                         merge   [staging].[ConsumablesRawData] [T]
                         using   [SourceData] [S]
                            on   isnull([T].[DocumentNumber],'')           =  isnull([S].[DocumentNumber], '')
                           and   isnull([T].[CostElement],'')              =  isnull([S].[CostElement], '')
                           and   isnull([T].[CostCentre],'')               =  isnull([S].[CostCentre], '')
                           and   isnull([T].[MaterialNumber],'')           =  isnull([S].[MaterialNumber], '')
                           and   isnull([T].[PurchasingDocumentNumber],'') =  isnull([S].[PurchasingDocumentNumber], '')
                           and   isnull([T].[FinancialYear], 0)            =  isnull([S].[FinancialYear], 0)
                           and   isnull([T].[FinancialPeriod], 0)          =  isnull([S].[FinancialPeriod], 0)

                         when matched then
                            update set [T].[Narration]                     =  [S].[Narration],
                                       [T].[Amount]                        =  [S].[Amount],
                                       [T].[Quantity]                      =  [S].[Quantity],
                                       [T].[Currency]                      =  [S].[Currency],
                                       [T].[UnitOfMeasure]                 =  [S].[UnitOfMeasure],
                                       [T].[PostedUnitOfMeasure]           =  [S].[PostedUnitOfMeasure],
                                       [T].[ControllingArea]               =  [S].[ControllingArea],
                                       [T].[CompanyCode]                   =  [S].[CompanyCode],
                                       [T].[Department]                    =  [S].[Department],
                                       [T].[ConsumableItemID]              =  [S].[ConsumableItemID],
                                       [T].[DocumentDate]                  =  [S].[DocumentDate],
                                       [T].[PostingDate]                   =  [S].[PostingDate],
                                       [T].MartUpdateDate                  =  getdate()

                         when not matched by target then
                            insert    ([Narration],
                                       [DocumentNumber],
                                       [UnitOfMeasure],
                                       [PostedUnitOfMeasure],
                                       [ControllingArea],
                                       [CompanyCode],
                                       [CostElement],	
                                       [CostCentre],
                                       [Department],
                                       [ConsumableItemID],
                                       [Scenario],
                                       [MaterialNumber],
                                       [PurchasingDocumentNumber],
                                       [FinancialYear],
                                       [FinancialPeriod],
                                       [DocumentDate],
                                       [PostingDate],
                                       [Currency],
                                       [Amount],
                                       [Quantity],
                                       [MartLoadDate])                                     
                            values    ([S].[Narration],
                                       [S].[DocumentNumber],
                                       [S].[UnitOfMeasure],
                                       [S].[PostedUnitOfMeasure],
                                       [S].[ControllingArea],
                                       [S].[CompanyCode],
                                       [S].[CostElement],	
                                       [S].[CostCentre],
                                       [S].[Department],
                                       [S].[ConsumableItemID],
                                       [S].[Scenario],
                                       [S].[MaterialNumber],
                                       [S].[PurchasingDocumentNumber],
                                       [S].[FinancialYear],
                                       [S].[FinancialPeriod],
                                       [S].[DocumentDate],
                                       [S].[PostingDate],
                                       [S].[Currency],
                                       [S].[Amount],
                                       [S].[Quantity],
                                       getdate());
         /* LOAD TYPE 1 */
         end

      -- Complete The Last Step
      exec        [dbo].[ProcessLogStep_Update] @StepID, @Status, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Comment
     
      select      @RowsInserted  = sum([DeletedRows]),
                  @RowsUpdated   = sum([UpdatedRows]),
                  @RowsDeleted   = sum([DeletedRows]),
                  @Comment       = concat('The Process Last Step Number ',cast(@StartStep as nvarchar(4)),' Has Completed Successfully.')
      from        [dbo].[ProcessLogStep] (nolock)
      where       [ProcessLogID] =  @ProcessLogID

      exec        [dbo].[ProcessLog_Update] @ProcessLogID, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Status, @Comment   

end
