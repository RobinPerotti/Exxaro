CREATE SEQUENCE dbo.ETLProcessRunSequence
    AS BIGINT
    START WITH 1
    INCREMENT BY 1;
GO

DECLARE @ProcessRunID VARCHAR(30);
DECLARE @SequenceNo BIGINT;

SET @SequenceNo =
    NEXT VALUE FOR dbo.ETLProcessRunSequence;

SET @ProcessRunID =
    CONCAT(
        'ETL-',
        CONVERT(CHAR(8), GETDATE(), 112),
        '-',
        RIGHT(
            '000000' + CAST(@SequenceNo AS VARCHAR(20)),
            6
        )
    );
