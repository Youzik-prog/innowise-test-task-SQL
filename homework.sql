CREATE DATABASE BankSystem;
GO

USE BankSystem;
GO

CREATE TABLE SocialStatuses (
    StatusID INT IDENTITY(1,1) PRIMARY KEY,
    StatusName NVARCHAR(50) NOT NULL UNIQUE,
    Description NVARCHAR(255) NULL
);

CREATE TABLE Cities (
    CityID INT IDENTITY(1,1) PRIMARY KEY,
    CityName NVARCHAR(100) NOT NULL UNIQUE,
    Region NVARCHAR(100) NULL
);

CREATE TABLE Banks (
    BankID INT IDENTITY(1,1) PRIMARY KEY,
    BankName NVARCHAR(100) NOT NULL UNIQUE,
    LicenseNumber NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Branches (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BankID INT NOT NULL FOREIGN KEY REFERENCES Banks(BankID),
    CityID INT NOT NULL FOREIGN KEY REFERENCES Cities(CityID),
    BranchName NVARCHAR(100) NOT NULL,
    Address NVARCHAR(255) NOT NULL,
    PhoneNumber NVARCHAR(20) NULL
);

CREATE TABLE Clients (
    ClientID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    PhoneNumber NVARCHAR(20) NULL UNIQUE,
    Email NVARCHAR(100) NULL UNIQUE,
    StatusID INT NOT NULL FOREIGN KEY REFERENCES SocialStatuses(StatusID)
);

CREATE TABLE Accounts (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    ClientID INT NOT NULL FOREIGN KEY REFERENCES Clients(ClientID),
    BranchID INT NOT NULL FOREIGN KEY REFERENCES Branches(BranchID),
    AccountNumber NVARCHAR(20) NOT NULL UNIQUE,
    Balance DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    OpenDate DATE NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Cards (
    CardID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL FOREIGN KEY REFERENCES Accounts(AccountID),
    CardNumber NVARCHAR(16) NOT NULL UNIQUE,
    Balance DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    ExpiryDate DATE NOT NULL,
    CVV NVARCHAR(3) NOT NULL
);
GO

INSERT INTO SocialStatuses (StatusName, Description) VALUES
('Standard', 'Обычный клиент'),
('Gold', 'Привилегированный клиент'),
('Platinum', 'VIP клиент'),
('Student', 'Студент'),
('Pensioner', 'Пенсионер'),
('Child', 'Детский статус'),
('Corporate', 'Корпоративный клиент'),
('Premium', 'Премиум статус');

INSERT INTO Cities (CityName, Region) VALUES
('Москва', 'Центральный'),
('Санкт-Петербург', 'Северо-Западный'),
('Новосибирск', 'Сибирский'),
('Екатеринбург', 'Уральский'),
('Казань', 'Приволжский'),
('Нижний Новгород', 'Приволжский'),
('Сочи', 'Южный');

INSERT INTO Banks (BankName, LicenseNumber) VALUES
('Сбербанк', '1481'),
('ВТБ', '1000'),
('Альфа-Банк', '1326'),
('Тинькофф', '2673'),
('Газпромбанк', '354'),
('Райффайзенбанк', '3292'),
('Открытие', '2209');

INSERT INTO Branches (BankID, CityID, BranchName, Address, PhoneNumber) VALUES
(1, 1, 'Головной офис Сбер', 'ул. Вавилова, 19', '+74955005500'),
(1, 2, 'Сбер СПб', 'Невский пр., 50', '+78121234567'),
(2, 1, 'ВТБ Москва', 'ул. Пресненская, 10', '+74957894561'),
(2, 3, 'ВТБ Новосибирск', 'ул. Ленина, 15', '+73831234567'),
(3, 1, 'Альфа Москва', 'ул. Тверская, 1', '+74951234567'),
(3, 4, 'Альфа Екатеринбург', 'ул. Малышева, 5', '+73431234567'),
(4, 1, 'Тинькофф Центр', 'ул. Хуторская, 38', '+74951234568'),
(5, 2, 'Газпромбанк СПб', 'Невский пр., 30', '+78129876543');

INSERT INTO Clients (FirstName, LastName, PhoneNumber, Email, StatusID) VALUES
('Иван', 'Иванов', '+79161234567', 'ivanov@mail.com', 1),
('Мария', 'Петрова', '+79169876543', 'petrova@mail.com', 2),
('Алексей', 'Сидоров', '+79031112233', 'sidorov@mail.com', 3),
('Елена', 'Козлова', '+79035556677', 'kozlova@mail.com', 4),
('Дмитрий', 'Смирнов', '+79019998877', 'smirnov@mail.com', 5),
('Ольга', 'Новикова', '+79024445566', 'novikova@mail.com', 6),
('Сергей', 'Волков', '+79037776655', 'volkov@mail.com', 7),
('Анна', 'Павлова', '+79048889900', 'pavlova@mail.com', 8);

INSERT INTO Accounts (ClientID, BranchID, AccountNumber, Balance, OpenDate) VALUES
(1, 1, '40817810000000000001', 150000.00, '2023-01-15'),
(2, 1, '40817810000000000002', 250000.00, '2023-02-20'),
(3, 3, '40817810000000000003', 500000.00, '2023-03-10'),
(4, 2, '40817810000000000004', 75000.00, '2023-04-05'),
(5, 4, '40817810000000000005', 120000.00, '2023-05-12'),
(6, 5, '40817810000000000006', 80000.00, '2023-06-18'),
(7, 6, '40817810000000000007', 300000.00, '2023-07-22'),
(8, 7, '40817810000000000008', 95000.00, '2023-08-30');

INSERT INTO Cards (AccountID, CardNumber, Balance, ExpiryDate, CVV) VALUES
(1, '4276010011223344', 50000.00, '2025-12-31', '123'),
(1, '4276020011223344', 40000.00, '2026-06-30', '456'),
(2, '4276030011223344', 100000.00, '2025-09-30', '789'),
(3, '4276040011223344', 200000.00, '2027-03-31', '321'),
(4, '4276050011223344', 25000.00, '2024-11-30', '654'),
(5, '4276060011223344', 50000.00, '2025-08-31', '987'),
(6, '4276070011223344', 30000.00, '2026-02-28', '159'),
(7, '4276080011223344', 150000.00, '2027-01-31', '753'),
(8, '4276090011223344', 45000.00, '2025-05-31', '258');
GO

-- task 1
SELECT DISTINCT 
    b.BankName,
    b.LicenseNumber
FROM Banks b
INNER JOIN Branches br ON b.BankID = br.BankID
INNER JOIN Cities c ON br.CityID = c.CityID
WHERE c.CityName = 'Москва'
ORDER BY b.BankName;

-- task 2
SELECT 
    c.CardNumber,
    cl.FirstName AS ClientName,
    card.Balance AS CardBalance,
    a.Balance AS AccountBalance,
    bk.BankName
FROM Cards card
INNER JOIN Accounts a ON card.AccountID = a.AccountID
INNER JOIN Clients cl ON a.ClientID = cl.ClientID
INNER JOIN Branches br ON a.BranchID = br.BranchID
INNER JOIN Banks bk ON br.BankID = bk.BankID
ORDER BY bk.BankName, cl.LastName;

-- task 3
SELECT 
    a.AccountNumber,
    a.Balance AS AccountBalance,
    ISNULL(SUM(c.Balance), 0) AS TotalCardsBalance,
    a.Balance - ISNULL(SUM(c.Balance), 0) AS Difference
FROM Accounts a
LEFT JOIN Cards c ON a.AccountID = c.AccountID
GROUP BY a.AccountID, a.AccountNumber, a.Balance
HAVING a.Balance <> ISNULL(SUM(c.Balance), 0)
ORDER BY Difference DESC;

-- task 4.1
SELECT 
    s.StatusName,
    COUNT(c.CardID) AS CardsCount
FROM SocialStatuses s
INNER JOIN Clients cl ON s.StatusID = cl.StatusID
INNER JOIN Accounts a ON cl.ClientID = a.ClientID
INNER JOIN Cards c ON a.AccountID = c.AccountID
GROUP BY s.StatusID, s.StatusName
ORDER BY CardsCount DESC;

-- task 4.2
SELECT 
    s.StatusName,
    (SELECT COUNT(c.CardID) 
     FROM Clients cl2 
     INNER JOIN Accounts a ON cl2.ClientID = a.ClientID
     INNER JOIN Cards c ON a.AccountID = c.AccountID
     WHERE cl2.StatusID = s.StatusID) AS CardsCount
FROM SocialStatuses s
ORDER BY CardsCount DESC;

-- task 5
CREATE PROCEDURE AddBonusByStatus
    @StatusID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM SocialStatuses WHERE StatusID = @StatusID)
        BEGIN
            RAISERROR('Социальный статус с ID %d не существует', 16, 1, @StatusID);
            RETURN;
        END
        
        IF NOT EXISTS (
            SELECT 1 
            FROM Clients cl 
            INNER JOIN Accounts a ON cl.ClientID = a.ClientID 
            WHERE cl.StatusID = @StatusID
        )
        BEGIN
            RAISERROR('У социального статуса с ID %d нет привязанных аккаунтов', 16, 1, @StatusID);
            RETURN;
        END
        
        UPDATE a
        SET Balance = Balance + 10.00
        FROM Accounts a
        INNER JOIN Clients cl ON a.ClientID = cl.ClientID
        WHERE cl.StatusID = @StatusID;
        
        PRINT 'Бонус успешно добавлен на все аккаунты статуса ID: ' + CAST(@StatusID AS NVARCHAR);
        
    END TRY
    BEGIN CATCH
        PRINT 'Ошибка: ' + ERROR_MESSAGE();
    END CATCH
END;
GO

-- task 5 test
SELECT * FROM Accounts a 
INNER JOIN Clients cl ON a.ClientID = cl.ClientID 
WHERE cl.StatusID = 1;

EXEC AddBonusByStatus @StatusID = 1;

SELECT * FROM Accounts a 
INNER JOIN Clients cl ON a.ClientID = cl.ClientID 
WHERE cl.StatusID = 1;


EXEC AddBonusByStatus @StatusID = 999;

-- task 6
SELECT 
    cl.ClientID,
    cl.FirstName + ' ' + cl.LastName AS ClientName,
    a.AccountNumber,
    a.Balance AS TotalAccountBalance,
    ISNULL(SUM(c.Balance), 0) AS TotalCardsBalance,
    a.Balance - ISNULL(SUM(c.Balance), 0) AS AvailableFunds
FROM Clients cl
INNER JOIN Accounts a ON cl.ClientID = a.ClientID
LEFT JOIN Cards c ON a.AccountID = c.AccountID
GROUP BY cl.ClientID, cl.FirstName, cl.LastName, a.AccountNumber, a.Balance
ORDER BY AvailableFunds DESC;

-- task 7
CREATE PROCEDURE TransferToCard
    @AccountID INT,
    @CardID INT,
    @Amount DECIMAL(18,2)
AS
BEGIN
    SET NOCOUNT ON;
    
    BEGIN TRY
        BEGIN TRANSACTION;
        
        IF NOT EXISTS (SELECT 1 FROM Accounts WHERE AccountID = @AccountID)
        BEGIN
            RAISERROR('Аккаунт не найден', 16, 1);
            ROLLBACK TRANSACTION;
            RETURN;
        END
        
        IF NOT EXISTS (SELECT 1 FROM Cards WHERE CardID = @CardID AND AccountID = @AccountID)
        BEGIN
            RAISERROR('Карта не найдена или не принадлежит аккаунту', 16, 1);
            ROLLBACK TRANSACTION;
            RETURN;
        END
        
        DECLARE @AvailableFunds DECIMAL(18,2);
        SELECT @AvailableFunds = a.Balance - ISNULL(SUM(c.Balance), 0)
        FROM Accounts a
        LEFT JOIN Cards c ON a.AccountID = c.AccountID
        WHERE a.AccountID = @AccountID
        GROUP BY a.AccountID, a.Balance;
        
        IF @AvailableFunds < @Amount
        BEGIN
            RAISERROR('Недостаточно доступных средств. Доступно: %.2f', 16, 1, @AvailableFunds);
            ROLLBACK TRANSACTION;
            RETURN;
        END
        
        UPDATE Cards 
        SET Balance = Balance + @Amount 
        WHERE CardID = @CardID;
        
        COMMIT TRANSACTION;
        PRINT 'Перевод успешно выполнен';
        
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        PRINT 'Ошибка перевода: ' + ERROR_MESSAGE();
    END CATCH
END;
GO


SELECT * FROM Accounts WHERE AccountID = 1;
SELECT * FROM Cards WHERE AccountID = 1;
SELECT a.Balance - ISNULL(SUM(c.Balance), 0) AS AvailableFunds
FROM Accounts a
LEFT JOIN Cards c ON a.AccountID = c.AccountID
WHERE a.AccountID = 1
GROUP BY a.AccountID, a.Balance;

EXEC TransferToCard @AccountID = 1, @CardID = 1, @Amount = 10000.00;

SELECT * FROM Cards WHERE AccountID = 1;
SELECT a.Balance - ISNULL(SUM(c.Balance), 0) AS AvailableFunds
FROM Accounts a
LEFT JOIN Cards c ON a.AccountID = c.AccountID
WHERE a.AccountID = 1
GROUP BY a.AccountID, a.Balance;


-- task 8
CREATE TRIGGER CheckAccountBalance
ON Accounts
AFTER UPDATE, INSERT
AS
BEGIN
    SET NOCOUNT ON;
    
    IF EXISTS (
        SELECT 1
        FROM inserted i
        LEFT JOIN (
            SELECT AccountID, SUM(Balance) AS TotalCardsBalance
            FROM Cards
            GROUP BY AccountID
        ) c ON i.AccountID = c.AccountID
        WHERE i.Balance < ISNULL(c.TotalCardsBalance, 0)
    )
    BEGIN
        RAISERROR('Баланс аккаунта не может быть меньше суммы балансов карточек', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO


CREATE TRIGGER CheckCardBalance
ON Cards
AFTER UPDATE, INSERT
AS
BEGIN
    SET NOCOUNT ON;
    
    IF EXISTS (
        SELECT 1
        FROM inserted i
        INNER JOIN Accounts a ON i.AccountID = a.AccountID
        LEFT JOIN (
            SELECT AccountID, SUM(Balance) AS TotalCardsBalance
            FROM Cards
            GROUP BY AccountID
        ) c ON a.AccountID = c.AccountID
        WHERE a.Balance < ISNULL(c.TotalCardsBalance, 0)
    )
    BEGIN
        RAISERROR('Сумма балансов карточек не может превышать баланс аккаунта', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO


SELECT * FROM Accounts WHERE AccountID = 1;
SELECT SUM(Balance) AS TotalCards FROM Cards WHERE AccountID = 1;

BEGIN TRY
    UPDATE Accounts SET Balance = 50000.00 WHERE AccountID = 1;
END TRY
BEGIN CATCH
    PRINT 'Ошибка триггера Accounts: ' + ERROR_MESSAGE();
END CATCH


SELECT * FROM Accounts WHERE AccountID = 1;
SELECT SUM(Balance) AS CurrentTotal FROM Cards WHERE AccountID = 1;

BEGIN TRY
    UPDATE Cards SET Balance = 100000.00 WHERE CardID = 1;
END TRY
BEGIN CATCH
    PRINT 'Ошибка триггера Cards: ' + ERROR_MESSAGE();
END CATCH
