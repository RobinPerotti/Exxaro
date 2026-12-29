set ansi_nulls on
go 

set quoted_identifier on
go

create procedure [raw].[Insert_Process_Log]
                (
                 @Name      nvarchar(256)	
                ,@Desc      nvarchar(max)	
                ,@Start     datetime						
                ,@LastStep  int				
                ,@StartStep int				
                ,@User      nvarchar(200)	
                ,@ProcessID int output
                )
as
begin
  set nocount on;

    /****************************************************************************************************************************/
    /*	NAME:       raw.Insert_Process_Log    													                                */
    /*	PURPOSE:	Insert Process Log row and Details, and return the ProcessID of the Process inserted.                       */
    /****************************************************************************************************************************/
    /*	AUTHOR:          Robin Perotti															                                */
    /*	CREATED:         2026-06-17																                                */
    /****************************************************************************************************************************/
    /*	DEPENDENCIES:   The supplied parameters supplied inserts the Process Log row, and return the ID of the row inserted.    */
    /*	RDM_Finance:    [dbo].[Process_Log]                                					                                    */
    /*	                    																	                                */
    /****************************************************************************************************************************/
    /*	PARAMETERS:     All Parameters must be supplied to insert therow into the Table, 							            */
    /*	The output parameter returns the ID of the inserted row. @Name, @Desc, @Start, @LastStep, @StartStep, @User,     		*/
    /*	The output parameter not to be supplied, it will return the ID of the Process. @ProcessID                    			*/
    /*	USAGE:      exec [raw].[Insert_Process_Log] @Name, @Desc, @Start, @LastStep, @StartStep, @User, @ProcessID output       */
    /*==========================================================================================================================*/
    /*	MODIFICATION HISTORY:																	                                */
    /*	Date		|	Developer			|	Description											                            */
    /* ------------ |----------------------	|-----------------------------------------------------------------------------------*/
    /* 2026-05-27	|	Robin Perotti		|	Initial creation.									                            */
    /****************************************************************************************************************************/

     declare  @End              datetime    =   getdate()
             ,@Duration         int         =   0  
             ,@RowsInserted     int         =   0                                   
             ,@RowsUpdated      int         =   0                       
             ,@RowsDeleted      int         =   0                       
             ,@Status           int         =   1                      
    
    -- Set Parameters if not supplied correctly.
    if isnulL(@Name,'') = ''
        begin
            set @Name   =   'New Process Initiated without a Name provided.'
        end

    if isnulL(@Desc,'') = ''
        begin
            set @Desc   =   'New Process Initiated without a Description provided.'
        end

    if isnull(@Start,'')        =   ''  set     @Start          =       getdate()
    if isnull(@User,'')         =   ''  set     @User           =       'dbo' 
    if isnull(@LastStep,'')     =   ''  set     @LastStep       =       1
    if isnull(@StartStep,'')    =   ''  set     @StartStep      =       1
    select    @Duration         =   datediff(minute, @Start, @End)

    -- Insert Process row with supplied Parameters.
    insert into  [dbo].[Process_Log]
                 ([ProcessName],[ProcessDescription],[ProcessStartDateTime],[ProcessEndDateTime],[ProcessDuration]
                 ,[InsertedRows],[DeletedRows],[UpdatedRows],[ProcessTotalSteps],[ProcessStartStep],[ProcessUser]
                 ,[ProcessStatus])
    values       (@Name, @Desc, @Start, null, @Duration, @RowsInserted, @RowsUpdated, @RowsDeleted, @LastStep, @StartStep, @User, @Status)

    -- Get Process ID to return for inserted row.
    select      @ProcessID              =       Process_ID
    from        [dbo].[Process_Log]
    where       [ProcessName]           =       @Name
      and       [ProcessDescription]    =       @Desc
      and       [ProcessStartDateTime]  =       @Start
      and       [ProcessUser]           =       @User
      and       [ProcessStatus]         =       @Status


    /* @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ RESULT @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ */

            select @ProcessID


end
