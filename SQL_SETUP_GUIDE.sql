-- =====================================================================
-- STUDENT MANAGEMENT SYSTEM - DATABASE SETUP GUIDE
-- Database: EnquiryDB
-- SQL Server 2016 or Higher
-- =====================================================================
-- EXECUTION ORDER:
-- 1. Create Database
-- 2. Create Tables (Admission, StudentEnquiry, Payment, Installments)
-- 3. Add Primary Keys
-- 4. Add Foreign Keys
-- 5. Insert Sample Data
-- =====================================================================

-- =====================================================================
-- STEP 1: CREATE DATABASE
-- =====================================================================

IF EXISTS (SELECT * FROM sys.databases WHERE name = 'EnquiryDB')
BEGIN
    ALTER DATABASE EnquiryDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE EnquiryDB;
END;

CREATE DATABASE EnquiryDB;
GO

USE EnquiryDB;
GO

-- =====================================================================
-- STEP 2: CREATE TABLES
-- =====================================================================

-- TABLE 1: StudentEnquiry (Parent Table - Enquiry Details)
-- This table stores initial inquiry information from students/parents
CREATE TABLE StudentEnquiry (
    EnquiryID INT PRIMARY KEY IDENTITY(1,1),
    StudentName NVARCHAR(100) NOT NULL,
    FatherName NVARCHAR(100),
    MotherName NVARCHAR(100),
    Contact NVARCHAR(20) NOT NULL,
    Email NVARCHAR(100),
    Occupation NVARCHAR(100),
    GuardianMobile NVARCHAR(20),
    EnquiryDate DATETIME DEFAULT GETDATE(),
    Status NVARCHAR(50) DEFAULT 'Active',
    Notes NVARCHAR(500),
    CreatedDate DATETIME DEFAULT GETDATE(),
    UpdatedDate DATETIME DEFAULT GETDATE()
);

-- TABLE 2: Admission (Parent Table - Main Student Record)
-- This table stores student admission information linked to enquiry
CREATE TABLE Admission (
    AdmissionID INT PRIMARY KEY IDENTITY(1,1),
    EnquiryID INT,
    Name NVARCHAR(100) NOT NULL,
    Gender NVARCHAR(20),
    Contact NVARCHAR(20),
    Email NVARCHAR(100),
    DOB DATE,
    School NVARCHAR(100),
    Standard NVARCHAR(50),
    Subjects NVARCHAR(200),
    FatherName NVARCHAR(100),
    GuardianMobile NVARCHAR(20),
    AdmissionDate DATETIME DEFAULT GETDATE(),
    Status NVARCHAR(50) DEFAULT 'Active',
    CreatedDate DATETIME DEFAULT GETDATE(),
    UpdatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (EnquiryID) REFERENCES StudentEnquiry(EnquiryID)
);

-- TABLE 3: Payment (Parent Table - Payment Records)
-- This table stores overall payment information for each student
CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY IDENTITY(1,1),
    AdmissionID INT NOT NULL,
    TotalFee DECIMAL(10,2) NOT NULL,
    DownPayment DECIMAL(10,2) DEFAULT 0,
    PaidAmount DECIMAL(10,2) DEFAULT 0,
    RemainingAmount DECIMAL(10,2),
    PaymentStartDate DATETIME DEFAULT GETDATE(),
    PaymentEndDate DATE,
    Status NVARCHAR(50) DEFAULT 'Active',
    CreatedDate DATETIME DEFAULT GETDATE(),
    UpdatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (AdmissionID) REFERENCES Admission(AdmissionID)
);

-- TABLE 4: Installments (Child Table - Individual Installment Records)
-- This table stores individual installment details for each payment
CREATE TABLE Installments (
    InstallmentID INT PRIMARY KEY IDENTITY(1,1),
    PaymentID INT NOT NULL,
    InstallmentNo INT NOT NULL,
    DueDate DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Status NVARCHAR(50) DEFAULT 'Pending',
    PaidDate DATE,
    Notes NVARCHAR(200),
    CreatedDate DATETIME DEFAULT GETDATE(),
    UpdatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (PaymentID) REFERENCES Payment(PaymentID)
);

-- =====================================================================
-- STEP 3: CREATE INDEXES FOR PERFORMANCE
-- =====================================================================

-- Indexes on Foreign Keys
CREATE INDEX IX_Admission_EnquiryID ON Admission(EnquiryID);
CREATE INDEX IX_Payment_AdmissionID ON Payment(AdmissionID);
CREATE INDEX IX_Installments_PaymentID ON Installments(PaymentID);

-- Indexes on commonly searched columns
CREATE INDEX IX_StudentEnquiry_Contact ON StudentEnquiry(Contact);
CREATE INDEX IX_Admission_Status ON Admission(Status);
CREATE INDEX IX_Payment_Status ON Payment(Status);
CREATE INDEX IX_Installments_Status ON Installments(Status);
CREATE INDEX IX_Installments_DueDate ON Installments(DueDate);

-- =====================================================================
-- STEP 4: INSERT SAMPLE DATA
-- =====================================================================

-- Insert Sample StudentEnquiry Records
INSERT INTO StudentEnquiry (StudentName, FatherName, MotherName, Contact, Email, Occupation, GuardianMobile, Status, Notes)
VALUES 
('Rahul Kumar', 'Mr. Rajesh Kumar', 'Mrs. Priya Kumar', '9876543210', 'rahul@email.com', 'Business', '9876543210', 'Active', 'Math & Science focused'),
('Priya Singh', 'Mr. Amit Singh', 'Mrs. Kavya Singh', '9876543211', 'priya@email.com', 'Software Engineer', '9876543211', 'Active', 'Science stream interest'),
('Ankit Patel', 'Mr. Vikas Patel', 'Mrs. Neha Patel', '9876543212', 'ankit@email.com', 'Doctor', '9876543212', 'Active', 'Commerce interested'),
('Shreya Sharma', 'Mr. Arjun Sharma', 'Mrs. Deepika Sharma', '9876543213', 'shreya@email.com', 'Teacher', '9876543213', 'Active', 'Science focused');

-- Insert Sample Admission Records (linked to StudentEnquiry)
INSERT INTO Admission (EnquiryID, Name, Gender, Contact, Email, DOB, School, Standard, Subjects, FatherName, GuardianMobile, Status)
VALUES 
(1, 'Rahul Kumar', 'Male', '9876543210', 'rahul@email.com', '2008-05-15', 'St. Xavier School', '10th', 'Mathematics, Physics, Chemistry', 'Mr. Rajesh Kumar', '9876543210', 'Active'),
(2, 'Priya Singh', 'Female', '9876543211', 'priya@email.com', '2007-08-22', 'Delhi Public School', '11th', 'Physics, Chemistry, Biology', 'Mr. Amit Singh', '9876543211', 'Active'),
(3, 'Ankit Patel', 'Male', '9876543212', 'ankit@email.com', '2009-03-10', 'Kendriya Vidyalaya', '9th', 'Mathematics, Social Studies, English', 'Mr. Vikas Patel', '9876543212', 'Active'),
(4, 'Shreya Sharma', 'Female', '9876543213', 'shreya@email.com', '2006-12-08', 'Modern School', '12th', 'Physics, Chemistry, Mathematics', 'Mr. Arjun Sharma', '9876543213', 'Active');

-- Insert Sample Payment Records
INSERT INTO Payment (AdmissionID, TotalFee, DownPayment, PaidAmount, RemainingAmount, PaymentEndDate, Status)
VALUES 
(1, 50000.00, 10000.00, 10000.00, 40000.00, '2024-12-31', 'Active'),
(2, 60000.00, 15000.00, 15000.00, 45000.00, '2024-12-31', 'Active'),
(3, 45000.00, 10000.00, 10000.00, 35000.00, '2024-12-31', 'Active'),
(4, 55000.00, 12000.00, 12000.00, 43000.00, '2024-12-31', 'Active');

-- Insert Sample Installment Records
-- Payment Plan for Rahul Kumar (AdmissionID 1, PaymentID 1)
INSERT INTO Installments (PaymentID, InstallmentNo, DueDate, Amount, Status, PaidDate)
VALUES 
(1, 1, '2024-01-31', 10000.00, 'Paid', '2024-01-25'),
(1, 2, '2024-02-28', 10000.00, 'Paid', '2024-02-20'),
(1, 3, '2024-03-31', 10000.00, 'Pending', NULL),
(1, 4, '2024-04-30', 10000.00, 'Pending', NULL);

-- Payment Plan for Priya Singh (AdmissionID 2, PaymentID 2)
INSERT INTO Installments (PaymentID, InstallmentNo, DueDate, Amount, Status, PaidDate)
VALUES 
(2, 1, '2024-01-31', 15000.00, 'Paid', '2024-01-20'),
(2, 2, '2024-02-28', 15000.00, 'Pending', NULL),
(2, 3, '2024-03-31', 15000.00, 'Pending', NULL);

-- Payment Plan for Ankit Patel (AdmissionID 3, PaymentID 3)
INSERT INTO Installments (PaymentID, InstallmentNo, DueDate, Amount, Status, PaidDate)
VALUES 
(3, 1, '2024-01-31', 10000.00, 'Paid', '2024-01-22'),
(3, 2, '2024-02-28', 10000.00, 'Paid', '2024-02-25'),
(3, 3, '2024-03-31', 8750.00, 'Pending', NULL),
(3, 4, '2024-04-30', 6250.00, 'Pending', NULL);

-- Payment Plan for Shreya Sharma (AdmissionID 4, PaymentID 4)
INSERT INTO Installments (PaymentID, InstallmentNo, DueDate, Amount, Status, PaidDate)
VALUES 
(4, 1, '2024-01-31', 12000.00, 'Paid', '2024-01-28'),
(4, 2, '2024-02-28', 12000.00, 'Pending', NULL),
(4, 3, '2024-03-31', 10750.00, 'Pending', NULL),
(4, 4, '2024-04-30', 8250.00, 'Pending', NULL);

-- =====================================================================
-- STEP 5: VERIFY DATA INSERTION
-- =====================================================================

-- Verify all tables have data
PRINT 'StudentEnquiry Records:';
SELECT COUNT(*) AS EnquiryCount FROM StudentEnquiry;

PRINT 'Admission Records:';
SELECT COUNT(*) AS AdmissionCount FROM Admission;

PRINT 'Payment Records:';
SELECT COUNT(*) AS PaymentCount FROM Payment;

PRINT 'Installments Records:';
SELECT COUNT(*) AS InstallmentCount FROM Installments;

-- =====================================================================
-- STEP 6: CREATE VIEWS FOR COMMON QUERIES (OPTIONAL)
-- =====================================================================

-- View: Complete Student Dashboard
CREATE VIEW vw_StudentDashboard AS
SELECT 
    A.AdmissionID,
    A.Name AS StudentName,
    A.Gender,
    A.Contact,
    A.Email,
    A.DOB,
    A.School,
    A.Standard,
    A.Subjects,
    SE.FatherName,
    SE.Occupation,
    SE.GuardianMobile,
    P.TotalFee,
    P.PaidAmount,
    P.RemainingAmount,
    (SELECT TOP 1 DueDate FROM Installments WHERE PaymentID = P.PaymentID AND Status = 'Pending' ORDER BY DueDate) AS NextDueDate,
    A.Status
FROM Admission A
LEFT JOIN StudentEnquiry SE ON A.EnquiryID = SE.EnquiryID
LEFT JOIN Payment P ON A.AdmissionID = P.AdmissionID;

-- View: Payment Summary
CREATE VIEW vw_PaymentSummary AS
SELECT 
    A.AdmissionID,
    A.Name AS StudentName,
    P.PaymentID,
    P.TotalFee,
    P.DownPayment,
    P.PaidAmount,
    P.RemainingAmount,
    COUNT(I.InstallmentID) AS TotalInstallments,
    SUM(CASE WHEN I.Status = 'Paid' THEN 1 ELSE 0 END) AS PaidInstallments,
    SUM(CASE WHEN I.Status = 'Pending' THEN 1 ELSE 0 END) AS PendingInstallments,
    P.Status
FROM Admission A
JOIN Payment P ON A.AdmissionID = P.AdmissionID
LEFT JOIN Installments I ON P.PaymentID = I.PaymentID
GROUP BY A.AdmissionID, A.Name, P.PaymentID, P.TotalFee, P.DownPayment, P.PaidAmount, P.RemainingAmount, P.Status;

-- View: Overdue Installments
CREATE VIEW vw_OverdueInstallments AS
SELECT 
    A.AdmissionID,
    A.Name AS StudentName,
    I.InstallmentID,
    I.InstallmentNo,
    I.DueDate,
    I.Amount,
    I.Status,
    DATEDIFF(DAY, I.DueDate, GETDATE()) AS DaysOverdue
FROM Installments I
JOIN Payment P ON I.PaymentID = P.PaymentID
JOIN Admission A ON P.AdmissionID = A.AdmissionID
WHERE I.Status = 'Pending' AND I.DueDate < CAST(GETDATE() AS DATE);

-- =====================================================================
-- STEP 7: VERIFY SCHEMA
-- =====================================================================

PRINT '=== DATABASE SETUP COMPLETE ===';
PRINT 'Database: EnquiryDB';
PRINT 'Tables Created: 4';
PRINT 'Views Created: 3';
PRINT '';
PRINT 'Tables:';
PRINT '  1. StudentEnquiry';
PRINT '  2. Admission';
PRINT '  3. Payment';
PRINT '  4. Installments';
PRINT '';
PRINT 'Relations:';
PRINT '  - StudentEnquiry (1) --> (Many) Admission';
PRINT '  - Admission (1) --> (Many) Payment';
PRINT '  - Payment (1) --> (Many) Installments';
PRINT '';
PRINT 'Sample Data Inserted:';
PRINT '  - 4 StudentEnquiry records';
PRINT '  - 4 Admission records';
PRINT '  - 4 Payment records';
PRINT '  - 12 Installments records';
PRINT '';
PRINT 'To connect from C# application, use:';
PRINT 'Data Source=YOUR_SERVER_NAME;Initial Catalog=EnquiryDB;User ID=sa;Password=YOUR_PASSWORD;TrustServerCertificate=True;';

-- =====================================================================
-- OPTIONAL: CREATE STORED PROCEDURES
-- =====================================================================

-- Stored Procedure: Get Student with Payment Details
CREATE PROCEDURE sp_GetStudentPaymentDetails
    @AdmissionID INT
AS
BEGIN
    SELECT 
        A.AdmissionID,
        A.Name,
        A.Gender,
        A.Contact,
        A.Email,
        A.DOB,
        A.School,
        A.Standard,
        A.Subjects,
        SE.FatherName,
        SE.Occupation,
        SE.GuardianMobile,
        P.PaymentID,
        P.TotalFee,
        P.PaidAmount,
        P.RemainingAmount
    FROM Admission A
    LEFT JOIN StudentEnquiry SE ON A.EnquiryID = SE.EnquiryID
    LEFT JOIN Payment P ON A.AdmissionID = P.AdmissionID
    WHERE A.AdmissionID = @AdmissionID;
END;

-- Stored Procedure: Get Installments for Payment
CREATE PROCEDURE sp_GetInstallments
    @PaymentID INT
AS
BEGIN
    SELECT 
        InstallmentID,
        InstallmentNo,
        DueDate,
        Amount,
        Status,
        PaidDate
    FROM Installments
    WHERE PaymentID = @PaymentID
    ORDER BY InstallmentNo;
END;

-- Stored Procedure: Update Installment Status
CREATE PROCEDURE sp_UpdateInstallmentPaid
    @InstallmentID INT
AS
BEGIN
    UPDATE Installments
    SET 
        Status = 'Paid',
        PaidDate = GETDATE()
    WHERE InstallmentID = @InstallmentID;
END;

-- =====================================================================
-- END OF SETUP SCRIPT
-- =====================================================================
