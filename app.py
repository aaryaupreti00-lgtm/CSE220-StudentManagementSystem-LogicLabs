from flask import Flask, render_template, request, redirect, url_for, flash, session
import sqlite3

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

    # US-07: Attendance table
    conn.execute(
        """
        CREATE TABLE IF NOT EXISTS attendance (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            student_id INTEGER NOT NULL,
            course_code TEXT NOT NULL,
            attended_classes INTEGER NOT NULL,
            total_classes INTEGER NOT NULL,
            FOREIGN KEY (student_id) REFERENCES students (id)
        )
        """
    )

    # US-07: Results table (published = 1 means published)
    conn.execute(
        """
        CREATE TABLE IF NOT EXISTS results (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            student_id INTEGER NOT NULL,
            course_code TEXT NOT NULL,
            assessment TEXT NOT NULL,
            marks_obtained REAL NOT NULL,
            max_marks REAL NOT NULL,
            published INTEGER NOT NULL DEFAULT 1,
            FOREIGN KEY (student_id) REFERENCES students (id)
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

    # Seed sample attendance if empty
    attendance_count = conn.execute("SELECT COUNT(*) FROM attendance").fetchone()[0]
    if attendance_count == 0:
        conn.executemany(
            "INSERT INTO attendance (student_id, course_code, attended_classes, total_classes) VALUES (?, ?, ?, ?)",
            [
                (1, "CSE220", 18, 20),
                (1, "BIT204", 15, 20),
                (2, "CSE220", 19, 20),
                (2, "BIT204", 12, 20),
            ],
        )

    # Seed sample results if empty
    result_count = conn.execute("SELECT COUNT(*) FROM results").fetchone()[0]
    if result_count == 0:
        conn.executemany(
            "INSERT INTO results (student_id, course_code, assessment, marks_obtained, max_marks, published) VALUES (?, ?, ?, ?, ?, ?)",
            [
                (1, "CSE220", "Midterm", 24, 30, 1),
                (1, "BIT204", "Midterm", 26, 30, 1),
                (1, "BIT204", "Final Draft", 40, 50, 0),
                (2, "CSE220", "Midterm", 28, 30, 1),
                (2, "BIT204", "Midterm", 22, 30, 1),
            ],
        )

    conn.commit()
    conn.close()


def get_logged_in_student():
    student_id = session.get("student_id")
    if not student_id:
        return None
    conn = get_db_connection()
    student = conn.execute(
        "SELECT * FROM students WHERE id = ? AND status = 'Active'",
        (student_id,),
    ).fetchone()
    conn.close()
    return student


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


# ---------------- US-07: VIEW RESULTS AND ATTENDANCE ----------------
@app.route("/student/login", methods=["GET", "POST"])
def student_login():
    conn = get_db_connection()
    students = conn.execute(
        "SELECT id, full_name, email, course FROM students WHERE status = 'Active' ORDER BY id ASC"
    ).fetchall()

    if request.method == "POST":
        email = request.form.get("email", "").strip().lower()
        student = conn.execute(
            "SELECT * FROM students WHERE LOWER(email) = ? AND status = 'Active'",
            (email,),
        ).fetchone()
        conn.close()

        if student:
            session["student_id"] = student["id"]
            flash(f"Logged in as {student['full_name']}.", "success")
            return redirect(url_for("my_records"))

        flash("No active student found with that email.", "error")
        return redirect(url_for("student_login"))

    conn.close()
    return render_template("student_login.html", students=students)


@app.route("/student/logout")
def student_logout():
    session.pop("student_id", None)
    flash("Logged out successfully.", "success")
    return redirect(url_for("student_login"))


@app.route("/my-records")
@app.route("/my-records/<int:requested_student_id>")
def my_records(requested_student_id=None):
    student = get_logged_in_student()
    if not student:
        flash("Please log in as a student to view your attendance and results.", "error")
        return redirect(url_for("student_login"))

    # Prevent viewing another student's academic records
    if requested_student_id is not None and requested_student_id != student["id"]:
        flash("Access denied: you can only view your own academic records.", "error")
        return redirect(url_for("my_records"))

    conn = get_db_connection()
    attendance_rows = conn.execute(
        """
        SELECT course_code, attended_classes, total_classes
        FROM attendance
        WHERE student_id = ?
        ORDER BY course_code ASC
        """,
        (student["id"],),
    ).fetchall()

    result_rows = conn.execute(
        """
        SELECT course_code, assessment, marks_obtained, max_marks
        FROM results
        WHERE student_id = ? AND published = 1
        ORDER BY id ASC
        """,
        (student["id"],),
    ).fetchall()
    conn.close()

    attendance_summary = []
    for row in attendance_rows:
        total = row["total_classes"]
        percentage = round((row["attended_classes"] / total) * 100, 1) if total > 0 else 0.0
        attendance_summary.append(
            {
                "course_code": row["course_code"],
                "attended_classes": row["attended_classes"],
                "total_classes": total,
                "percentage": percentage,
            }
        )

    return render_template(
        "my_records.html",
        student=student,
        attendance_summary=attendance_summary,
        results=result_rows,
    )


if __name__ == "__main__":
    init_db()
    app.run(debug=True, port=5001)
