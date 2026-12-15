from flask import Flask, render_template, request, redirect, url_for, flash
import sqlite3

app = Flask(__name__)
app.secret_key = "sms_secret_key"


def get_db():
    conn = sqlite3.connect("students.db")
    conn.row_factory = sqlite3.Row
    return conn


def init_db():
    conn = get_db()
    conn.execute("""
        CREATE TABLE IF NOT EXISTS students (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            course TEXT NOT NULL,
            status TEXT DEFAULT 'Active'
        )
    """)
    count = conn.execute("SELECT COUNT(*) FROM students").fetchone()[0]
    if count == 0:
        conn.execute(
            "INSERT INTO students (name, email, course) VALUES (?, ?, ?)",
            ("Simone Khadka", "simone@example.com", "BIT"),
        )
        conn.execute(
            "INSERT INTO students (name, email, course) VALUES (?, ?, ?)",
            ("Kritika Acharya", "kritika@example.com", "BIT"),
        )
    conn.commit()
    conn.close()


@app.route("/")
def index():
    conn = get_db()
    students = conn.execute(
        "SELECT * FROM students WHERE status = 'Active'"
    ).fetchall()
    conn.close()
    return render_template("students.html", students=students)


@app.route("/update/<int:id>", methods=["POST"])
def update_student(id):
    name = request.form.get("name", "").strip()
    email = request.form.get("email", "").strip()
    course = request.form.get("course", "").strip()

    if not name or not email or "@" not in email or not course:
        flash("Error: Please enter valid Name, Email, and Course!", "error")
        return redirect(url_for("index"))

    conn = get_db()
    conn.execute(
        "UPDATE students SET name = ?, email = ?, course = ? WHERE id = ?",
        (name, email, course, id),
    )
    conn.commit()
    conn.close()
    flash("Student details updated successfully!", "success")
    return redirect(url_for("index"))


@app.route("/delete/<int:id>", methods=["POST"])
def delete_student(id):
    conn = get_db()
    conn.execute(
        "UPDATE students SET status = 'Inactive' WHERE id = ?",
        (id,),
    )
    conn.commit()
    conn.close()
    flash("Student record removed successfully!", "success")
    return redirect(url_for("index"))


if __name__ == "__main__":
    init_db()
    app.run(debug=True, port=5001)