#!/bin/bash
# ============================================================================
# GITHUB SETUP - COPY & PASTE COMMANDS
# ============================================================================
# This file contains exact commands to initialize git and push to GitHub
# Follow the steps below in order
# ============================================================================

# ============================================================================
# STEP 1: CLEAN PROJECT (Optional but Recommended)
# ============================================================================

# Windows Command Prompt (Run in project root):
# -------------------------------------------------
# cd C:\path\to\Student-Management-System
# rmdir bin /s /q
# rmdir obj /s /q
# rmdir .vs /s /q

# Windows PowerShell:
# -------------------------------------------------
# Remove-Item -Path ".\bin" -Recurse -Force
# Remove-Item -Path ".\obj" -Recurse -Force
# Remove-Item -Path ".\.vs" -Recurse -Force

# Linux/Mac Terminal:
# -------------------------------------------------
# rm -rf bin obj .vs .vscode

# ============================================================================
# STEP 2: VERIFY CONNECTION STRINGS UPDATED
# ============================================================================

# ? BEFORE RUNNING GIT COMMANDS, MANUALLY UPDATE:
# 
# Open and edit these files:
# 1. WebApplication2/StudentDashboard.aspx.cs (Line 12)
# 2. WebApplication2/Admission.aspx.cs
# 3. WebApplication2/Payment.aspx.cs
# 4. WebApplication2/FollowUp.aspx.cs
# 5. WebApplication2/Home.aspx.cs
# 6. WebApplication2/login.aspx.cs
#
# CHANGE FROM:
# string conStr = @"Data Source=DESKTOP-EQ443B1;Initial Catalog=EnquiryDB;User ID=sa;Password=admin123;TrustServerCertificate=True";
#
# TO:
# string conStr = @"Data Source=YOUR_SERVER_NAME;Initial Catalog=EnquiryDB;User ID=sa;Password=YOUR_PASSWORD;TrustServerCertificate=True";

# ============================================================================
# STEP 3: INITIALIZE GIT (Copy & Paste All Commands Below)
# ============================================================================

# First, navigate to project root:
cd Student-Management-System

# Initialize git repository
git init

# Configure git (do this once per computer)
git config user.name "Your Name"
git config user.email "your.email@example.com"

# Add all files (except those in .gitignore)
git add .

# Verify files are being tracked
git status

# ============================================================================
# STEP 4: CREATE INITIAL COMMIT
# ============================================================================

# Commit all changes with descriptive message
git commit -m "Initial commit: Student Management System

- ASP.NET WebForms application for student management
- Modules: Admission, Enquiry, Payment, Installments
- Database: SQL Server (EnquiryDB)
- Features:
  * Student admission management
  * Payment tracking and installment scheduling
  * Student dashboard with payment details
  * Follow-up management
- Documentation: README.md, SQL_SETUP_GUIDE.sql
- Ready for production deployment"

# ============================================================================
# STEP 5: ADD GITHUB REMOTE REPOSITORY
# ============================================================================

# IMPORTANT: Replace with YOUR repository URL from GitHub
# Format: https://github.com/YOUR_USERNAME/Student-Management-System.git

git remote add origin https://github.com/YOUR_USERNAME/Student-Management-System.git

# Verify remote was added
git remote -v

# ============================================================================
# STEP 6: RENAME BRANCH TO 'MAIN' (GitHub Default)
# ============================================================================

git branch -M main

# ============================================================================
# STEP 7: PUSH TO GITHUB
# ============================================================================

# Push code to GitHub (first time)
git push -u origin main

# ? DONE! Your project is now on GitHub!

# ============================================================================
# VERIFY ON GITHUB.COM
# ============================================================================

# 1. Go to https://github.com/YOUR_USERNAME/Student-Management-System
# 2. Verify all files are present:
#    - README.md
#    - SQL_SETUP_GUIDE.sql
#    - CONNECTION_STRING_GUIDE.md
#    - GIT_COMMANDS_REFERENCE.md
#    - GITHUB_CHECKLIST.md
#    - .gitignore
#    - WebApplication2/ folder with all .aspx and .cs files
# 3. Verify bin/, obj/, .vs/ folders are NOT present

# ============================================================================
# FUTURE COMMITS (After Initial Push)
# ============================================================================

# When you make changes:

# Check what changed
git status

# Stage changes
git add .

# Commit with message
git commit -m "Description of changes"

# Push to GitHub
git push origin main

# ============================================================================
# ALTERNATIVE: ONE-COMMAND SETUP (If starting fresh)
# ============================================================================

# If you want to do everything in one go, run these commands in sequence:

# git init && \
# git config user.name "Your Name" && \
# git config user.email "your@email.com" && \
# git add . && \
# git commit -m "Initial commit: Student Management System" && \
# git remote add origin https://github.com/YOUR_USERNAME/Student-Management-System.git && \
# git branch -M main && \
# git push -u origin main

# ============================================================================
# TROUBLESHOOTING COMMANDS
# ============================================================================

# If you get error "fatal: remote origin already exists"
# (if you accidentally ran git remote add twice)
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/Student-Management-System.git

# If you need to verify what will be pushed before pushing
git log origin/main..main

# If you want to see all changes that will be committed
git diff --cached

# If you want to undo the last commit (before pushing)
git reset --soft HEAD~1

# If you want to see the git configuration
git config --list

# ============================================================================
# IMPORTANT NOTES
# ============================================================================

# ??  SECURITY:
# - Verify connection strings DO NOT contain real passwords
# - Verify real server names are replaced with placeholders
# - Check that .gitignore is working: git status should NOT show bin/obj
# - Check that .vs folder is NOT in repository

# ?? LOCATION:
# - Run all commands from project root (where README.md is located)
# - This should be: C:\path\to\Student-Management-System

# ?? CREDENTIALS:
# - Replace YOUR_USERNAME with your GitHub username
# - Replace YOUR_PASSWORD in connection strings in code
# - Replace YOUR_SERVER_NAME in connection strings in code

# ?? DOCUMENTATION:
# - README.md: Project overview and setup
# - SQL_SETUP_GUIDE.sql: Database creation
# - CONNECTION_STRING_GUIDE.md: Connection string help
# - GIT_COMMANDS_REFERENCE.md: Git command reference
# - GITHUB_CHECKLIST.md: Complete checklist

# ============================================================================
# NEXT STEPS AFTER GITHUB SETUP
# ============================================================================

# 1. Test that others can clone your repository:
git clone https://github.com/YOUR_USERNAME/Student-Management-System.git

# 2. If you want to contribute from a fork:
# - Fork on GitHub
# - Clone your fork
# - Create feature branch
# - Make changes
# - Push and create pull request

# 3. If you want to add collaborators:
# - Go to repository settings
# - Click "Collaborators and teams"
# - Add team members

# 4. If you want to enable GitHub Pages (for documentation):
# - Go to repository settings
# - Find "Pages" section
# - Select branch to publish

# 5. If you want to add GitHub Actions (CI/CD):
# - Click "Actions" tab
# - Choose workflow template
# - Customize for ASP.NET

# ============================================================================
# END OF SETUP SCRIPT
# ============================================================================
# 
# YOU'RE DONE! Your project is now on GitHub! ??
#
# For help:
# - GitHub Docs: https://docs.github.com
# - Git Docs: https://git-scm.com/doc
# - This project: Check the documentation files created
# ============================================================================
