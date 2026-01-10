@echo off
echo ========================================
echo  Student Expense Tracker - Setup Guide
echo ========================================
echo.
echo This script will help you set up the project.
echo.
echo STEP 1: Start XAMPP
echo -------------------
echo 1. Open XAMPP Control Panel
echo 2. Start MySQL and Apache modules
echo 3. Wait for them to turn green
echo.
echo STEP 2: Create Database
echo -----------------------
echo 1. Open browser and go to: http://localhost/phpmyadmin
echo 2. Click "New" in the left sidebar
echo 3. Database name: student_expense_tracker
echo 4. Click "Create"
echo.
echo STEP 3: Import Database Schema
echo -------------------------------
echo 1. Select "student_expense_tracker" database
echo 2. Click "Import" tab
echo 3. Click "Choose File" and select: database_schema.sql
echo 4. Click "Go" to import
echo.
echo STEP 4: Run the Application
echo ---------------------------
echo 1. Close this window
echo 2. Run: python app.py
echo 3. Open: http://localhost:5000
echo.
echo Sample Login:
echo Username: john_doe
echo Password: password123
echo.
pause