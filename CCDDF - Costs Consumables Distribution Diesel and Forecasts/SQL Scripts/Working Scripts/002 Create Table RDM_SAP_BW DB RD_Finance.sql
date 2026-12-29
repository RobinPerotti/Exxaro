/****** Object:  Table [dbo].[RDM_SAP_BW]    Script Date: 2026/05/28 08:00:46 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[RDM_SAP_BW](
	[CompanyCode] [nvarchar](4) NULL,
	[ClearedOpenStatus] [nvarchar](10) NULL,
	[ControllingArea] [nvarchar](4) NULL,
	[ClearingStatus2] [nvarchar](1) NULL,
	[Vendor] [nvarchar](10) NULL,
	[Reference] [nvarchar](16) NULL,
	[AssignmentNo] [nvarchar](18) NULL,
	[PostingDate] [nvarchar](10) NULL,
	[DocumentDate] [nvarchar](10) NULL,
	[DocumentNo] [nvarchar](10) NULL,
	[ClearingDate] [nvarchar](10) NULL,
	[PaymentBlock] [nvarchar](1) NULL,
	[DocumentType] [nvarchar](2) NULL,
	[ItemText] [nvarchar](50) NULL,
	[PurchasingDocument] [nvarchar](10) NULL,
	[ClearingDocNumber] [nvarchar](10) NULL,
	[AmtInLocalCurr] [numeric](30, 2) NULL,
	[Ledger] [nvarchar](2) NULL,
	[GL_Account] [nvarchar](10) NULL,
	[ChartOfAccounts] [nvarchar](4) NULL,
	[MovementType] [nvarchar](3) NULL,
	[AccountingDocNo] [nvarchar](6) NULL,
	[ContractNumber] [nvarchar](13) NULL,
	[ContractType] [nvarchar](1) NULL,
	[AllocationNumber] [nvarchar](18) NULL,
	[BaseDate] [nvarchar](10) NULL,
	[ReconciliationAcct] [nvarchar](10) NULL,
	[Order] [nvarchar](12) NULL,
	[FiscalYearPeriod] [nvarchar](15) NULL,
	[TaxCode] [nvarchar](2) NULL,
	[CostCenter] [nvarchar](10) NULL,
	[DocumentStatus] [nvarchar](1) NULL,
	[ReferenceKey] [nvarchar](20) NULL,
	[PaymentReference] [nvarchar](30) NULL,
	[CostElement] [nvarchar](10) NULL,
	[Sp_GLTransType] [nvarchar](1) NULL,
	[SpecGLIndicator] [nvarchar](1) NULL,
	[Transaction] [nvarchar](4) NULL,
	[SalesDocument] [nvarchar](10) NULL,
	[PartnerProfit_CTR] [nvarchar](10) NULL,
	[LineItem] [nvarchar](6) NULL,
	[fiscalYear] [nvarchar](4) NULL,
	[AccountType] [nvarchar](1) NULL,
	[CalYearMonth] [nvarchar](10) NULL,
	[Clearing&Status] [nvarchar](10) NULL,
	[InvoiceReference] [nvarchar](10) NULL,
	[WBSElement] [nvarchar](8) NULL,
	[ContractNo] [nvarchar](10) NULL,
	[POItemNo] [nvarchar](5) NULL,
	[DocNoGLView] [nvarchar](10) NULL,
	[Material_Group] [nvarchar](9) NULL,
	[CreatedOn] [nvarchar](10) NULL,
	[Material] [nvarchar](18) NULL,
	[LoadDate] [datetime] NULL
) ON [PRIMARY]
GO




