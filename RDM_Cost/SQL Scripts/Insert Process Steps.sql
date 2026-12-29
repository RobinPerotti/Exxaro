set ansi_nulls on
go 

set quoted_identifier on
go

create procedure [raw].[Insert_Process_Log_Steps]
                (
                 @ProcessID     int
                ,@StepName      nvarchar(256)
                ,@StepDesc      nvarchar(max)
                ,@Comment       nvarchar(max)
                ,@Status        int
                ,@Start         datetime
                ,@End           datetime
                ,@RowsInserted  int
                ,@RowsUpdated   int
                ,@RowsDeleted   int
                ,@StartStep     int				
                )
as
begin
  set nocount on;

    /****************************************************************************************************************************/
    /*	NAME:       raw.Insert_Process_Log_Steps    													                        */
    /*	PURPOSE:	Insert Process Log Step Details, and return the ProcessID of the Process inserted.                          */
    /****************************************************************************************************************************/
    /*	AUTHOR:          Robin Perotti															                                */
    /*	CREATED:         2026-06-17																                                */
    /****************************************************************************************************************************/
    /*	DEPENDENCIES:   The supplied parameters supplied inserts the Process Log steps using the Process ID supplied.           */
    /*	RDM_Finance:    [dbo].[Process_Log_Steps]                                					                            */
    /*	                    																	                                */
    /****************************************************************************************************************************/             
    /*	PARAMETERS:     All Parameters must be supplied to insert therow into the Table, 							            */             
    /*	                @ProcessID, @StepName, @StepDesc, @Comment, @Status, @Start, @End, @Duration,      	                    */
    /*                  @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep                                                   */
    /*	USAGE:          exec [raw].[Insert_Process_Log_Steps] @ProcessID, @StepName, @StepDesc, @Comment, @Status, @Start, @End */ 
    /*                  @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep                                                   */
    /*==========================================================================================================================*/          
    /*	MODIFICATION HISTORY:																	                                */          
    /*	Date		|	Developer			|	Description											                            */          
    /* ------------ |----------------------	|-----------------------------------------------------------------------------------*/          
    /* 2026-05-27	|	Robin Perotti		|	Initial creation.									                            */          
    /****************************************************************************************************************************/          

    declare @Duration   int

    -- Set Parameters if not supplied correctly.
    if isnulL(@StepName,'') = ''
        begin
            set @StepName   =   'New Process Step Initiated without a Name provided.'
        end

    if isnulL(@StepDesc,'') = ''
        begin
            set @StepDesc   =   'New Process Step Initiated without a Description provided.'
        end

    if isnull(@StartStep,'')    =   ''  set     @StartStep      =       1

    if isnull(@Start,'')        =   ''  
        begin
            select  @Start          =   [ProcessStartDateTime] 
            from    [dbo].[Process_Log] 
            where   [Process_ID]    =   @ProcessID
        end
    
    -- Get the Duration in minutes.
    select    @Duration         =   datediff(minute, @Start, isnull(@End,getdate()))

    -- Insert Process Step row with supplied Parameters.
    insert into     [dbo].[Process_Log_Steps]
                    ([Process_ID],[StepNumber],[StepName],[StepDescription],[StepStartDateTime],[StepEndDateTime],
                     [StepDuration],[InsertedRows],[DeletedRows],[UpdatedRows],[StepComments],[StepStatus])
    values          (@ProcessID, @StartStep, @StepName, @StepDesc, @Start, @End, @Duration, 
                     @RowsInserted, @RowsDeleted, @RowsUpdated, @Comment, @Status)

end
