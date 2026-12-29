create table dbo.Source_Tables 
            (
             SourceTableID      int identity(1,1) primary key
            ,SourceTableName    nvarchar(250)   not null
            ,StagingTableName   nvarchar(250)   not null
            ,DestinationTable   nvarchar(250)   not null
            ,IsDeltaLoad        bit             not null    default 0
            ,IsDimension        bit             not null    default 0
            ,IsFact             bit             not null    default 0
            ,IdentityColumn     nvarchar(250)   null
            ,LastInteger        bigint          null
            ,LastDateTime       datetime        null
            ,LastText           nvarchar(max)   null
            )