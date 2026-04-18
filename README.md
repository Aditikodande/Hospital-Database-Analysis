# 🏥 Hospital Database SQL Analysis Project

## 📌 Project Overview

This project focuses on designing and analyzing a **Hospital Management Database System** using SQL. The goal is to manage hospital operations efficiently and extract meaningful insights related to patients, physicians, appointments, treatments, and resource utilization.

---

## 🎯 Objectives

* Manage structured hospital data using a relational database
* Analyze patient treatments and physician involvement
* Track appointments and staff allocation
* Monitor room availability and utilization
* Ensure compliance with medical certifications

---

## 🗂️ Dataset Description

The database consists of multiple interconnected tables, including:

* **patient** → Stores patient details
* **physician** → Contains doctor information
* **appointment** → Records patient appointments
* **nurse** → Stores nurse details and roles
* **room** → Tracks hospital room availability
* **undergoes** → Records procedures performed on patients
* **stay** → Maps patient room allocation (junction table)

📂 **Dataset Availability:**
The complete dataset is already included in the repository as a **SQL file (`hospital_db.sql`)**, which contains:

* Database schema (CREATE TABLE statements)
* Sample data (INSERT INTO statements)

This allows the database to be **easily recreated in any SQL environment**.

---

## 🛠️ Tools & Technologies

* **SQL (MySQL)**
* Relational Database Design
* DBMS

---

## 📊 Key Analysis Performed

### 🔹 Basic Queries

* Total number of patients and appointments
* List of physicians and their departments
* Room availability status

### 🔹 Intermediate Queries

* Number of physicians per patient
* Appointment details with doctors and nurses
* Patients assigned to specific rooms

### 🔹 Advanced Queries

* Patients with treatments and assigned physicians
* Room availability by block and floor
* Detection of procedures performed after certification expiry (compliance analysis)

---

## 📈 Sample Insights

* 🏥 Certain blocks/floors have **higher room occupancy**
* 👨‍⚕️ Some physicians handle **multiple patients and appointments**
* ⚠️ Identified cases of **procedures after certification expiry**
* 📅 Appointment data reveals **patient flow and peak timings**
* 🛏️ Room allocation helps in **resource optimization**

---

## 💡 Example SQL Query

```sql
SELECT 
    p.name AS patient_name,
    r.blockcode AS block,
    r.blockfloor AS floor,
    r.roomnumber AS room_number
FROM patient p
JOIN stay s
    ON p.ssn = s.patient
JOIN room r
    ON s.roomnumber = r.roomnumber;
```

---

## 🚀 How to Use

1. Download the `hospital_db.sql` file from the repository
2. Open MySQL Workbench (or any SQL tool)
3. Create a new database:

   ```sql
   CREATE DATABASE hospital_db;
   USE hospital_db;
   ```
4. Import and run the `hospital_db.sql` file
5. Execute SQL queries to perform analysis

---

## 📌 Project Highlights

✔ Real-world healthcare dataset
✔ Strong use of SQL JOINs and aggregations
✔ Covers basic to advanced queries
✔ Includes database design (ER diagram + schema)
✔ Business-focused insights for decision-making

---

## 👩‍💻 Author

**Aditi Kodande**
Data Analyst | Power BI | SQL | Python

📧 [aditikodande9@gmail.com](mailto:aditikodande9@gmail.com)
🔗 [https://github.com/Aditikodande](https://github.com/Aditikodande)
🔗 [https://linkedin.com/in/aditi-kodande](https://linkedin.com/in/aditi-kodande)
