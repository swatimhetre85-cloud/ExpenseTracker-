#!/usr/bin/env python3
"""
Test script for Student Expense Tracker
Tests database connection and basic functionality
"""

import mysql.connector
from mysql.connector import Error
import sys
import os

# Add current directory to path for imports
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

# Database configuration
DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': '',
    'database': 'student_expense_tracker'
}

def test_database_connection():
    """Test database connection"""
    print("🔍 Testing database connection...")
    try:
        connection = mysql.connector.connect(**DB_CONFIG)
        if connection.is_connected():
            print("✅ Database connection successful!")
            return connection
        else:
            print("❌ Database connection failed!")
            return None
    except Error as e:
        print(f"❌ Database connection error: {e}")
        return None

def test_tables_exist(connection):
    """Test if all required tables exist"""
    print("\n🔍 Testing database tables...")
    required_tables = ['users', 'profiles', 'wallet', 'expenses', 'budget_alerts', 'user_sessions']

    try:
        cursor = connection.cursor()
        cursor.execute("SHOW TABLES")
        existing_tables = [table[0] for table in cursor.fetchall()]

        missing_tables = []
        for table in required_tables:
            if table not in existing_tables:
                missing_tables.append(table)

        if not missing_tables:
            print("✅ All required tables exist!")
            return True
        else:
            print(f"❌ Missing tables: {', '.join(missing_tables)}")
            return False

    except Error as e:
        print(f"❌ Error checking tables: {e}")
        return False

def test_sample_data(connection):
    """Test if sample data exists"""
    print("\n🔍 Testing sample data...")
    try:
        cursor = connection.cursor(dictionary=True)

        # Check users
        cursor.execute("SELECT COUNT(*) as count FROM users")
        user_count = cursor.fetchone()['count']

        # Check expenses
        cursor.execute("SELECT COUNT(*) as count FROM expenses")
        expense_count = cursor.fetchone()['count']

        # Check wallet
        cursor.execute("SELECT SUM(amount) as total FROM wallet")
        wallet_total = cursor.fetchone()['total'] or 0

        print(f"✅ Found {user_count} users")
        print(f"✅ Found {expense_count} expenses")
        print(f"✅ Wallet total: ₹{wallet_total}")

        return True

    except Error as e:
        print(f"❌ Error checking sample data: {e}")
        return False

def test_flask_imports():
    """Test if Flask app can be imported"""
    print("\n🔍 Testing Flask imports...")
    try:
        from app import app, get_db_connection, hash_password, check_password
        print("✅ Flask app imported successfully!")
        return True
    except ImportError as e:
        print(f"❌ Flask import error: {e}")
        return False
    except Exception as e:
        print(f"❌ Flask app error: {e}")
        return False

def main():
    """Run all tests"""
    print("🚀 Student Expense Tracker - Test Suite")
    print("=" * 50)

    # Test Flask imports
    flask_ok = test_flask_imports()

    # Test database connection
    connection = test_database_connection()
    if not connection:
        print("\n❌ Database connection failed. Please:")
        print("   1. Start XAMPP MySQL server")
        print("   2. Create database 'student_expense_tracker'")
        print("   3. Import database_schema.sql")
        return False

    # Test tables
    tables_ok = test_tables_exist(connection)

    # Test sample data
    data_ok = test_sample_data(connection)

    connection.close()

    print("\n" + "=" * 50)
    if flask_ok and tables_ok and data_ok:
        print("🎉 All tests passed! Your application is ready.")
        print("\n📋 Next steps:")
        print("   1. Run: python app.py")
        print("   2. Open: http://localhost:5000")
        print("   3. Login with: john_doe / password123")
        return True
    else:
        print("⚠️  Some tests failed. Please check the errors above.")
        return False

if __name__ == "__main__":
    success = main()
    sys.exit(0 if success else 1)