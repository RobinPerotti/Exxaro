set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[EmployeeCommunicationDetails](
			[EmpComDetID]										bigint identity(1,1) primary key,
			[Client]											nvarchar(3)		null,
			[Personnelnumber]									nvarchar(8)		null,
			[Subtype]											nvarchar(4)		null,
			[ObjectIdentification]								nvarchar(2)		null,
			[LockIndicatorforHRMasterDataRecord]				nvarchar(1)		null,
			[EndDate]											nvarchar(10)	null,
			[StartDate]											nvarchar(10)	null,
			[NumberofInfotypeRecordWithSameKey]					nvarchar(3)		null,
			[DateofLastChange]									nvarchar(10)	null,
			[Nameofpersonwhochangedobject]						nvarchar(12)	null,
			[HistoricalRecordFlag]								nvarchar(1)		null,
			[TextExistsforInfotype]								nvarchar(1)		null,
			[ReferenceFieldsExist(Primary/SecondaryCosts)]		nvarchar(1)		null,
			[ConfirmationFieldsExist]							nvarchar(1)		null,
			[InfotypeScreenControl]								nvarchar(2)		null,
			[ReasonforChangingMasterData]						nvarchar(2)		null,
			[GroupingValueforPersonnelAssignments]				nvarchar(4)		null,
			[CommunicationType]									nvarchar(4)		null,
			[CommunicationIdentification/Number]				nvarchar(30)	null,
			[Communication:LongIdentification/Number]			nvarchar(241)	null,
			[LoadDate]											datetime		default getdate(),
			[Report ID]											int				null
) on [PRIMARY]
go			

create unique index idx_employeecommunicationdetails_unique_empcomdetid 
on [dim].[EmployeeCommunicationDetails] ([EmpComDetID])

create index idx_employeecommunicationdetails_client
on [dim].[EmployeeCommunicationDetails] ([Client])

create index idx_employeecommunicationdetails_personnelnumber
on [dim].[EmployeeCommunicationDetails] ([Personnelnumber])
