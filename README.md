# Student Management System

A comprehensive ASP.NET WebForms application for managing student admissions, enquiries, payments, and installment schedules.

## ?? Project Features

- **Student Admission Management**: Create and manage student admission records
- **Enquiry Tracking**: Track student enquiries with guardian information
- **Payment Management**: Monitor total fees, paid amounts, and remaining balance
- **Installment Scheduling**: Create and manage payment installments with due dates
- **Student Dashboard**: View student details, guardian information, and payment status
- **Payment Processing**: Mark installments as paid with automatic amount recalculation
- **Follow-up Management**: Track and manage follow-up calls/communications
- **User Authentication**: Secure login system for authorized access

## ??? Technologies Used

- **Frontend**: ASP.NET WebForms, HTML5, CSS3, JavaScript
- **Backend**: C# (.NET Framework 4.7.2)
- **Database**: SQL Server
- **UI Framework**: Font Awesome 6.0.0 (for icons)
- **Architecture**: Three-tier architecture (Presentation, Business Logic, Data Access)

## ?? Project Structure

```
WebApplication2/
??? Admission.aspx              # Student admission form
??? Admission.aspx.cs           # Admission logic
??? StudentDashboard.aspx       # Main student dashboard
??? StudentDashboard.aspx.cs    # Dashboard logic
??? Payment.aspx                # Payment management page
??? Payment.aspx.cs             # Payment logic
??? FollowUp.aspx               # Follow-up management
??? FollowUp.aspx.cs            # Follow-up logic
??? Home.aspx                   # Home page
??? Home.aspx.cs                # Home logic
??? login.aspx                  # Login page
??? login.aspx.cs               # Login logic
??? login.aspx.designer.cs      # Login designer
??? Web.config                  # Application configuration
??? .gitignore                  # Git ignore rules
??? README.md                   # Project documentation
??? SQL_SETUP_GUIDE.sql         # Database setup script
```

## ?? How to Run Project Locally

### Prerequisites

- Visual Studio 2017 or higher
- SQL Server 2016 or higher (Express Edition is fine)
- .NET Framework 4.7.2
- IIS (Internet Information Services)

### Step 1: Clone the Repository

```bash
git clone https://github.com/yourusername/Student-Management-System.git
cd Student-Management-System
```

### Step 2: Setup Database

1. Open SQL Server Management Studio
2. Run the `SQL_SETUP_GUIDE.sql` script to create database and tables
3. Verify all tables are created: `Admission`, `StudentEnquiry`, `Payment`, `Installments`

### Step 3: Update Connection String

1. Open `Web.config` in the project root
2. Locate the connection string section
3. Update with your SQL Server details:

```xml
<connectionStrings>
    <add name="DefaultConnection" 
         connectionString="Data Source=YOUR_SERVER_NAME;Initial Catalog=EnquiryDB;User ID=sa;Password=YOUR_PASSWORD;TrustServerCertificate=True;" 
         providerName="System.Data.SqlClient" />
</connectionStrings>
```

**Or** update the connection string in code-behind files:
- `Home.aspx.cs`
- `StudentDashboard.aspx.cs`
- `Admission.aspx.cs`
- `Payment.aspx.cs`
- `FollowUp.aspx.cs`
- `login.aspx.cs`

Look for the line: `string conStr = @"Data Source=..."`

### Step 4: Open in Visual Studio

1. Open `WebApplication2.sln` in Visual Studio
2. Restore NuGet packages (if any)
3. Build the solution (Ctrl+Shift+B)

### Step 5: Run the Application

1. Set `login.aspx` as startup page (Right-click ? Set as Start Page)
2. Press F5 or Click "Start" button
3. Application will open in default browser at `http://localhost:PORT_NUMBER/`

### Step 6: Login

Use credentials set during database initialization or create new user in the `Users` table.

## ??? Database Setup

### Quick Setup

1. **Option A**: Run SQL script automatically
   - Open SQL Server Management Studio
   - File ? Open ? Select `SQL_SETUP_GUIDE.sql`
   - Execute (F5)

2. **Option B**: Manual setup
   - Follow steps in `SQL_SETUP_GUIDE.sql`
   - Execute each section separately
   - Verify table creation

### Database Schema

**Tables created:**
- `Admission` - Student admission records (Primary)
- `StudentEnquiry` - Student inquiry details (Linked to Admission)
- `Payment` - Payment records (Linked to Admission)
- `Installments` - Payment installments (Linked to Payment)

### Sample Data

The `SQL_SETUP_GUIDE.sql` includes sample data for testing:
- 3 sample students
- 3 sample enquiries
- Payment records with different statuses
- Installment schedules with various payment statuses

## ?? Connection String Configuration

### Location of Connection Strings

**In Code Files:**
```csharp
string conStr = @"Data Source=DESKTOP-EQ443B1;Initial Catalog=EnquiryDB;User ID=sa;Password=admin123;TrustServerCertificate=True";
```

**Search these files to update:**
- `StudentDashboard.aspx.cs` (Line 12)
- `Admission.aspx.cs`
- `Payment.aspx.cs`
- `FollowUp.aspx.cs`
- `Home.aspx.cs`
- `login.aspx.cs`

### Connection String Format

```
Data Source=SERVER_NAME;Initial Catalog=DATABASE_NAME;User ID=USERNAME;Password=PASSWORD;TrustServerCertificate=True;
```

**Parameters:**
- `SERVER_NAME`: Your SQL Server instance (e.g., `DESKTOP-ABC123`, `LAPTOP-XYZ`, or `localhost`)
- `DATABASE_NAME`: Should be `EnquiryDB`
- `USERNAME`: SQL Server login (typically `sa` for local)
- `PASSWORD`: Your SQL Server password
- `TrustServerCertificate=True`: For development/self-signed certificates

### How to Find Your Server Name

**Windows Command Prompt:**
```cmd
sqlcmd -L
```

**Or in SQL Server Management Studio:**
- Open SSMS
- Server name displays at the top of Object Explorer

## ?? Screenshots

*Add screenshots here after cloning:*
- Login Page
- Home Dashboard
- Student Admission Form
- Student Dashboard (with payment details)
- Payment Management
- Installment Schedule

## ?? Key Features Explained

### 1. Student Dashboard
- Displays student details (Name, Gender, Contact, Email, DOB, School, Standard, Subjects)
- Shows guardian information
- Displays payment summary (Total Fee, Paid Amount, Remaining Balance, Next Due Date)
- Lists installment schedule with payment status
- "Pay Now" button to mark installments as paid

### 2. Payment Processing
- Auto-calculates paid amount based on installments with "Paid" status
- Auto-calculates remaining balance (Total Fee - Paid Amount)
- Updates payment table automatically when installment is paid
- Shows overdue warnings for missed payments

### 3. Installment Management
- Color-coded status (Green for Paid, Red for Pending)
- Due date tracking with overdue indicator
- Bulk payment processing

## ?? Security Notes

**?? IMPORTANT for Production:**
- Remove hardcoded connection strings
- Use Azure Key Vault or SecureString for credentials
- Implement password hashing and salting
- Enable HTTPS
- Validate all user inputs
- Implement role-based access control (RBAC)
- Use parameterized queries (already implemented)

**Development Only:**
- Current hardcoded credentials are for local development
- Never commit sensitive credentials to GitHub
- Use environment variables or configuration files

## ?? Troubleshooting

**Connection Error: "Cannot connect to database"**
- Verify SQL Server is running
- Check connection string server name
- Verify database exists
- Check SQL Server authentication enabled

**Page Error: "Object reference not set to an instance"**
- Ensure database tables exist
- Check connection string in code
- Verify SQL queries match table schema

**Button Not Working:**
- Check event handler names in `.aspx` file
- Verify code-behind event methods are public
- Check GridView control ID matches code-behind

## ?? Support

For issues or questions:
1. Check this README
2. Review `SQL_SETUP_GUIDE.sql` for schema details
3. Check debug console for error messages
4. Review SQL Server logs

## ?? License

[Add your license type here - MIT, Apache, etc.]

## ????? Author

[Your Name/Organization]

## ?? Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

---

**Last Updated**: [Current Date]

**Version**: 1.0.0
