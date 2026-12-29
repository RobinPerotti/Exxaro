USE [RDM_Finance]
GO

/****** Object:  Table [staging].[COBK]    Script Date: 2026/10/22 08:36:36 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [staging].[COBK](
	[COBKID]		bigint identity(1,1) primary key,
	[MANDT]		nvarchar(3)		null,				-- Client
	[KOKRS]		nvarchar(4)		null,				-- Controlling Area
	[BELNR]		nvarchar(10)	null,				-- Document Number
	[GJAHR]		nvarchar(4)		null,				-- Fiscal Year
	[VERSN]		nvarchar(3)		null,				-- Version
	[VRGNG]		nvarchar(4)		null,				-- Business Transactions
	[TIMESTMP]  numeric(28,0)	not null,		 
	[PERAB]		nvarchar(3)    null,				-- From Period
	[PERBI]		nvarchar(3)    null,				-- To Period
	[BLDAT]		nvarchar(20)   null,				-- Document Date
	[BUDAT]		nvarchar(20)   null,				-- Posting Date
	[CPUDT]		nvarchar(20)   null,				-- Date Created
	[USNAM]		nvarchar(12)   null,				-- Created User
	[BLTXT]		nvarchar(50)   null,				-- Header Text
	[STFLG]		nvarchar(1)    null,				-- Reversal Flag
	[STOKZ]		nvarchar(1)    null,				-- Reversed Flag Complete
	[REFBT]		nvarchar(1)    null,				-- Document Type A – Settlement  F – Financial Accounting, K – Cost Accounting, R – Accounting document
	[REFBN]		nvarchar(10)   null,				-- Reference Document Number
	[REFBK]		nvarchar(4)    null,				-- Company Code of FI Document
	[REFGJ]		nvarchar(4)    null,				-- Fiscal year of reference document
	[BLART]		nvarchar(2)    null,				-- Document Type of the FI
	[ORGVG]		nvarchar(4)    null,				 
	[SUMBZ]		nvarchar(20)   null,				-- Number of posting lines
	[DELBZ]		nvarchar(20)   null,				-- Number of Deleted Line Items
	[WSDAT]		nvarchar(20)   null,				-- Value Date for Currency Translation
	[KURST]		nvarchar(4)    null,				-- Exchange Rate Type
	[VARNR]		nvarchar(5)    null,				
	[KWAER]		nvarchar(5)    null,				-- Controlling area currency
	[CTYP1]		nvarchar(2)    null,				-- Currency Type 1 
	[CTYP2]		nvarchar(2)    null,				
	[CTYP3]		nvarchar(2)    null,
	[CTYP4]		nvarchar(2)    null,
	[AWTYP]		nvarchar(5)    null,
	[AWORG]		nvarchar(10)   null,
	[LOGSYSTEM] nvarchar(10)   null,
	[CPUTM]		nvarchar(20)	null,
	[ALEBZ]		nvarchar(20)   null,			  -- Number of Posting Rows
	[ALEBN]		nvarchar(10)   null,
	[AWSYS]		nvarchar(10)   null,
	[AWREF_REV] nvarchar(10)   null,
	[AWORG_REV] nvarchar(10)   null,
	[VALDT]		nvarchar(20)   null,
	[LoadDateTime]	datetime    default getdate(),
) on [PRIMARY]
go

create unique index idx_cobk_unique_cobkid
   on	[staging].[COBK] ([COBKID])

create nonclustered index ncidx_cobk_document_number
   on	[staging].[COBK] ([BELNR])

create nonclustered index ncidx_cobk_controlling_area
   on	[staging].[COBK] ([KOKRS])

create nonclustered index ncidx_cobk_financial_year
   on	[staging].[COBK] ([GJAHR])

create nonclustered index ncidx_cobk_from_period
   on	[staging].[COBK] ([PERAB])

create nonclustered index ncidx_cobk_to_period
   on	[staging].[COBK] ([PERBI])

create nonclustered index ncidx_cobk_documentdate
   on	[staging].[COBK] ([BLDAT])

create nonclustered index ncidx_cobk_postingdate
   on	[staging].[COBK] ([BUDAT])