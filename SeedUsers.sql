USE WarehouseAccountingDB;
GO

DECLARE @AdminRoleId INT = (SELECT Id FROM Roles WHERE RoleName = 'Admin');
DECLARE @ModeratorRoleId INT = (SELECT Id FROM Roles WHERE RoleName = 'Moderator');
DECLARE @CashierRoleId INT = (SELECT Id FROM Roles WHERE RoleName = 'Cashier');
DECLARE @CustomerRoleId INT = (SELECT Id FROM Roles WHERE RoleName = 'Customer');

INSERT INTO Users (FullName, Username, PasswordHash, RoleId)
VALUES 
('System Admin', 'admin', 'A6xnQhbz4sY8PerzEbrmheuQD0D9GLSpr28iGUP7Si8=', @AdminRoleId),
('System Moderator', 'moderator', 'A6xnQhbz4sY8PerzEbrmheuQD0D9GLSpr28iGUP7Si8=', @ModeratorRoleId),
('System Cashier', 'cashier', 'A6xnQhbz4sY8PerzEbrmheuQD0D9GLSpr28iGUP7Si8=', @CashierRoleId),
('Default Customer', 'customer', 'A6xnQhbz4sY8PerzEbrmheuQD0D9GLSpr28iGUP7Si8=', @CustomerRoleId);
GO
