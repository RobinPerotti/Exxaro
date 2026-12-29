SELECT 
    -- Instance & Version Defaults
    SERVERPROPERTY('MachineName') AS HostName,
    SERVERPROPERTY('ServerName') AS FullInstanceName,
    ISNULL(SERVERPROPERTY('InstanceName'), 'MSSQLSERVER (Default)') AS InstanceName,
    SERVERPROPERTY('Edition') AS Edition,
    SERVERPROPERTY('ProductVersion') AS ProductVersion,
    SERVERPROPERTY('ProductLevel') AS ServicePackLevel,
    SERVERPROPERTY('Collation') AS ServerCollation,
    
    -- Authentication & Security Defaults
    CASE SERVERPROPERTY('IsIntegratedSecurityOnly')
        WHEN 1 THEN 'Windows Authentication Only'
        WHEN 0 THEN 'Mixed Mode (Windows & SQL Server)'
    END AS AuthenticationMode,

    -- Default File Paths (SQL Server 2012+)
    SERVERPROPERTY('InstanceDefaultDataPath') AS DefaultDataPath,
    SERVERPROPERTY('InstanceDefaultLogPath') AS DefaultLogPath,
    SERVERPROPERTY('InstanceDefaultBackupPath') AS DefaultBackupPath,
    
    -- Master Database Paths (Reflects original installation root)
    (SELECT physical_name FROM sys.master_files WHERE database_id = 1 AND type = 0) AS MasterDataFile,
    (SELECT physical_name FROM sys.master_files WHERE database_id = 1 AND type = 1) AS MasterLogFile;


