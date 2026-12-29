ALTER   PROCEDURE [dbo].[usp_SQLAgentJobStatusReport_Email]
    @SSISOnly                  BIT           = 1,     -- 1 = only jobs with an SSIS step, 0 = all Agent jobs
    @EnabledOnly                BIT           = 1,     -- 1 = only enabled jobs
    @HistoryDaysForAvg          INT           = 30,    -- how far back to average run duration
    @DurationAnomalyMultiplier  DECIMAL(4,2)  = 1.20,  -- flag last run yellow if > this x average
    @ProfileName                NVARCHAR(128) = 'DBA',
    @Recipients                 NVARCHAR(MAX) = 'Nyiko.Mabuza@exxaro.com; Khodani.Ramakulukusha@exxaro.com; Samuel.Moreotsile@exxaro.com; Isaac.Choma@exxaro.com; Robin.Perotti@exxaro.com; Rachael.Khumalo@exxaro.com; Lincoln.Muchemwa@exxaro.com; Welheminah.Makhuvha@exxaro.com',
    @SendEmail                  BIT           = 1      -- 0 = just build/print HTML, don't send
AS
BEGIN
    SET NOCOUNT ON;

     DECLARE @CurrentSessionId INT;
    SELECT TOP 1 @CurrentSessionId = session_id
    FROM msdb.dbo.syssessions
    ORDER BY agent_start_date DESC;

    DECLARE @HistoryCutoff INT = CONVERT(INT, CONVERT(VARCHAR(8), DATEADD(DAY, -@HistoryDaysForAvg, GETDATE()), 112));

    
    DECLARE @HTML NVARCHAR(MAX) =
        N'<html><body style="font-family:Segoe UI, Arial, sans-serif; font-size:12px;">' +
        N'<h3>SQL Agent Job Status Report - As of ' + CONVERT(VARCHAR(20), GETDATE(), 120) + N'</h3>' +
        N'<table border="1" cellpadding="6" cellspacing="0" style="border-collapse:collapse; width:100%;">' +
        N'<tr style="background-color:#2F5496; color:white;">' +
        N'<th>Job Name</th><th>Desc</th><th>Owner</th><th>Enabled</th><th>Schfd</th>' +
        N'<th>Last Run Date</th><th>Last Run Duration</th><th>Avg Duration</th><th>Trend</th>' +
        N'<th>Next Scheduled Run</th><th>Frequency Type</th><th>Occurrence</th><th>Frequency</th>' +
        N'</tr>' +
        @Rows +
        N'</table></body></html>';

    IF @SendEmail = 1
    BEGIN
        EXEC msdb.dbo.sp_send_dbmail
            @profile_name = @ProfileName,
            @recipients   = @Recipients,
            @subject      = N'SQL Agent Job Status Report',
            @body         = @HTML,
            @body_format  = 'HTML';
    END
    ELSE
    BEGIN
        SELECT @HTML AS ReportHTML;   -- so you can preview it without sending
    END

    DROP TABLE #Jobs, #LastRun, #AvgDuration, #Running, #Schedule, #Report;
END
