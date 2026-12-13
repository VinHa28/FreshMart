-- FreshMart: database schema (SQL Server 2016 SP1 or later)
-- Run this first (SSMS: F5), then run 02-seed.sql.
-- Meant for a new database: running it twice fails because the tables already exist.
IF DB_ID(N'FreshMart') IS NULL CREATE DATABASE FreshMart;
GO
USE FreshMart;
GO
SET XACT_ABORT ON;
GO

/* ===== Accounts ===== */

-- Roles of back-office staff
CREATE TABLE dbo.Roles (
    RoleId          INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    RoleName        NVARCHAR(50)       NOT NULL UNIQUE
);
GO

-- Admin area accounts
CREATE TABLE dbo.Employees (
    EmployeeId      INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    FullName        NVARCHAR(100)      NOT NULL,
    Email           NVARCHAR(100)      NOT NULL UNIQUE,
    PasswordHash    NVARCHAR(256)      NOT NULL,
    RoleId          INT                NOT NULL REFERENCES dbo.Roles(RoleId),
    IsActive        BIT                NOT NULL DEFAULT 1
);
GO

-- Website members
CREATE TABLE dbo.Customers (
    CustomerId      INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    Username        NVARCHAR(50)       NOT NULL UNIQUE,
    PasswordHash    NVARCHAR(256)      NULL,          -- NULL for Google/Facebook only accounts
    FullName        NVARCHAR(100)      NOT NULL,
    Email           NVARCHAR(100)      NOT NULL UNIQUE,
    PhoneNumber     VARCHAR(20)        NULL,
    Address         NVARCHAR(250)      NULL,
    DateOfBirth     DATE               NULL,
    Avatar          NVARCHAR(250)      NULL,
    IsActive        BIT                NOT NULL DEFAULT 0,
    CreatedAt       DATETIME2          NOT NULL DEFAULT SYSDATETIME()
);
GO

-- Google / Facebook logins
CREATE TABLE dbo.ExternalLogins (
    LoginProvider   VARCHAR(30)        NOT NULL,
    ProviderKey     NVARCHAR(200)      NOT NULL,
    CustomerId      INT                NOT NULL REFERENCES dbo.Customers(CustomerId),
    PRIMARY KEY (LoginProvider, ProviderKey)
);
GO

-- Account activation and password reset
CREATE TABLE dbo.AccountTokens (
    TokenId         INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    CustomerId      INT                NOT NULL REFERENCES dbo.Customers(CustomerId),
    TokenType       VARCHAR(20)        NOT NULL,
    TokenHash       NVARCHAR(256)      NOT NULL,
    ExpiresAt       DATETIME2          NOT NULL,
    IsUsed          BIT                NOT NULL DEFAULT 0
);
GO

/* ===== Catalog ===== */

CREATE TABLE dbo.Categories (
    CategoryId      INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    CategoryName    NVARCHAR(100)      NOT NULL UNIQUE,
    Description     NVARCHAR(500)      NULL,
    Image           NVARCHAR(250)      NULL
);
GO

CREATE TABLE dbo.Suppliers (
    SupplierId      INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    CompanyName     NVARCHAR(150)      NOT NULL,
    Email           NVARCHAR(100)      NULL,
    PhoneNumber     VARCHAR(20)        NULL,
    Address         NVARCHAR(250)      NULL,
    Logo            NVARCHAR(250)      NULL
);
GO

CREATE TABLE dbo.Products (
    ProductId       INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    ProductName     NVARCHAR(150)      NOT NULL,
    CategoryId      INT                NOT NULL REFERENCES dbo.Categories(CategoryId),
    SupplierId      INT                NOT NULL REFERENCES dbo.Suppliers(SupplierId),
    UnitPrice       DECIMAL(18,0)      NOT NULL CHECK (UnitPrice >= 0),
    DiscountPercent DECIMAL(5,2)       NOT NULL DEFAULT 0 CHECK (DiscountPercent BETWEEN 0 AND 100),
    StockQuantity   INT                NOT NULL DEFAULT 0 CHECK (StockQuantity >= 0),
    Image           NVARCHAR(250)      NULL,
    Description     NVARCHAR(MAX)      NULL,
    IsFeatured      BIT                NOT NULL DEFAULT 0,
    ViewCount       INT                NOT NULL DEFAULT 0,
    IsActive        BIT                NOT NULL DEFAULT 1,
    CreatedAt       DATETIME2          NOT NULL DEFAULT SYSDATETIME()
);
GO

/* ===== Orders ===== */

CREATE TABLE dbo.OrderStatuses (
    StatusId        INT                NOT NULL PRIMARY KEY,
    StatusName      NVARCHAR(50)       NOT NULL
);
GO

CREATE TABLE dbo.Orders (
    OrderId         INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    CustomerId      INT                NOT NULL REFERENCES dbo.Customers(CustomerId),
    OrderDate       DATETIME2          NOT NULL DEFAULT SYSDATETIME(),
    DeliveryDate    DATETIME2          NULL,
    ReceiverName    NVARCHAR(100)      NOT NULL,
    ShippingAddress NVARCHAR(250)      NOT NULL,
    ReceiverPhone   VARCHAR(20)        NOT NULL,
    ShippingFee     DECIMAL(18,0)      NOT NULL DEFAULT 0,
    PaymentMethod   VARCHAR(20)        NOT NULL DEFAULT 'COD',   -- COD, PayPal, VNPay
    IsPaid          BIT                NOT NULL DEFAULT 0,
    TransactionId   NVARCHAR(100)      NULL,
    StatusId        INT                NOT NULL DEFAULT 0 REFERENCES dbo.OrderStatuses(StatusId),
    EmployeeId      INT                NULL REFERENCES dbo.Employees(EmployeeId),
    Note            NVARCHAR(500)      NULL
);
GO

CREATE TABLE dbo.OrderDetails (
    OrderDetailId   INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    OrderId         INT                NOT NULL REFERENCES dbo.Orders(OrderId),
    ProductId       INT                NOT NULL REFERENCES dbo.Products(ProductId),
    UnitPrice       DECIMAL(18,0)      NOT NULL,       -- price at the time of ordering
    Quantity        INT                NOT NULL CHECK (Quantity > 0),
    DiscountPercent DECIMAL(5,2)       NOT NULL DEFAULT 0,
    UNIQUE (OrderId, ProductId)
);
GO

/* ===== Extras ===== */

CREATE TABLE dbo.Reviews (
    ReviewId        INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    CustomerId      INT                NOT NULL REFERENCES dbo.Customers(CustomerId),
    ProductId       INT                NOT NULL REFERENCES dbo.Products(ProductId),
    Rating          TINYINT            NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    Comment         NVARCHAR(1000)     NULL,
    CreatedAt       DATETIME2          NOT NULL DEFAULT SYSDATETIME(),
    UNIQUE (CustomerId, ProductId)
);
GO

CREATE TABLE dbo.Banners (
    BannerId        INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    Title           NVARCHAR(150)      NOT NULL,
    Image           NVARCHAR(250)      NOT NULL,
    LinkUrl         NVARCHAR(250)      NULL,
    DisplayOrder    INT                NOT NULL DEFAULT 0,
    IsVisible       BIT                NOT NULL DEFAULT 1
);
GO

CREATE INDEX IX_Products_CategoryId ON dbo.Products(CategoryId);
CREATE INDEX IX_Products_SupplierId ON dbo.Products(SupplierId);
CREATE INDEX IX_Orders_CustomerId   ON dbo.Orders(CustomerId);
CREATE INDEX IX_Orders_OrderDate    ON dbo.Orders(OrderDate);
GO
