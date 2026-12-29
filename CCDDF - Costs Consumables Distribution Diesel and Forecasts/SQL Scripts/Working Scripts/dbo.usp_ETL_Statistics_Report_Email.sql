USE [master]
go
set ansi_nulls on
go
set quoted_identifier on
go
/*
===============================================================================
ETL Statistics Report - BTE Requirement
===============================================================================
Prerequisites:
    - Database Mail configured with a profile (see usp_SSISJobStatusReport_Email.sql
      notes from earlier if you haven't set this up yet).

Usage:
    EXEC dbo.usp_ETL_Statistics_Report_Email;                        -- defaults
    EXEC dbo.usp_ETL_Statistics_Report_Email 'DBA', 'robin.perotti@exxaro.com', 1;
===============================================================================
*/

create procedure [dbo].[usp_ETL_Statistics_Report_Email]
    @ProfileName                nvarchar(128) = 'DBA',
    @Recipients                 nvarchar(max) = 'Robin.Perotti@exxaro.com',--'Mashadi.Ledwaba@exxaro.com; Robin.Perotti@exxaro.com; Moshekwa.Malatj@exxaro.com',
    @SendEmail                  bit           = 1      -- 0 = just build/print HTML, don't send
as
begin
    set nocount on;

    declare @Rows    nvarchar(max)  =  N'';
    declare @Status  varchar(50)    =  N'Completed', @Band varchar(10)    =  N'#75F94D';
    declare @PackageName varchar(100), @SourceTableName varchar(100), @LastDate datetime, 
            @SourceCount bigint, @StagingCount bigint, @DiffSourceStaged bigint,
            @PendingCount bigint, @FactCount bigint, @DestinationCount bigint, 
            @DiffSourceDest bigint, @DiffStagedDest bigint
   
    declare ETLCursor cursor local fast_forward for
        select    [PackageName], [SourceTableName], [LastDate], [Source Count], [Staging Count], [Diff (Source-Staged)],
                  [Pending Count], [Fact Count], [Destination Count], [Diff (Source-Destination)], [Diff (Staged-Destination)]
        from      [tempdb].[dbo].[ETLStats] (nolock)
        order by  [PackageName];

    open ETLCursor;
    fetch next from ETLCursor into  @PackageName, @SourceTableName, @LastDate, @SourceCount, @StagingCount, @DiffSourceStaged,
                                    @PendingCount, @FactCount, @DestinationCount, @DiffSourceDest, @DiffStagedDest;

    while @@fetch_status = 0
    begin
        set @Rows = @Rows +
            N'<tr><td colspan="13" style="background-color:' + @Band + N';font-weight:bold;font-size:14px;padding:8px;">'
            + @Status + N'</td></tr>';

        select @Rows = @Rows +
            N'<tr>' +
            N'<td>' + @PackageName + N'</td>' +
            N'<td>' + @SourceTableName + N'</td>' +
            N'<td>' + isnull(convert(varchar(20), @LastDate, 120), '') + N'</td>' +
            N'<td style="text-align:center;">' + cast(@SourceCount as varchar(10)) + N'</td>' +
            N'<td style="text-align:center;">' + cast(@StagingCount as varchar(10)) + N'</td>' +
            N'<td style="text-align:center;">' + cast(@DiffSourceStaged as varchar(10)) + N'</td>' +
            N'<td style="text-align:center;">' + cast(@PendingCount as varchar(10)) + N'</td>' +
            N'<td style="text-align:center;">' + cast(@FactCount as varchar(10)) + N'</td>' +
            N'<td style="text-align:center;">' + cast(@DestinationCount as varchar(10)) + N'</td>' +
            N'<td style="text-align:center;">' + cast(@DiffSourceDest as varchar(10)) + N'</td>' +
            N'<td style="text-align:center;">' + cast(@DiffStagedDest as varchar(10)) + N'</td>' +
            N'</tr>'

        fetch next from ETLCursor into @PackageName, @SourceTableName, @LastDate, @SourceCount, @StagingCount, @DiffSourceStaged,
                                       @PendingCount, @FactCount, @DestinationCount, @DiffSourceDest, @DiffStagedDest;
    end

    close ETLCursor;
    deallocate ETLCursor;

    declare @HTML nvarchar(max) =
        N'<html><body style="font-family:Segoe UI, Arial, sans-serif; font-size:12px;">' +
        N'<h3>ETL Statistics Report - As at ' + convert(varchar(20), getdate(), 120) + N'</h3>' +
        N'<table border="1" cellpadding="6" cellspacing="0" style="border-collapse:collapse; width:100%;">' +
        N'<tr style="background-color:#2F5496; color:white;">' +
        N'<th>Package</th><th>Table Name</th><th>Latest Transaction</th><th>Source</th><th>Staging</th><th>Diff (Source-Staging)</th>' +
        N'<th>Pending</th><th>Fact</th><th>Destination (Pend+Fact)</th><th>Diff (Source-Destination)</th><th>Diff (Staging-Destination)</th>' +
        N'</tr>' +
        @Rows +
        N'</table></body></html>';

    if @SendEmail = 1
    begin
        exec msdb.dbo.sp_send_dbmail
            @profile_name = @ProfileName,
            @recipients   = @Recipients,
            @subject      = N'ETL Statistics Report',
            @body         = @HTML,
            @body_format  = 'HTML';
    end
    else
    begin
        select @HTML as ReportHTML;   -- so you can preview it without sending
    end


end
