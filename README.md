# Vision Care Eye Hospital - Patient Record Management System

A complete **Java desktop application** for managing an eye hospital's patients,
doctors, and appointments - built with **Java Swing** (GUI) and **SQLite**
(embedded database via JDBC). Designed to be easy to run, easy to demo, and
easy to explain in class.

---

## 1. What's Included

```
eyehospital/
├── src/main/java/com/eyehospital/
│   ├── Main.java                  <- Application entry point
│   ├── db/
│   │   ├── DatabaseConnection.java   <- Manages the SQLite connection (Singleton)
│   │   └── DatabaseInitializer.java  <- Creates tables + seeds demo data
│   ├── model/
│   │   ├── Patient.java
│   │   ├── Doctor.java
│   │   ├── Appointment.java
│   │   └── User.java
│   ├── dao/                        <- Data Access Objects (all SQL lives here)
│   │   ├── PatientDAO.java
│   │   ├── DoctorDAO.java
│   │   ├── AppointmentDAO.java
│   │   └── UserDAO.java
│   ├── ui/                         <- All Swing screens
│   │   ├── LoginFrame.java
│   │   ├── DashboardFrame.java
│   │   ├── PatientPanel.java
│   │   ├── PatientFormDialog.java
│   │   ├── PatientDetailsDialog.java
│   │   ├── DoctorPanel.java
│   │   └── AppointmentPanel.java
│   └── util/
│       ├── PasswordUtil.java        <- SHA-256 password hashing
│       └── UITheme.java             <- Centralized colours/fonts (like a CSS file)
├── lib/
│   └── sqlite-jdbc.jar             <- The SQLite JDBC driver (only external library used)
├── data/                            <- The SQLite database file is created here on first run
├── run.sh                           <- One-command build & run script (Linux/macOS)
├── run.bat                          <- One-command build & run script (Windows)
└── README.md                        <- You are here
```

**Total external dependencies: just ONE jar file** (the SQLite JDBC driver).
Everything else is plain Java (Swing, JDBC, java.security). This keeps the
project easy to open in any IDE without dealing with Maven/Gradle setup.

---

## 2. How to Run It

### Requirements
- **Java JDK 17 or newer** installed (check with `java -version` and `javac -version`)

### Option A: Using the provided scripts (easiest)

**Windows:**
```
run.bat
```
(just double-click it in File Explorer, or run it from cmd)

**Linux / macOS:**
```
chmod +x run.sh
./run.sh
```

### Option B: Manual commands
```bash
mkdir -p out
find src -name "*.java" > sources.txt        # Windows: dir /s /b src\*.java > sources.txt
javac -cp "lib/sqlite-jdbc.jar" -d out @sources.txt
java -cp "out:lib/sqlite-jdbc.jar" com.eyehospital.Main   # Windows: use ; instead of :
```

### Option C: Using an IDE (IntelliJ IDEA / Eclipse / NetBeans)
1. Open the `eyehospital` folder as a project.
2. Add `lib/sqlite-jdbc.jar` to the project's classpath / libraries.
3. Run `Main.java`.

The **first time** you run it, the app automatically creates the SQLite
database file at `data/eyehospital.db` and fills it with demo data. On
every later run it reuses the same file, so your changes persist.

---

## 3. Demo Login Credentials

| Username     | Password       | Role         |
|--------------|----------------|--------------|
| `admin`      | `admin123`     | ADMIN        |
| `reception`  | `reception123` | RECEPTIONIST |
| `drsharma`   | `doctor123`    | DOCTOR       |

(All three accounts currently have the same access level in this demo -
the `role` field is stored and displayed so you can extend the project
to restrict features per role as a class exercise.)

---

## 4. Demo Data Already Included

The database is pre-loaded with:
- **5 doctors** across different eye-care specializations (Cataract, Retina,
  Glaucoma, Pediatric Ophthalmology, Cornea)
- **5 patients** with realistic ophthalmology records (visual acuity,
  spectacle power, intra-ocular pressure, diagnoses like cataract, myopia,
  glaucoma, lazy eye, and dry eye syndrome)
- **5 appointments** linking those patients and doctors

You can add, edit, and delete all of this freely through the app - the
demo data is just a convenient starting point.

---

## 5. Explaining This Project in Class - Suggested Walkthrough

This project is intentionally organized into clear layers so you can
explain it one piece at a time:

1. **Start with `Main.java`** - the smallest file, shows the whole
   program's lifecycle in ~10 lines: initialize database, then show the
   login window.

2. **Model classes (`model/` folder)** - explain these are just data
   containers ("POJOs"). Good place to introduce **encapsulation**
   (private fields + public getters/setters).

3. **Database layer (`db/` folder)**:
   - `DatabaseConnection.java` - introduce the **Singleton pattern** and
     JDBC's `Connection` object.
   - `DatabaseInitializer.java` - show the `CREATE TABLE` statements and
     explain **primary keys** and **foreign keys** (see how `appointments`
     references `patients` and `doctors`).

4. **DAO layer (`dao/` folder)** - this is the heart of the "backend".
   - Show `PatientDAO.java` and walk through **CRUD**: Create (`addPatient`),
     Read (`getAllPatients`, `searchByName`), Update (`updatePatient`),
     Delete (`deletePatient`).
   - Point out **PreparedStatement** with `?` placeholders and explain
     **SQL injection** - why we never build SQL strings by concatenating
     user input directly.
   - `AppointmentDAO.java` has a **SQL JOIN** across three tables - great
     for explaining relational data.

5. **UI layer (`ui/` folder)**:
   - `LoginFrame.java` - authentication flow, calls `UserDAO` +
     `PasswordUtil` (hashing).
   - `DashboardFrame.java` - introduce Swing's **CardLayout** for
     switching between screens without opening new windows.
   - `PatientPanel.java` + `PatientFormDialog.java` - a full CRUD screen
     with a `JTable`, search box, and a reusable Add/Edit dialog.

6. **`util/PasswordUtil.java`** - a nice standalone lesson on **hashing**
   vs *encryption* (hashing is one-way; we never decrypt passwords, we
   just compare hashes).

Every file in this project has **inline comments explaining the "why", not
just the "what"** - they're written so you can read them aloud to a class
and they'll make sense as a mini-lecture.

---

## 6. Ideas for Extending This as a Class Assignment

- Add role-based permissions (e.g. only ADMIN can delete records)
- Add a "Print Prescription" feature that generates a text/PDF summary
- Add data validation (e.g. phone number format, date format checks)
- Add a billing/invoice module
- Switch the database from SQLite to MySQL (only the `DatabaseConnection`
  class needs to change, thanks to the DAO pattern!)
- Add charts (e.g. patients per doctor) using a simple bar chart panel

---

## 7. Technology Summary

| Layer          | Technology                                  |
|----------------|----------------------------------------------|
| Language       | Java 17+ (Swing for GUI)                     |
| Database       | SQLite (file-based, no server needed)        |
| DB Access      | JDBC with PreparedStatement (no ORM)         |
| Password Security | SHA-256 hashing (java.security, built-in) |
| Architecture   | Model - DAO - UI layered design               |

Enjoy presenting it! 👁️
