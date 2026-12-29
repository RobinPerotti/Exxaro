set ansi_nulls on
go
set quoted_identifier on
go

create procedure [staging].[CPRD_Load_Actual_From_Forecast]
                (
                 @FinancialYear     nvarchar(4)                         -- Financial Year for the Ingestion      
                ,@Scenario          nvarchar(15)	 = 'Actual'          -- Scenario - Actual   
                ,@ScenarioSub       nvarchar(15)                        -- Forecast_1, Forecast_2 etc            
                ,@OldScenario       nvarchar(15)    = 'Forecast'        -- Old Scenario - Forecast (to Copy From)                                     
                )
as
begin
  set nocount on;

   /* *********************************************************************************************************************** */
   /* NAME:             [staging].[CPRD_Load_Actual_From_Forecast]                                                           */
   /* PURPOSE:	         Load Actual Data From Forecast Data                                                                   */
   /* *********************************************************************************************************************** */
   /* AUTHOR:           Robin Perotti															                                             */
   /* CREATED:          2026-12-07																                                             */
   /* *********************************************************************************************************************** */
   /* DEPENDENCIES:     [fact].[CoalPerformance]    					[dbo].[ProcessLog]		NB - OLDSCENARIO MUST EXIST ALREADY	*/
   /*                   [staging].[CPDValidatedData]    				[dbo].[ProcessLogStep]									            */
   /* *********************************************************************************************************************** */             
   /* PARAMETERS:       REQUIRED:   @FinancialYear, and @ScenarioSub Must Be Supplied                                         */             
   /*                   OPTIONAL:   @Scenario and @OldScenario, if not Supplied, @Scenario='Actual' @OldScenario='Forecast'   */
   /* USAGE:            exec [staging].[CPRD_Load_Actual_From_Forecast] 2026, 'Actual', 'Forecast_11', 'Forecast'             */ 
   /* ======================================================================================================================= */          
   /* MODIFICATION HISTORY:																	                                                */          
   /* Date		      |	Developer			   |	Description											                                    */          
   /* ---------------|-----------------------|------------------------------------------------------------------------------- */          
   /* 2026-12-07	   |	Robin Perotti		   |	Initial creation.									                                    */          
   /* *********************************************************************************************************************** */          

   /* <><><><><><><><><><><><><><><><><><><><><><><><><> DECLARE AND SET PARAMETERS <><><><><><><><><><><><><><><><><><><><><><><><><> */
   begin
   /*START OF PROCESS*/
                  -- Declare Process Log Header Parameters
		            declare     @CurrentProc            nvarchar(500)  =     concat(quotename(object_schema_name(@@procid)),'.',quotename(object_name(@@procid)))
                  declare     @ProcessName            nvarchar(256)  =     'exec '+ @CurrentProc
                             ,@ProcessDescription     nvarchar(4000) =     'Load, Transform Excel File.'
                             ,@ProcessStartDatetime   datetime       =     getdate()				
                             ,@ProcessStartStep       int            =     1				
                             ,@ProcessUser            nvarchar(200)  =     current_user
                             ,@ProcessLogID           bigint                 
                                                                     
                  -- Declare Process Log Step Parameters             
                  declare     @StepName               nvarchar(256)  =     ''
                             ,@StepDesc               nvarchar(max)  =     ''
                             ,@Comment                nvarchar(max)  =     ''
                             ,@Status                 int            =     1      -- 1 = In Process, 2 = Failed, 3 = Completed Successfully
                             ,@StartDatetime          datetime       =     @ProcessStartDatetime
                             ,@EndDatetime            datetime       =     null
                             ,@RowsInserted           int            =     0
                             ,@RowsUpdated            int            =     0
                             ,@RowsDeleted            int            =     0
                             ,@StepNumber             int            =     0
                             ,@ProcessLogStepID       int            =     0  
   
         /* <><><><><><><><><><><><><><><><><><><><><><><><><><><> CREATE LOG <><><><><><><><><><><><><><><><><><><><><><><><><><><> */         
            exec  [dbo].[ProcessLog_Save] @ProcessName, @ProcessDescription, @ProcessStartDatetime, @ProcessStartStep, @ProcessUser, 
                                          @ProcessLogID output





         /* <><><><><><><><><><><><><><><><><><><><><><><><><><><> CLOSE LOG <><><><><><><><><><><><><><><><><><><><><><><><><><><> */
                  -- Set Parameters for Process Closure.
                  select      @Status                                =     3,                      -- Completed
                              @RowsInserted                          =     sum([DeletedRows]),
                              @RowsUpdated                           =     sum([UpdatedRows]),
                              @RowsDeleted                           =     sum([DeletedRows]),
                              @Comment                               =     concat('The Process Step ',cast(@StepNumber as nvarchar(4)),' Has Completed Successfully.')
                  from        [dbo].[ProcessLogStep] (nolock)
                  where       [ProcessLogID]                         =     @ProcessLogID

            exec  [dbo].[ProcessLog_Update] @ProcessLogID, @EndDatetime, @RowsInserted, @RowsUpdated, @RowsDeleted, @Status, @Comment   
   /*END OF PROCESS*/
   end

end