import sqlite3
from flask import Flask, render_template, request, redirect, url_for, flash

app = Flask(__name__)
app.secret_key = "logiclabs_sms_secret_key"
DB_NAME = "students.db"


def get_db_connection():
    conn = sqlite3.connect(DB_NAME)
    conn.row_factory = sqlite3.Row
    return conn


def init_db():
    conn = get_db_connection()
    # US-02: Students table
    conn.execute(
        """
        CREATE TABLE IF NOT EXISTS students (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            full_name TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            course TEXT NOT NULL,
            status TEXT NOT NULL DEFAULT 'Active'
        )
        """
    )

    # US-04: Courses & Classes table
    conn.execute(
        """
        CREATE TABLE IF NOT EXISTS courses (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            course_code TEXT NOT NULL UNIQUE,
            course_name TEXT NOT NULL,
            instructor TEXT NOT NULL,
            schedule TEXT NOT NULL,
            status TEXT NOT NULL DEFAULT 'Active'
        )
        """
    )

    # Seed sample students if empty
    student_count = conn.execute("SELECT COUNT(*) FROM students").fetchone()[0]
    if student_count == 0:
        conn.executemany(
            "INSERT INTO students (full_name, email, course, status) VALUES (?, ?, ?, ?)",
            [
                ("Simone Khadka", "simone@example.com", "BIT", "Active"),
                ("Kritika Acharya", "kritika@example.com", "BIT", "Active"),
            ],
        )

    # Seed sample courses if empty
    course_count = conn.execute("SELECT COUNT(*) FROM courses").fetchone()[0]
    if course_count == 0:
        conn.executemany(
            "INSERT INTO courses (course_code, course_name, instructor, schedule, status) VALUES (?, ?, ?, ?, ?)",
            [
                ("CSE220", "Software Engineering", "Prof. Sharma", "Sun/Tue 10:00 AM", "Active"),
                ("BIT204", "Database Management Systems", "Prof. Adhikari", "Mon/Wed 12:00 PM", "Active"),
            ],
        )

    conn.commit()
    conn.close()


# ---------------- US-02: STUDENTS ----------------
@app.route("/")
def index():
    conn = get_db_connection()
    students = conn.execute(
        "SELECT * FROM students WHERE status = 'Active' ORDER BY id ASC"
    ).fetchall()
    conn.close()
    return render_template("students.html", students=students)


@app.route("/students/update/<int:student_id>", methods=["POST"])
def update_student(student_id):
    full_name = request.form.get("full_name", "").strip()
    email = request.form.get("email", "").strip()
    course = request.form.get("course", "").strip()

    if not full_name or not email or "@" not in email or not course:
        flash("Please enter a valid full name, email address, and course.", "error")
        return redirect(url_for("index"))

    conn = get_db_connection()
    try:
        conn.execute(
            "UPDATE students SET full_name = ?, email = ?, course = ? WHERE id = ?",
            (full_name, email, course, student_id),
        )
        conn.commit()
        flash(f"Student '{full_name}' updated successfully.", "success")
    except sqlite3.IntegrityError:
        flash("That email address is already assigned to another student.", "error")
    finally:
        conn.close()

    return redirect(url_for("index"))


@app.route("/students/remove/<int:student_id>", methods=["POST"])
def remove_student(student_id):
    conn = get_db_connection()
    student = conn.execute(
        "SELECT full_name FROM students WHERE id = ?", (student_id,)
    ).fetchone()
    if student:
        conn.execute("DELETE FROM students WHERE id = ?", (student_id,))
        conn.commit()
        flash(f"Student '{student['full_name']}' removed.", "success")
    else:
        flash("Student record not found.", "error")
    conn.close()
    return redirect(url_for("index"))


# ---------------- US-04: COURSES & CLASSES ----------------
@app.route("/courses")
def list_courses():
    conn = get_db_connection()
    courses = conn.execute(
        "SELECT * FROM courses WHERE status = 'Active' ORDER BY id ASC"
    ).fetchall()
    conn.close()
    return render_template("courses.html", courses=courses)


@app.route("/courses/create", methods=["POST"])
def create_course():
    course_code = request.form.get("course_code", "").strip().upper()
    course_name = request.form.get("course_name", "").strip()
    instructor = request.form.get("instructor", "").strip()
    schedule = request.form.get("schedule", "").strip()

    if not course_code or not course_name or not instructor or not schedule:
        flash("All course fields (Code, Name, Instructor, Schedule) are required.", "error")
        return redirect(url_for("list_courses"))

    conn = get_db_connection()
    try:
        conn.execute(
            "INSERT INTO courses (course_code, course_name, instructor, schedule, status) VALUES (?, ?, ?, ?, 'Active')",
            (course_code, course_name, instructor, schedule),
        )
        conn.commit()
        flash(f"Course '{course_code} - {course_name}' created successfully.", "success")
    except sqlite3.IntegrityError:
        flash(f"Course code '{course_code}' already exists.", "error")
    finally:
        conn.close()

    return redirect(url_for("list_courses"))


@app.route("/courses/update/<int:course_id>", methods=["POST"])
def update_course(course_id):
    course_code = request.form.get("course_code", "").strip().upper()
    course_name = request.form.get("course_name", "").strip()
    instructor = request.form.get("instructor", "").strip()
    schedule = request.form.get("schedule", "").strip()

    if not course_code or not course_name or not instructor or not schedule:
        flash("Please fill in all fields before updating a course.", "error")
        return redirect(url_for("list_courses"))

    conn = get_db_connection()
    try:
        conn.execute(
            """
            UPDATE courses
            SET course_code = ?, course_name = ?, instructor = ?, schedule = ?
            WHERE id = ?
            """,
            (course_code, course_name, instructor, schedule, course_id),
        )
        conn.commit()
        flash(f"Course '{course_code}' updated successfully.", "success")
    except sqlite3.IntegrityError:
        flash(f"Course code '{course_code}' is already in use.", "error")
    finally:
        conn.close()

    return redirect(url_for("list_courses"))


@app.route("/courses/remove/<int:course_id>", methods=["POST"])
def remove_course(course_id):
    conn = get_db_connection()
    course = conn.execute(
        "SELECT course_code, course_name FROM courses WHERE id = ?", (course_id,)
    ).fetchone()
    if course:
        conn.execute("DELETE FROM courses WHERE id = ?", (course_id,))
        conn.commit()
        flash(f"Course '{course['course_code']} - {course['course_name']}' removed.", "success")
    else:
        flash("Course not found.", "error")
    conn.close()
    return redirect(url_for("list_courses"))


if __name__ == "__main__":
    init_db()
    app.run(debug=True, port=5001)