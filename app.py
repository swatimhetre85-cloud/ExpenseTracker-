from flask import Flask, render_template, request, redirect, session, url_for, jsonify
import mysql.connector
from werkzeug.security import generate_password_hash, check_password_hash

app = Flask(__name__)
app.secret_key = "expense_tracker_secret"

def login_required():
    """Return True if user is logged in, False if not."""
    return 'user_id' in session

def get_avatar_color(letter):
    colors = ['#8B5CF6', '#EC4899', '#F59E0B', '#10B981', '#3B82F6', '#EF4444']
    return colors[ord(letter.upper()) % len(colors)]

def is_logged_in():
    return 'user_id' in session



# ---------- DATABASE ----------
db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="expense_tracker"
)
cursor = db.cursor(dictionary=True)

# ---------- HELPERS ----------
def get_avatar_color(letter):
    colors = [
        '#8B5CF6', '#EC4899', '#F59E0B',
        '#10B981', '#3B82F6', '#EF4444',
        '#14B8A6'
    ]
    return colors[ord(letter.upper()) % len(colors)]


# ---------- HOME / LOGIN ----------
@app.route('/', methods=['GET', 'POST'])
def index():

    # ---------- LOGIN (POST) ----------
    if request.method == 'POST':
        email = request.form.get('email')
        password = request.form.get('password')

        cursor.execute("SELECT * FROM users WHERE email=%s", (email,))
        user = cursor.fetchone()

        if user and check_password_hash(user['password'], password):
            session['user_id'] = user['id']
            session['user_name'] = user['name']
            return redirect(url_for('dashboard'))

        return render_template(
            'index.html',
            logged_in=False,
            login_error="Invalid email or password"
        )

    # ---------- GET ----------
    if 'user_id' in session:
        name = session.get('user_name', 'User')   # ✅ FIXED
        avatar_letter = name[0].upper()

        return render_template(
            'index.html',
            logged_in=True,
            avatar_letter=avatar_letter,
            avatar_color=get_avatar_color(avatar_letter)
        )

    return render_template('index.html', logged_in=False)


# ---------- SIGNUP ----------
@app.route('/signup', methods=['POST'])
def signup():
    name = request.form.get('name')
    email = request.form.get('email')
    password = request.form.get('password')

    if not name or not email or not password:
        return redirect(url_for('index'))

    hashed_password = generate_password_hash(password)

    cursor.execute(
        "INSERT INTO users (name, email, password) VALUES (%s, %s, %s)",
        (name, email, hashed_password)
    )
    db.commit()

    session['user_id'] = cursor.lastrowid
    session['user_name'] = name

    return redirect(url_for('dashboard'))


# ---------- LOGOUT ----------
@app.route('/logout')
def logout():
    session.clear()  # Clear all session data
    return redirect(url_for('index'))  # Redirect to index/login page


# ---------- DASHBOARD ----------
@app.route('/dashboard')
def dashboard():
    if not is_logged_in():
        return redirect(url_for('index'))

    return render_template(
        'dashboard.html',
        user_name=session.get('user_name', 'User'),
        active_page='dashboard'
    )


# # ---------- OTHER PAGES ----------

# ---------- BUDGET ----------
@app.route('/budget')
def budget():
    if not is_logged_in():
        return redirect(url_for('index'))

    return render_template(
        'budget.html',
        user_name=session.get('user_name', 'User'),
        active_page='budget'
    )

# ---------- EXPENSES ----------
@app.route('/expenses')
def expenses():
    if not is_logged_in():
        return redirect(url_for('index'))

    return render_template(
        'expenses.html',
        user_name=session.get('user_name', 'User'),
        active_page='expenses'
    )


# ---------- SAVINGS ----------
@app.route('/savings')
def savings():
    if not is_logged_in():
        return redirect(url_for('index'))

    return render_template(
        'savings.html',
        user_name=session.get('user_name', 'User'),
        active_page='savings'
    )


# ---------- REPORTS ----------
@app.route('/reports')
def reports():
    if not is_logged_in():
        return redirect(url_for('index'))

    return render_template(
        'reports.html',
        user_name=session.get('user_name', 'User'),
        active_page='reports'
    )


# ---------- SETTINGS ----------
@app.route('/settings')
def settings():
    if not is_logged_in():
        return redirect(url_for('index'))

    return render_template(
        'settings.html',
        user_name=session.get('user_name', 'User'),
        active_page='settings'
    )


# ---------- THEME TOGGLE ----------
@app.route('/toggle-theme')
def toggle_theme():
    uid = session['user_id']
    cursor.execute("UPDATE profiles SET theme=IF(theme='dark','light','dark') WHERE user_id=%s",(uid,))
    db.commit()
    return jsonify(success=True)

if __name__ == "__main__":
    app.run(debug=True)
