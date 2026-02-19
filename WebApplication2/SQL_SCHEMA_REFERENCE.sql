-- ============================================================================
-- STUDENT PAYMENT SYSTEM - DATABASE SCHEMA REFERENCE
-- SQL Server
-- ============================================================================

-- NOTE: These tables should already exist. This is a reference for verification.
-- DO NOT run this if tables already exist - it will fail.

-- ============================================================================
-- TABLE 1: Fees Table
-- ============================================================================
-- This table stores the total fee for each student admission
CREATE TABLE Fees (
    FeeID INT PRIMARY KEY IDENTITY(1,1),
    AdmissionID INT NOT NULL,
    TotalFee DECIMAL(10, 2) NOT NULL,
    IsActive BIT NOT NULL DEFAULT 1,
    CreatedOn DATETIME DEFAULT GETDATE(),
    UpdatedOn DATETIME DEFAULT GETDATE(),
    
    CONSTRAINT UK_AdmissionID UNIQUE(AdmissionID)
);

-- Sample data
INSERT INTO Fees (AdmissionID, TotalFee, IsActive) VALUES
(101, 50000.00, 1),
(102, 45000.00, 1),
(103, 60000.00, 1),
(104, 55000.00, 1),
(105, 48000.00, 1);

-- ============================================================================
-- TABLE 2: Payment Table
-- ============================================================================
-- This table stores payment information for each student
CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY IDENTITY(1,1),
    AdmissionID INT NOT NULL,
    PaymentType VARCHAR(50) NOT NULL,  -- 'LumpSum' or 'Installment'
    TotalFee DECIMAL(10, 2) NOT NULL,
    DownPayment DECIMAL(10, 2) DEFAULT 0,
    RemainingAmount DECIMAL(10, 2) NOT NULL,
    NoOfInstallments INT DEFAULT 1,
    CreatedOn DATETIME DEFAULT GETDATE(),
    UpdatedOn DATETIME DEFAULT GETDATE(),
    Status VARCHAR(50) DEFAULT 'Pending',  -- 'Pending', 'Completed', 'Partial'
    
    CONSTRAINT FK_Payment_Fees FOREIGN KEY(AdmissionID) REFERENCES Fees(AdmissionID),
    CONSTRAINT CHK_PaymentType CHECK(PaymentType IN ('LumpSum', 'Installment')),
    CONSTRAINT CHK_PaymentStatus CHECK(Status IN ('Pending', 'Completed', 'Partial'))
);

-- Create index for faster lookups
CREATE INDEX IDX_Payment_AdmissionID ON Payment(AdmissionID);
CREATE INDEX IDX_Payment_Status ON Payment(Status);

-- ============================================================================
-- TABLE 3: Installments Table
-- ============================================================================
-- This table stores individual installment records for payment plans
CREATE TABLE Installments (
    InstallmentID INT PRIMARY KEY IDENTITY(1,1),
    PaymentID INT NOT NULL,
    InstallmentNo INT NOT NULL,
    InstallmentAmount DECIMAL(10, 2) NOT NULL,
    DueDate DATETIME NOT NULL,
    Paid BIT DEFAULT 0,
    PaidDate DATETIME NULL,
    PaymentMethod VARCHAR(50) NULL,  -- 'Cash', 'Cheque', 'Online', etc.
    TransactionID VARCHAR(100) NULL,  -- For online payments
    Notes NVARCHAR(500) NULL,
    CreatedOn DATETIME DEFAULT GETDATE(),
    UpdatedOn DATETIME DEFAULT GETDATE(),
    
    CONSTRAINT FK_Installments_Payment FOREIGN KEY(PaymentID) REFERENCES Payment(PaymentID),
    CONSTRAINT CHK_InstallmentAmount CHECK(InstallmentAmount > 0)
);

-- Create indexes for faster queries
CREATE INDEX IDX_Installments_PaymentID ON Installments(PaymentID);
CREATE INDEX IDX_Installments_DueDate ON Installments(DueDate);
CREATE INDEX IDX_Installments_Paid ON Installments(Paid);

-- ============================================================================
-- USEFUL QUERIES FOR REPORTING
-- ============================================================================

-- Query 1: Get payment summary for a student
SELECT 
    f.AdmissionID,
    f.TotalFee,
    p.PaymentID,
    p.PaymentType,
    p.NoOfInstallments,
    p.Status,
    p.CreatedOn
FROM Fees f
LEFT JOIN Payment p ON f.AdmissionID = p.AdmissionID
WHERE f.AdmissionID = 101;

-- Query 2: Get all pending installments
SELECT 
    i.InstallmentID,
    i.InstallmentNo,
    i.InstallmentAmount,
    i.DueDate,
    f.AdmissionID,
    DATEDIFF(DAY, GETDATE(), i.DueDate) AS DaysOverdue
FROM Installments i
JOIN Payment p ON i.PaymentID = p.PaymentID
JOIN Fees f ON p.AdmissionID = f.AdmissionID
WHERE i.Paid = 0
ORDER BY i.DueDate;

-- Query 3: Get paid installments for a payment
SELECT 
    i.InstallmentNo,
    i.InstallmentAmount,
    i.DueDate,
    i.PaidDate,
    DATEDIFF(DAY, i.DueDate, i.PaidDate) AS DaysLate
FROM Installments i
WHERE i.PaymentID = 1
AND i.Paid = 1;

-- Query 4: Get total collection by payment type
SELECT 
    p.PaymentType,
    COUNT(*) AS NumberOfPayments,
    SUM(p.TotalFee) AS TotalCollected,
    AVG(p.TotalFee) AS AverageAmount
FROM Payment p
GROUP BY p.PaymentType;

-- Query 5: Get students with overdue installments
SELECT 
    DISTINCT f.AdmissionID,
    f.TotalFee,
    COUNT(i.InstallmentID) AS PendingInstallments,
    MIN(i.DueDate) AS OldestDueDate
FROM Fees f
JOIN Payment p ON f.AdmissionID = p.AdmissionID
JOIN Installments i ON p.PaymentID = i.PaymentID
WHERE i.Paid = 0
AND i.DueDate < GETDATE()
GROUP BY f.AdmissionID, f.TotalFee
ORDER BY OldestDueDate;

-- Query 6: Calculate collection percentage
SELECT 
    f.AdmissionID,
    f.TotalFee,
    SUM(CASE WHEN i.Paid = 1 THEN i.InstallmentAmount ELSE 0 END) AS AmountPaid,
    ROUND((SUM(CASE WHEN i.Paid = 1 THEN i.InstallmentAmount ELSE 0 END) / f.TotalFee) * 100, 2) AS CollectionPercentage
FROM Fees f
LEFT JOIN Payment p ON f.AdmissionID = p.AdmissionID
LEFT JOIN Installments i ON p.PaymentID = i.PaymentID
GROUP BY f.AdmissionID, f.TotalFee;

-- ============================================================================
-- MAINTENANCE QUERIES
-- ============================================================================

-- Backup Payment Data
BACKUP DATABASE EnquiryDB 
TO DISK = 'C:\Backups\EnquiryDB.bak'
WITH INIT, COMPRESSION;

-- Check database integrity
DBCC CHECKDB (EnquiryDB) WITH NO_INFOMSGS;

-- Update indexes
ALTER INDEX ALL ON Payment REBUILD;
ALTER INDEX ALL ON Installments REBUILD;

-- Check for orphaned installments (optional cleanup)
SELECT i.* 
FROM Installments i
LEFT JOIN Payment p ON i.PaymentID = p.PaymentID
WHERE p.PaymentID IS NULL;

-- ============================================================================
-- STORED PROCEDURES (Optional Enhancements)
-- ============================================================================

-- Stored Procedure: Get payment details with installments
CREATE PROCEDURE sp_GetPaymentDetails
    @AdmissionID INT
AS
BEGIN
    SELECT 
        f.AdmissionID,
        f.TotalFee,
        p.PaymentID,
        p.PaymentType,
        p.Status,
        i.InstallmentNo,
        i.InstallmentAmount,
        i.DueDate,
        i.Paid,
        i.PaidDate
    FROM Fees f
    LEFT JOIN Payment p ON f.AdmissionID = p.AdmissionID
    LEFT JOIN Installments i ON p.PaymentID = i.PaymentID
    WHERE f.AdmissionID = @AdmissionID
    ORDER BY p.CreatedOn DESC, i.InstallmentNo;
END;

-- Usage: EXEC sp_GetPaymentDetails @AdmissionID = 101;

-- ============================================================================
-- DATA INTEGRITY CHECKS
-- ============================================================================

-- Check 1: Verify all payments have corresponding fee records
SELECT p.PaymentID, p.AdmissionID
FROM Payment p
LEFT JOIN Fees f ON p.AdmissionID = f.AdmissionID
WHERE f.FeeID IS NULL;

-- Check 2: Verify installment amounts match payment total fee
SELECT 
    p.PaymentID,
    p.TotalFee,
    SUM(i.InstallmentAmount) AS InstalledTotal,
    p.TotalFee - SUM(i.InstallmentAmount) AS Difference
FROM Payment p
LEFT JOIN Installments i ON p.PaymentID = i.PaymentID
GROUP BY p.PaymentID, p.TotalFee
HAVING p.TotalFee != SUM(i.InstallmentAmount);

-- Check 3: Find payments with missing installments
SELECT 
    p.PaymentID,
    p.NoOfInstallments,
    COUNT(i.InstallmentID) AS ActualInstallments
FROM Payment p
LEFT JOIN Installments i ON p.PaymentID = i.PaymentID
GROUP BY p.PaymentID, p.NoOfInstallments
HAVING p.NoOfInstallments != COUNT(i.InstallmentID);

-- ============================================================================
-- END OF SCHEMA REFERENCE
-- ============================================================================
