set ansi_nulls on
go 

set quoted_identifier on
go

create procedure [raw].[Update_Process_Log]
                (
                 @ProcessID     int
                ,@End           datetime						
                ,@RowsInserted  int
                ,@RowsUpdated   int 
                ,@RowsDeleted   int 
                )
as
begin
  set nocount on;

    /****************************************************************************************************************************/
    /*	NAME:       raw.Update_Process_Log    													                                */
    /*	PURPOSE:	Update Process Log row and Details, and return the ProcessID of the Process inserted.                       */
    /****************************************************************************************************************************/
    /*	AUTHOR:          Robin Perotti															                                */
    /*	CREATED:         2026-06-17																                                */
    /****************************************************************************************************************************/
    /*	DEPENDENCIES:   The supplied parameters supplied inserts the Process Log row, updatec according to the ID supplied.     */
    /*	RDM_Finance:    [dbo].[Process_Log]                                					                                    */
    /*	                    																	                                */
    /****************************************************************************************************************************/
    /*	PARAMETERS:     All Parameters must be supplied to insert therow into the Table, 							            */
    /*	                @ProcessID, @End, @RowsInserted, @RowsUpdated, @RowsDeleted     		                                */
    /*	USAGE:      exec [raw].[Update_Process_Log] @ProcessID, @End, @RowsInserted, @RowsUpdated, @RowsDeleted                 */
    /*==========================================================================================================================*/
    /*	MODIFICATION HISTORY:																	                                */
    /*	Date		|	Developer			|	Description											                            */
    /* ------------ |----------------------	|-----------------------------------------------------------------------------------*/
    /* 2026-05-27	|	Robin Perotti		|	Initial creation.									                            */
    /****************************************************************************************************************************/

     declare    @Start          datetime
                ,@Duration      int = 0
                ,@Status        int = 3
     
     -- Get The Start Time to Calculate Duration
     select     @Start          =   [ProcessStartDateTime]
     from       [dbo].[Process_Log]
     where      [Process_ID]    =   @ProcessID

     -- Set End Time if not supplied.
    if isnull(@End,'')          =   ''  set     @End            =       getdate()

    -- Get the Duration in minutes.
    select    @Duration         =   datediff(minute, @Start, @End)

    -- Ipdate proces with supplied updates.
    update      [dbo].[Process_Log]
    set         [ProcessEndDateTime]    =       @End,
                [ProcessDuration]       =       @Duration,
                [InsertedRows]          =       @RowsInserted,
                [DeletedRows]           =       @RowsDeleted,
                [UpdatedRows]           =       @RowsUpdated,
                [ProcessStatus]         =       @Status
    where       [Process_ID]            =       @ProcessID

end
