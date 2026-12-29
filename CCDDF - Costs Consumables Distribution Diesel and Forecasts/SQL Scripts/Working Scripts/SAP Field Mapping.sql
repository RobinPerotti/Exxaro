	[CompanyCode]			[nvarchar](4) NULL,					  [MANDT]			[nvarchar](3)	null,	Company Code ???
	[ClearedOpenStatus]		[nvarchar](10) NULL,				  [KOKRS]			[nvarchar](4)	null,	Controlling Area
	[ControllingArea]		[nvarchar](4) NULL,					  [KOSTL]			[nvarchar](10)	null,	Cost Center
	[ClearingStatus2]		[nvarchar](1) NULL,					  [DATBI]			[nvarchar](10)	null,	To Date
	[Vendor]				[nvarchar](10) NULL,				  [DATAB]			[nvarchar](10)	null,	From Date
	[Reference]				[nvarchar](16) NULL,				  [BKZKP]			[nvarchar](1)	null,	(Blank or X) Determines if Postings can happen
	[AssignmentNo]			[nvarchar](18) NULL,				  [PKZKP]			[nvarchar](1)	null,	(Blank or X) Determines if Primary Costs can happen
	[PostingDate]			[nvarchar](10) NULL,				  [BUKRS]			[nvarchar](4)	null,	Company Code
	[DocumentDate]			[nvarchar](10) NULL,				  [GSBER]			[nvarchar](4)	null,	Business Area
	[DocumentNo]			[nvarchar](10) NULL,				  [KOSAR]			[nvarchar](1)	null,	Cost Center Category
	[ClearingDate]			[nvarchar](10) NULL,				  [VERAK]			[nvarchar](20)	null,	Person Responsible
	[PaymentBlock]			[nvarchar](1) NULL,					  [VERAK_USER]	[nvarchar](12)		null,	Person Responsible User ID
	[DocumentType]			[nvarchar](2) NULL,					  [WAERS]			[nvarchar](5)	null,	Currency Code
	[ItemText]				[nvarchar](50) NULL,				  [KALSM]			[nvarchar](6)	null,	Pricing Procedure (CurrCode)
	[PurchasingDocument]	[nvarchar](10) NULL,				  [TXJCD]			[nvarchar](15)	null,	Tax Code
	[ClearingDocNumber]		[nvarchar](10) NULL,				  [PRCTR]			[nvarchar](10)	null,	Profit Center
	[AmtInLocalCurr]		[numeric](30, 2) NULL,				  [WERKS]			[nvarchar](4)	null,	Plant - Location
	[Ledger]				[nvarchar](2) NULL,					  [LOGSYSTEM]		[nvarchar](10)	null,	Source System
	[GL_Account]			[nvarchar](10) NULL,				  [ERSDA]			[nvarchar](10)	null,	Created On Date
	[ChartOfAccounts]		[nvarchar](4) NULL,					  [USNAM]			[nvarchar](12)	null,	User Name
	[MovementType]			[nvarchar](3) NULL,					  [BKZKS]			[nvarchar](1)	null,	(Blank or X) Determines if Cost Center can be used or not
	[AccountingDocNo]		[nvarchar](6) NULL,					  [BKZER]			[nvarchar](1)	null,	(Blank or X) Determines if Actual Postings can happen
	[ContractNumber]		[nvarchar](13) NULL,				  [BKZOB]			[nvarchar](1)	null,	(Blank or X) Determines Blob Data
	[ContractType]			[nvarchar](1) NULL,					  [PKZKS]			[nvarchar](1)	null,	(Blank or X) Determines if Budget Postings can happen
	[AllocationNumber]		[nvarchar](18) NULL,				  [PKZER]			[nvarchar](1)	null,	(Blank or X) Determines if Planning Postings can happen
	[BaseDate]				[nvarchar](10) NULL,				  [VMETH]			[nvarchar](2)	null,	allocation methods are periodic procedures used to reallocate costs from one cost center to another
	[ReconciliationAcct]	[nvarchar](10) NULL,				  [MGEFL]			[nvarchar](1)	null,	Quantity Allowed	
	[Order]					[nvarchar](12) NULL,				  [ABTEI]			[nvarchar](12)	null,	Department
	[FiscalYearPeriod]		[nvarchar](15) NULL,				  [NKOST]			[nvarchar](10)	null,	Cost Center Level 2
	[TaxCode]				[nvarchar](2) NULL,					  [KVEWE]			[nvarchar](1)	null,	Pricing Condition
	[CostCenter]			[nvarchar](10) NULL,				  [KAPPL]			[nvarchar](2)	null,	subdivision for conditions like Pricind
	[DocumentStatus]		[nvarchar](1) NULL,					  [KOSZSCHL]		[nvarchar](6)	null,	Overhead Key
	[ReferenceKey]			[nvarchar](20) NULL,				  [LAND1]			[nvarchar](3)	null,	Country
	[PaymentReference]		[nvarchar](30) NULL,				  [ANRED]			[nvarchar](15)	null,	Usually Address - Cost Center Code????
	[CostElement]			[nvarchar](10) NULL,				  [NAME1]			[nvarchar](35)	null,	Cost Center NAME	-	cODE
	[Sp_GLTransType]		[nvarchar](1) NULL,					  [NAME2]			[nvarchar](35)	null,	sECOND nAME			-	second code
	[SpecGLIndicator]		[nvarchar](1) NULL,					  [NAME3]			[nvarchar](35)	null,	Third Code
	[Transaction]			[nvarchar](4) NULL,					  [NAME4]			[nvarchar](35)	null,	Fourth Code
	[SalesDocument]			[nvarchar](10) NULL,				  [ORT01]			[nvarchar](35)	null,	City
	[PartnerProfit_CTR]		[nvarchar](10) NULL,				  [ORT02]			[nvarchar](35)	null,	District
	[LineItem]				[nvarchar](6) NULL,					  [STRAS]			[nvarchar](35)	null,	Street Address
	[fiscalYear]			[nvarchar](4) NULL,					  [PFACH]			[nvarchar](10)	null,	P.O Box
	[AccountType]			[nvarchar](1) NULL,					  [PSTLZ]			[nvarchar](10)	null,	Post Code
	[CalYearMonth]			[nvarchar](10) NULL,				  [PSTL2]			[nvarchar](10)	null,	Address 2 - GL Code????
	[Clearing&Status]		[nvarchar](10) NULL,				  [REGIO]			[nvarchar](3)	null,	Region
	[InvoiceReference]		[nvarchar](10) NULL,				  [SPRAS]			[nvarchar](1)	null,	Language
	[WBSElement]			[nvarchar](8) NULL,					  [TELBX]			[nvarchar](15)	null,	Telebox No - Language
	[ContractNo]			[nvarchar](10) NULL,				  [TELF1]			[nvarchar](16)	null,	Telephone 1
	[POItemNo]				[nvarchar](5) NULL,					  [TELF2]			[nvarchar](16)	null,	Telephone 2
	[DocNoGLView]			[nvarchar](10) NULL,				  [TELFX]			[nvarchar](31)	null,	Telephone 3
	[Material_Group]		[nvarchar](9) NULL,					  [TELTX]			[nvarchar](30)	null,	Telephone 4
	[CreatedOn]				[nvarchar](10) NULL,				  [TELX1]			[nvarchar](30)	null,	Telephone 5
	[Material]				[nvarchar](18) NULL,				  [DATLT]			[nvarchar](14)	null,	Line Number
	[LoadDate]				[datetime] NULL						  [DRNAM]			[nvarchar](4)	null,	Printer Name
																  [KHINR]			[nvarchar](12)	null,	Hierarchy Area
																  [CCKEY]			[nvarchar](23)	null,	Cost Center Primary Key
																  [KOMPL]			[nvarchar](1)	null,	Completed Flag
																  [STAKZ]			[nvarchar](1)	null,	Custom Data (Blank or X)
																  [OBJNR]			[nvarchar](22)	null,	Object Numbetr
																  [FUNKT]			[nvarchar](3)	null,	Function
																  [AFUNK]			[nvarchar](3)	null,	Alternate Function
																  [CPI_TEMPL]		[nvarchar](10)	null,	Template 1
																  [CPD_TEMPL]		[nvarchar](10)	null,	Template 2
																  [FUNC_AREA]		[nvarchar](16)	null,	Functional Area
																  [SCI_TEMPL]		[nvarchar](10)	null,	Activity Template
																  [SCD_TEMPL]		[nvarchar](10)	null,	Act Template 2
																  [SKI_TEMPL]		[nvarchar](10)	null,	Act Template 3
																  [SKD_TEMPL]		[nvarchar](10)	null,	Act Template 4
																  [VNAME]			[nvarchar](6)	null,	Other Language Name
																  [RECID]			[nvarchar](2)	null,	Recovery Indicator
																  [ETYPE]			[nvarchar](3)	null,	Investment Type
																  [JV_OTYPE]		[nvarchar](4)	null,	Venture Billing
																  [JV_JIBCL]		[nvarchar](3)	null,	Industry Class
																  [JV_JIBSA]		[nvarchar](5)	null,	Operation Cost Class
																  [FERC_IND]		[nvarchar](4)	null,	Regulatory Flag
																  [LOAD_DATE]		[datetime]		null	Date Loaded