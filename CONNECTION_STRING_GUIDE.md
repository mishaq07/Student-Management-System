# GitHub Preparation Guide - Student Management System

## ?? Pre-GitHub Checklist

### 1. Clean Up Project

Before pushing to GitHub, clean up these directories and files:

**DELETE THESE FOLDERS:**
```
WebApplication2/bin/              (Build output)
WebApplication2/obj/              (Intermediate files)
.vs/                              (Visual Studio cache)
.vscode/                          (VS Code settings)
packages/                         (NuGet cache)
PublishProfiles/                  (Publish profiles)
Properties/PublishProfiles/       (Deployment settings)
```

**HOW TO DELETE (Command Prompt/PowerShell):**
```cmd
cd WebApplication2
rmdir bin /s /q
rmdir obj /s /q
rmdir .vs /s /q
rmdir packages /s /q
```

**Or use Visual Studio:**
1. Open Visual Studio
2. Build ? Clean Solution
3. Delete `/bin` and `/obj` folders manually

### 2. Remove Sensitive Information

**UPDATE Connection Strings:**

**BEFORE (? Never commit these):**
```csharp
string conStr = @"Data Source=DESKTOP-EQ443B1;Initial Catalog=EnquiryDB;User ID=sa;Password=admin123;TrustServerCertificate=True";
```

**AFTER (? Safe to commit):**
```csharp
string conStr = @"Data Source=YOUR_SERVER_NAME;Initial Catalog=EnquiryDB;User ID=sa;Password=YOUR_PASSWORD;TrustServerCertificate=True";
```

**Files to Update:**
- `StudentDashboard.aspx.cs` (Line 12)
- `Admission.aspx.cs`
- `Payment.aspx.cs`
- `FollowUp.aspx.cs`
- `Home.aspx.cs`
- `login.aspx.cs`

**Or use Web.config:**
```xml
<configuration>
  <connectionStrings>
    <add name="DefaultConnection" 
         connectionString="Data Source=YOUR_SERVER_NAME;Initial Catalog=EnquiryDB;User ID=sa;Password=YOUR_PASSWORD;TrustServerCertificate=True;" 
         providerName="System.Data.SqlClient" />
  </connectionStrings>
</configuration>
```

### 3. Create .gitignore

? Already created in root directory

### 4. Create Documentation Files

? README.md - Already created
? SQL_SETUP_GUIDE.sql - Already created

---

## ?? Connection String Configuration Guide

### Where to Change Connection String

**Option 1: In Code-Behind Files (Current Implementation)**

Replace this line in each `.aspx.cs` file:
```csharp
string conStr = @"Data Source=DESKTOP-EQ443B1;Initial Catalog=EnquiryDB;User ID=sa;Password=admin123;TrustServerCertificate=True";
```

With your server details:
```csharp
string conStr = @"Data Source=YOUR_SERVER_NAME;Initial Catalog=EnquiryDB;User ID=sa;Password=YOUR_PASSWORD;TrustServerCertificate=True";
```

**Files to Update:**
1. `WebApplication2/StudentDashboard.aspx.cs` - Line 12
2. `WebApplication2/Admission.aspx.cs`
3. `WebApplication2/Payment.aspx.cs`
4. `WebApplication2/FollowUp.aspx.cs`
5. `WebApplication2/Home.aspx.cs`
6. `WebApplication2/login.aspx.cs`

**Option 2: Use Web.config (Recommended for Production)**

Edit `Web.config` in project root:
```xml
<?xml version="1.0" encoding="utf-8"?>
<configuration>
  <appSettings>
    <add key="ConnectionString" value="Data Source=YOUR_SERVER_NAME;Initial Catalog=EnquiryDB;User ID=sa;Password=YOUR_PASSWORD;TrustServerCertificate=True;" />
  </appSettings>
</configuration>
```

Then access from code:
```csharp
string conStr = System.Configuration.ConfigurationManager.AppSettings["ConnectionString"];
```

### Connection String Parameters Explained

```
Data Source=SERVER_NAME;
Initial Catalog=DATABASE_NAME;
User ID=USERNAME;
Password=PASSWORD;
TrustServerCertificate=True;
```

| Parameter | Example | Description |
|-----------|---------|-------------|
| Data Source | `DESKTOP-ABC123` | SQL Server instance name |
| Initial Catalog | `EnquiryDB` | Database name (should be EnquiryDB) |
| User ID | `sa` | SQL Server login (sa = System Admin) |
| Password | `YourPassword` | SQL Server password |
| TrustServerCertificate | `True` | Trust self-signed certificates (dev only) |

### Finding Your SQL Server Name

**Method 1: Command Prompt**
```cmd
sqlcmd -L
```

**Method 2: SQL Server Management Studio**
1. Open SSMS
2. Look at top of Object Explorer (Connection dialog)
3. Server name appears there

**Common Examples:**
- `DESKTOP-ABC123` (Local machine)
- `LAPTOP-XYZ789` (Local laptop)
- `localhost` (Local)
- `.\SQLEXPRESS` (SQL Express)
- `server.database.windows.net` (Azure)

---

## ?? Project File Structure for GitHub

```
Student-Management-System/
??? .git/                          # Git repository (created automatically)
??? .gitignore                     # ? Created - Git ignore rules
??? README.md                      # ? Created - Project documentation
??? SQL_SETUP_GUIDE.sql            # ? Created - Database setup
??? CONNECTION_STRING_GUIDE.md     # ? This file
?
??? WebApplication2/
?   ??? Admission.aspx
?   ??? Admission.aspx.cs
?   ??? Home.aspx
?   ??? Home.aspx.cs
?   ??? login.aspx
?   ??? login.aspx.cs
?   ??? login.aspx.designer.cs
?   ??? StudentDashboard.aspx
?   ??? StudentDashboard.aspx.cs   # ? Updated - Fixed connection handling
?   ??? Payment.aspx
?   ??? Payment.aspx.cs
?   ??? FollowUp.aspx
?   ??? FollowUp.aspx.cs
?   ??? Web.config                 # ?? Update connection string
?   ??? packages.config            # (if using NuGet)
?
??? .vs/                           # ? DELETE - VS cache
??? bin/                           # ? DELETE - Build output
??? obj/                           # ? DELETE - Intermediate files
```

---

## ?? GitHub Setup - Step by Step

### STEP 1: Create GitHub Repository

**On GitHub Website:**
1. Go to `github.com`
2. Sign in to your account
3. Click "+" icon (top right) ? "New repository"
4. Fill in:
   - **Repository name**: `Student-Management-System`
   - **Description**: `ASP.NET WebForms Student Management System with Admission, Payment, and Installments`
   - **Visibility**: Choose "Public" or "Private"
   - **Initialize with**: Leave unchecked (you'll push existing code)
5. Click "Create repository"

**COPY THE REPOSITORY URL:**
```
https://github.com/yourusername/Student-Management-System.git
```

---

### STEP 2: Initialize Git Locally

**Command Prompt/PowerShell in Project Root:**

```cmd
# Navigate to project directory
cd C:\path\to\WebApplication2

# Initialize git repository
git init

# Add all files (except those in .gitignore)
git add .

# Create initial commit
git commit -m "Initial commit: Student Management System

- ASP.NET WebForms application
- Modules: Admission, StudentEnquiry, Payment, Installments
- Database: SQL Server (EnquiryDB)
- Features: Student Dashboard, Payment Processing, Installment Tracking"

# Add remote repository
git remote add origin https://github.com/yourusername/Student-Management-System.git

# Rename branch to main (GitHub default)
git branch -M main

# Push to GitHub
git push -u origin main
```

---

### STEP 3: Verify Files in .gitignore

Check that sensitive files are NOT being tracked:

```cmd
# See which files are tracked
git ls-files

# See which files would be ignored
git check-ignore -v <filename>

# Verify .gitignore is working
git status
```

**Expected Result:**
- ? `README.md` tracked
- ? `SQL_SETUP_GUIDE.sql` tracked
- ? `StudentDashboard.aspx.cs` tracked
- ? `/bin` folder NOT tracked
- ? `/obj` folder NOT tracked
- ? `/.vs` folder NOT tracked

---

### STEP 4: Complete Git Commands Reference

**One-Command Setup (if starting fresh):**
```bash
git init && \
git add . && \
git commit -m "Initial commit: Student Management System" && \
git remote add origin https://github.com/yourusername/Student-Management-System.git && \
git branch -M main && \
git push -u origin main
```

**Common Git Commands:**

```bash
# Check status
git status

# See commit history
git log

# Create new branch for features
git checkout -b feature/new-feature-name

# Switch branch
git checkout main

# Make changes and commit
git add .
git commit -m "Description of changes"

# Push changes
git push origin main

# Pull latest changes
git pull origin main

# Create a tag for release
git tag -a v1.0.0 -m "Version 1.0.0 Release"
git push origin v1.0.0

# View remote URL
git remote -v
```

---

### STEP 5: Update Connection Strings (BEFORE pushing)

**Critical - Do this before any commits:**

1. Open each `.aspx.cs` file
2. Find the connection string line
3. Replace hardcoded credentials with placeholder:

**Example:**
```csharp
// BEFORE pushing to GitHub
string conStr = @"Data Source=DESKTOP-EQ443B1;Initial Catalog=EnquiryDB;User ID=sa;Password=admin123;TrustServerCertificate=True";

// AFTER - Safe to commit
string conStr = @"Data Source=YOUR_SERVER_NAME;Initial Catalog=EnquiryDB;User ID=sa;Password=YOUR_PASSWORD;TrustServerCertificate=True";
```

**Then commit:**
```bash
git add .
git commit -m "Update connection strings for deployment"
git push origin main
```

---

## ?? If You Already Pushed Credentials

**EMERGENCY: Remove from Git History**

```bash
# Remove sensitive file from all commits
git filter-branch --tree-filter 'rm -f path/to/sensitive/file' HEAD

# Force push (CAREFUL - only if repository is new)
git push origin --force-all

# Regenerate any exposed credentials
# (e.g., change SQL Server password immediately)
```

---

## ?? First-Time Cloner Instructions (for others)

**After someone clones the repository:**

```bash
# Clone repository
git clone https://github.com/yourusername/Student-Management-System.git
cd Student-Management-System

# Update connection strings in code files
# Edit: StudentDashboard.aspx.cs, Admission.aspx.cs, etc.

# Run SQL_SETUP_GUIDE.sql in SQL Server to create database

# Open WebApplication2.sln in Visual Studio

# Build solution
# Start debugging (F5)
```

---

## ?? Security Best Practices

### ? DO:
- Use `.gitignore` to exclude sensitive files
- Replace hardcoded credentials with placeholders
- Use environment variables for production
- Enable HTTPS for production
- Use connection strings from Azure Key Vault for production
- Rotate passwords regularly
- Use parameterized SQL queries (already implemented ?)

### ? DON'T:
- Commit connection strings with real passwords
- Commit private API keys
- Commit authentication tokens
- Commit database backups
- Commit compiled DLLs (in /bin, /obj)
- Make repository public if containing credentials

---

## ?? GitHub Setup Troubleshooting

### Error: "fatal: remote origin already exists"
```bash
# Remove existing remote
git remote remove origin

# Add correct remote
git remote add origin https://github.com/yourusername/Student-Management-System.git
```

### Error: "Authentication failed"
```bash
# If using HTTPS, use Personal Access Token (GitHub)
# 1. Settings ? Developer settings ? Personal access tokens
# 2. Generate new token with 'repo' scope
# 3. Use token as password when prompted

# Or use SSH key (recommended)
ssh-keygen -t ed25519 -C "your@email.com"
# Add public key to GitHub SSH settings
```

### Error: "Permission denied (publickey)"
```bash
# Add SSH key to ssh-agent
eval $(ssh-agent -s)
ssh-add ~/.ssh/id_ed25519

# Test connection
ssh -T git@github.com
```

### Error: ".gitignore not working"
```bash
# Remove cached files and re-add
git rm -r --cached .
git add .
git commit -m "Update gitignore"
git push origin main
```

---

## ?? Recommended GitHub Settings

After creating repository:

1. **Settings ? General**
   - ? Enable "Automatically delete head branches"
   - ? Require status checks before merging

2. **Settings ? Branches**
   - Add branch protection rule for `main`
   - Require pull request reviews

3. **Settings ? Secrets**
   - Add deployment secrets if using GitHub Actions
   - Never store in code

4. **Settings ? Deploy Keys**
   - Add for automated deployments

---

## ?? GitHub README Features to Add

After setup, enhance README with:

1. **Add badges:**
   ```markdown
   ![Language](https://img.shields.io/badge/Language-C%23-brightgreen)
   ![Framework](https://img.shields.io/badge/Framework-ASP.NET%20WebForms-blue)
   ![Database](https://img.shields.io/badge/Database-SQL%20Server-yellow)
   ![License](https://img.shields.io/badge/License-MIT-green)
   ```

2. **Add screenshots:**
   - Create `/screenshots` folder
   - Add `.png` images
   - Reference in README

3. **Add issues template:** `.github/ISSUE_TEMPLATE/bug_report.md`

4. **Add pull request template:** `.github/pull_request_template.md`

---

## ?? Final Checklist Before Push

- [ ] Delete `/bin`, `/obj`, `/.vs` folders
- [ ] Update connection strings (replace credentials with placeholders)
- [ ] Verify `.gitignore` is in root directory
- [ ] Verify `README.md` is in root directory
- [ ] Verify `SQL_SETUP_GUIDE.sql` is in root directory
- [ ] Create GitHub repository
- [ ] Initialize git: `git init`
- [ ] Add files: `git add .`
- [ ] Commit: `git commit -m "Initial commit"`
- [ ] Add remote: `git remote add origin <URL>`
- [ ] Push: `git push -u origin main`
- [ ] Verify on GitHub.com that files appear correctly
- [ ] Update connection strings in code for local development
- [ ] Test application locally

---

**Last Updated**: 2024
**Version**: 1.0.0
