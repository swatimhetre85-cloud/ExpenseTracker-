# Student Expense Tracker

A comprehensive web application for students to track their expenses, manage budgets, and monitor financial activities. Built with Flask, MySQL, and Bootstrap 5 dark theme.

## Features

### 🎓 Student-Focused Features
- **Living Situation Support**: Optimized for hostel, PG, home, and shared accommodation
- **Real-World Categories**: Food, transport, fees, rent, entertainment, shopping, medical, and others
- **Budget Alerts**: Smart notifications for budget limits and saving milestones
- **Multiple Income Sources**: Parents, scholarship, salary, savings tracking

### 💰 Financial Management
- **Wallet Management**: Track money from different sources
- **Expense Tracking**: Categorize and monitor all expenses
- **Monthly Budget**: Set and track monthly spending limits
- **Real-time Analytics**: Visual charts and financial insights

### 🎨 User Interface
- **Dark Theme**: Modern dark UI with Bootstrap 5
- **Vertical Sidebar**: Clean navigation with 6 main sections
- **Responsive Design**: Works on desktop, tablet, and mobile
- **Animated Charts**: Interactive Chart.js visualizations
- **Smooth Animations**: Count-up animations and transitions

### 🔒 Security Features
- **Secure Authentication**: Password hashing with bcrypt
- **Session Management**: Secure user sessions
- **Cache Control**: Prevents back navigation after logout
- **Input Validation**: Client and server-side validation

## Project Structure

```
New_project/
├── app.py                    # Flask application with routes and database logic
├── database_schema.sql       # MySQL database schema and sample data
├── requirements.txt          # Python dependencies
├── README.md                 # Project documentation
├── templates/
│   ├── index.html           # Landing page with login/signup
│   └── dashboard_new.html   # Main dashboard with vertical sidebar
├── static/
│   ├── css/
│   │   └── dashboard_dark.css  # Dark theme styling
│   ├── js/
│   │   └── dashboard_dark.js   # Dashboard functionality
│   └── images/               # Static images and icons
```

## Setup Instructions

### Prerequisites
- Python 3.8 or higher
- XAMPP (for MySQL database)
- Git (optional, for cloning)

### 1. Install Python Dependencies
```bash
pip install -r requirements.txt
```

### 2. Setup MySQL Database
1. Start XAMPP and ensure MySQL is running
2. Open phpMyAdmin (http://localhost/phpmyadmin)
3. Create a new database named `student_expense_tracker`
4. Import the `database_schema.sql` file:
   - Go to Import tab
   - Select the `database_schema.sql` file
   - Click Go

### 3. Configure Database Connection
Update the database configuration in `app.py` if needed:
```python
DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',      # Your MySQL username
    'password': '',      # Your MySQL password
    'database': 'student_expense_tracker'
}
```

### 4. Run the Application
```bash
python app.py
```

### 5. Access the Application
- Open your browser and go to: http://localhost:5000
- Create a new account or use the sample account:
  - Username: `john_doe`
  - Password: `password123`

## Database Schema

### Tables Overview
- **users**: User authentication and basic info
- **profiles**: Extended user profile information
- **wallet**: Money sources and amounts
- **expenses**: Expense tracking with categories
- **budget_alerts**: Notification system
- **user_sessions**: Session management (optional)

### Sample Data
The database includes sample data for testing:
- 1 sample user (john_doe)
- Profile information
- Wallet entries (₹10,000 total)
- Sample expenses across different categories
- Budget alerts

## API Endpoints

### Authentication
- `POST /login` - User login
- `POST /signup` - User registration
- `GET /logout` - User logout

### Dashboard Data
- `GET /api/dashboard-data` - Get all dashboard data
- `POST /api/add-expense` - Add new expense
- `POST /api/add-wallet` - Add money to wallet
- `POST /api/update-profile` - Update user profile
- `POST /api/mark-alert-read/<alert_id>` - Mark alert as read

## Dashboard Sections

### 1. Dashboard Overview
- Financial summary cards
- Monthly spending vs budget
- Recent transactions
- Quick expense entry

### 2. Wallet
- Add money from different sources
- View wallet balance
- Transaction history
- Money source breakdown

### 3. Expenses
- Add new expenses
- View expense history
- Filter by category and date
- Expense analytics

### 4. Analytics
- Interactive pie charts
- Category-wise spending
- Monthly trends
- Budget utilization

### 5. Alerts
- Budget notifications
- Saving milestones
- Expense limit warnings
- Custom alerts

### 6. Profile
- Personal information
- Living situation settings
- Monthly budget configuration
- Emergency contacts

## Technologies Used

### Backend
- **Flask**: Python web framework
- **MySQL**: Database management
- **bcrypt**: Password hashing
- **mysql-connector-python**: MySQL database connector

### Frontend
- **HTML5**: Semantic markup
- **CSS3**: Custom styling with dark theme
- **Bootstrap 5**: Responsive framework
- **JavaScript**: Interactive functionality
- **Chart.js**: Data visualization

### Development Tools
- **XAMPP**: Local development server
- **phpMyAdmin**: Database management
- **Git**: Version control

## Security Features

1. **Password Security**: bcrypt hashing for secure password storage
2. **Session Management**: Secure Flask sessions with expiration
3. **Cache Control**: Prevents browser back navigation after logout
4. **Input Validation**: Both client-side and server-side validation
5. **SQL Injection Prevention**: Parameterized queries
6. **XSS Protection**: Flask's built-in XSS protection

## Customization

### Theme Customization
- Colors can be modified in `static/css/dashboard_dark.css`
- Main colors: `#121212` (background), `#1e1e1e` (cards), `#6200ea` (primary)

### Adding New Categories
1. Update the database schema in `database_schema.sql`
2. Modify the ENUM values in expenses table
3. Update the frontend forms in `dashboard_new.html`

### Database Configuration
- Change database credentials in `app.py`
- Modify table structures in `database_schema.sql`
- Add new tables as needed

## Troubleshooting

### Common Issues

1. **Database Connection Error**
   - Ensure XAMPP MySQL is running
   - Check database credentials in `app.py`
   - Verify database name exists

2. **Import Errors**
   - Install all dependencies: `pip install -r requirements.txt`
   - Check Python version compatibility

3. **Port Already in Use**
   - Change the port in `app.run(debug=True, port=5001)`

4. **Static Files Not Loading**
   - Ensure Flask can find static files
   - Check file paths in templates

### Debug Mode
Run with debug mode for detailed error messages:
```bash
python app.py
```

## Future Enhancements

- [ ] Export financial reports (PDF/Excel)
- [ ] Email notifications for budget alerts
- [ ] Mobile app version
- [ ] Multi-currency support
- [ ] Advanced analytics with machine learning
- [ ] Social features (expense sharing)
- [ ] Integration with banking APIs

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is created for educational purposes as part of a diploma final year project.

## Support

For questions or issues:
1. Check the troubleshooting section
2. Review the code comments
3. Test with sample data
4. Check Flask and MySQL documentation

---

**Note**: This is a student project designed for learning purposes. For production use, additional security measures and testing would be required.