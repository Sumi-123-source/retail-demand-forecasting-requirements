-- Retail Demand Forecasting System: relational schema (SQL Server syntax)

CREATE TABLE [Product] (
  [ProductID] Varchar(25),
  [Name] Char(20),
  [Category] Char(30),
  [UnitPrice] Int,
  PRIMARY KEY ([ProductID])
);

CREATE TABLE [Order] (
  [OrderID] Int,
  [Date] DateTime,
  [TotalAmount] Int,
  [PaymentType] Varchar(15),
  PRIMARY KEY ([OrderID])
);

CREATE TABLE [OrderDetail] (
  [OrderDetailID] Int,
  [Quantity] Int,
  [Price] Int,
  [ProductID] Varchar(25),
  [OrderID] Int,
  PRIMARY KEY ([OrderDetailID]),
  CONSTRAINT [FK_OrderDetail.ProductID]
    FOREIGN KEY ([ProductID])
      REFERENCES [Product]([ProductID]),
  CONSTRAINT [FK_OrderDetail.OrderID]
    FOREIGN KEY ([OrderID])
      REFERENCES [Order]([OrderID])
);

CREATE TABLE [Employee] (
  [EmployeeID] Int,
  [Name] Char(30),
  [Role] Varchar(30),
  [ShiftSchedule] DateTime,
  PRIMARY KEY ([EmployeeID])
);

CREATE TABLE [Store] (
  [Location] Varchar(20),
  [Region] Char(20),
  [StoreID] Int,
  PRIMARY KEY ([StoreID])
);

CREATE TABLE [Inventory] (
  [InventoryID] Int,
  [ProductID] Varchar(25),
  [StoreID] Int,
  [QuantityAvailable] Int,
  PRIMARY KEY ([InventoryID]),
  CONSTRAINT [FK_Inventory.StoreID]
    FOREIGN KEY ([StoreID])
      REFERENCES [Store]([StoreID]),
  CONSTRAINT [FK_Inventory.ProductID]
    FOREIGN KEY ([ProductID])
      REFERENCES [Product]([ProductID])
);

CREATE TABLE [Forecast] (
  [ForecastID] Int,
  [ProductID] Varchar(25),
  [ForecastDate] DateTime,
  [PredictedQty] Int,
  PRIMARY KEY ([ForecastID]),
  CONSTRAINT [FK_Forecast.ProductID]
    FOREIGN KEY ([ProductID])
      REFERENCES [Product]([ProductID])
);

CREATE TABLE [Event] (
  [EventID] Varchar(25),
  [Name] Char(20),
  [Date] DateTime,
  [Region] Varchar(25),
  PRIMARY KEY ([EventID])
);

CREATE TABLE [Promotion] (
  [PromoID] Int,
  [ProductID] Varchar(25),
  [StartDate] DateTime,
  [EndDate] DateTime,
  [Discount] Int,
  PRIMARY KEY ([PromoID]),
  CONSTRAINT [FK_Promotion.ProductID]
    FOREIGN KEY ([ProductID])
      REFERENCES [Product]([ProductID])
);
