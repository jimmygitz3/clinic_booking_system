# 🏥 Clinic Booking System

A robust relational database schema designed to manage clinic operations including patient bookings, doctor schedules, prescriptions, and payments.

## 🚀 Features

- 📅 Appointment scheduling between patients and doctors
- 🧑‍⚕️ Doctor specialization and room assignments
- 💊 Prescription tracking per appointment
- 💳 Payment processing with multiple methods
- 🛏️ Room management for consultations, surgeries, and recovery

## 🧱 Database Schema Overview

| Table                  | Description                                      |
|------------------------|--------------------------------------------------|
| Patients               | Stores patient demographics and contact info     |
| Doctors                | Stores doctor profiles and specializations       |
| Appointments           | Links patients and doctors with timestamps       |
| Rooms                  | Defines physical spaces in the clinic            |
| DoctorRoomAssignments | Maps doctors to rooms (many-to-many)             |
| Prescriptions          | Medication details linked to appointments        |
| Payments               | Tracks financial transactions per appointment    |

## 🔗 Relationships

- **One-to-Many**: Patients → Appointments, Doctors → Appointments
- **One-to-One**: Appointments → Prescriptions, Appointments → Payments
- **Many-to-Many**: Doctors ↔ Rooms (via DoctorRoomAssignments)

## 🛠️ Tech Stack

- SQL (MySQL syntax)
- ERD tools: dbdiagram.io / Lucidchart / DrawSQL

## 📂 Setup Instructions

1. Clone the repository or copy the SQL file.
2. Run the `clinic_booking_system.sql` script in your MySQL environment.
3. Use the ERD to guide integration with front-end or API layers.

## 🎯 Use Cases

- Small to mid-sized clinics
- Medical appointment systems
- Health tech startups
- Educational projects in database design

## 🧠 Design Philosophy

- Modular and scalable schema
- Clear constraints for data integrity
- Reproducible and easy to extend
- Portfolio-ready for developers and engineers

## 📸 ERD Preview

> Use dbdiagram.io or Lucidchart to visualize the schema. All relationships are clearly defined with PK/FK constraints.

## 🙌 Author

Designed by **Gitau James Muigai**  

hey....check this ERD diagram
<img width="1225" height="737" alt="image" src="https://github.com/user-attachments/assets/959acde7-b687-4066-8417-154c76993ebe" />




