declare @SchemaName     varchar(50)     =   'staging'
declare @CreateSchema   varchar(100)    =   'create schema '
declare @SchemaCount    int             =   0

--Create staging schema if it doesn't exist
set     @SchemaName     =   'staging'

select  @SchemaCount    =   count(*) 
from    sys.schemas 
where   [name]          = @SchemaName

if @SchemaCount = 0
    begin
        exec(@CreateSchema + @SchemaName)
        print   'Schema ' + @SchemaName + ' has been Successfully Created.'
    end

if @SchemaCount > 0
    begin
        print   'Schema ' + @SchemaName + ' Allready Exists.'
    end


--Create dim schema if it doesn't exist
set     @SchemaName     =   'dim'

select  @SchemaCount    =   count(*) 
from    sys.schemas 
where   [name]          = @SchemaName

if @SchemaCount = 0
    begin
        exec(@CreateSchema + @SchemaName)
        print   'Schema ' + @SchemaName + ' has been Successfully Created.'
    end

if @SchemaCount > 0
    begin
        print   'Schema ' + @SchemaName + ' Allready Exists.'
    end

--Create fact schema if it doesn't exist
set     @SchemaName     =   'fact'

select  @SchemaCount    =   count(*) 
from    sys.schemas 
where   [name]          = @SchemaName

if @SchemaCount = 0
    begin
        exec(@CreateSchema + @SchemaName)
        print   'Schema ' + @SchemaName + ' has been Successfully Created.'
    end

if @SchemaCount > 0
    begin
        print   'Schema ' + @SchemaName + ' Allready Exists.'
    end