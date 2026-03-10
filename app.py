from flask import Flask, render_template, request
import mysql.connector
from datetime import datetime
from waitress import serve

app = Flask(__name__)

# ==========================
# DATABASE CONNECTION (SAFE)
# ==========================
def get_db():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="",
        database="attendance_system",
        auth_plugin="mysql_native_password"
    )


# ==========================
# HOME – LIVE ATTENDANCE LOG
# ==========================
@app.route("/")
def index():
    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("""
        SELECT a.sid, s.name, a.ts, a.score, a.region, a.method
        FROM attendance a
        LEFT JOIN students s ON a.sid = s.sid
        ORDER BY a.ts DESC
        LIMIT 100
    """)

    data = cursor.fetchall()

    cursor.close()
    db.close()

    return render_template("index.html", data=data)


# ==========================
# SEARCH ATTENDANCE
# ==========================
@app.route("/search")
def search():
    sid = request.args.get("sid")
    name = request.args.get("name")

    db = get_db()
    cursor = db.cursor(dictionary=True)

    query = """
        SELECT a.sid, s.name, a.ts, a.score, a.region, a.method
        FROM attendance a
        LEFT JOIN students s ON a.sid = s.sid
        WHERE 1=1
    """

    params = []

    if sid:
        query += " AND a.sid = %s"
        params.append(sid)

    if name:
        query += " AND s.name LIKE %s"
        params.append(f"%{name}%")

    cursor.execute(query, params)
    data = cursor.fetchall()

    cursor.close()
    db.close()

    return render_template("index.html", data=data)


# ==========================
# TIMETABLE
# ==========================
@app.route("/timetable")
def timetable():
    date_str = request.args.get("date")

    if not date_str:
        date_str = datetime.today().strftime("%Y-%m-%d")

    selected_date = datetime.strptime(date_str, "%Y-%m-%d")
    day_name = selected_date.strftime("%A")

    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("""
            SELECT
                MIN(id) AS id,
                day_of_week,
                start_time,
                end_time,
                MAX(course_name) AS course_name,
                MAX(course_code) AS course_code,
                MAX(room) AS room,
                MAX(instructor) AS instructor,
                MAX(slot_type) AS slot_type
            FROM timetable
            WHERE day_of_week = %s
            GROUP BY day_of_week, start_time, end_time
            ORDER BY start_time;
    """, (day_name,))

    rows = cursor.fetchall()

    cursor.close()
    db.close()

    return render_template(
        "timetable.html",
        rows=rows,
        selected_date=date_str,
        day_name=day_name
    )


# ==========================
# CLASS ATTENDANCE
# ==========================
@app.route("/class_attendance/<int:timetable_id>")
def class_attendance(timetable_id):

    date = request.args.get("date")

    if not date:
        date = datetime.today().strftime("%Y-%m-%d")

    db = get_db()
    cursor = db.cursor(dictionary=True)

    # 1️⃣ Get timetable slot
    cursor.execute("""
        SELECT *
        FROM timetable
        WHERE id = %s
    """, (timetable_id,))

    slot = cursor.fetchone()

    if not slot:
        cursor.close()
        db.close()
        return "Invalid timetable slot", 404

    start_time = slot["start_time"]
    end_time = slot["end_time"]

    start_dt = f"{date} {start_time}"
    end_dt = f"{date} {end_time}"

    # 2️⃣ Students present
    cursor.execute("""
        SELECT DISTINCT s.sid, s.name
        FROM attendance a
        JOIN students s ON s.sid = a.sid
        WHERE a.ts BETWEEN %s AND %s
    """, (start_dt, end_dt))

    present_students = cursor.fetchall()
    present_ids = {p["sid"] for p in present_students}

    # 3️⃣ All students
    cursor.execute("""
        SELECT sid, name
        FROM students
        ORDER BY roll_no
    """)

    all_students = cursor.fetchall()

    # 4️⃣ Mark present / absent
    final_list = []

    for s in all_students:
        final_list.append({
            "sid": s["sid"],
            "name": s["name"],
            "status": "Present" if s["sid"] in present_ids else "Absent"
        })

    cursor.close()
    db.close()

    return render_template(
        "class_attendance.html",
        class_info=slot,
        students=final_list,
        date=date
    )


# ==========================
# RUN SERVER
# ==========================
if __name__ == "__main__":
    serve(app, host="0.0.0.0", port=5000)