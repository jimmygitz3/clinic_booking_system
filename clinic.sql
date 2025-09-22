/* 1.  Create and select the database */
CREATE DATABASE  clinic_book;

USE clinic_book;

/* 2.  Reference (lookup) tables --------------------------------------*/
CREATE TABLE speciality (
    speciality_id   SMALLINT AUTO_INCREMENT PRIMARY KEY,
    name            VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE status_code (
    status_id   TINYINT PRIMARY KEY,
    description VARCHAR(30) NOT NULL UNIQUE
);
INSERT INTO status_code (status_id, description) VALUES
 (1,'Scheduled'),(2,'Completed'),(3,'Cancelled by patient'),
 (4,'Cancelled by clinic'),(5,'No-show');

/* 3.  Core entities ---------------------------------------------------*/
CREATE TABLE patient (
    patient_id      INT AUTO_INCREMENT PRIMARY KEY,
    first_name      VARCHAR(40) NOT NULL,
    last_name       VARCHAR(40) NOT NULL,
    date_of_birth   DATE        NOT NULL,
    gender          ENUM('M','F','O') NOT NULL,
    phone           VARCHAR(25),
    email           VARCHAR(80) UNIQUE,
    street          VARCHAR(80),
    city            VARCHAR(40),
    state           VARCHAR(40),
    postal_code     VARCHAR(12),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE doctor (
    doctor_id       INT AUTO_INCREMENT PRIMARY KEY,
    first_name      VARCHAR(40) NOT NULL,
    last_name       VARCHAR(40) NOT NULL,
    licence_no      VARCHAR(30) NOT NULL UNIQUE,
    phone           VARCHAR(25),
    email           VARCHAR(80) UNIQUE,
    joined_on       DATE NOT NULL,
    resigned_on     DATE
);

CREATE TABLE room (
    room_id         SMALLINT AUTO_INCREMENT PRIMARY KEY,
    room_name       VARCHAR(20) NOT NULL UNIQUE,
    location        VARCHAR(40)
);

/* 4.  Relationships / bridge tables ----------------------------------*/
/* doctor – speciality  (M:N) */
CREATE TABLE doctor_speciality (
    doctor_id     INT NOT NULL,
    speciality_id SMALLINT NOT NULL,
    PRIMARY KEY (doctor_id, speciality_id),
    CONSTRAINT fk_ds_doctor
        FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_ds_speciality
        FOREIGN KEY (speciality_id) REFERENCES speciality(speciality_id)
        ON DELETE CASCADE
);

/* doctor weekly schedule (1 doctor → many time slots) */
CREATE TABLE doctor_schedule (
    schedule_id   BIGINT AUTO_INCREMENT PRIMARY KEY,
    doctor_id     INT NOT NULL,
    day_of_week   TINYINT CHECK (day_of_week BETWEEN 1 AND 7),
    start_time    TIME NOT NULL,
    end_time      TIME NOT NULL,
    room_id       SMALLINT,
    CONSTRAINT fk_sched_doctor
        FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_sched_room
        FOREIGN KEY (room_id) REFERENCES room(room_id)
        ON DELETE SET NULL,
    CONSTRAINT uq_doctor_day_time
        UNIQUE (doctor_id, day_of_week, start_time)
);

/* appointment (Many-to-1 patient, Many-to-1 doctor, Many-to-1 room) */
CREATE TABLE appointment (
    appointment_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    patient_id     INT NOT NULL,
    doctor_id      INT NOT NULL,
    room_id        SMALLINT,
    appt_date      DATE NOT NULL,
    start_time     TIME NOT NULL,
    end_time       TIME NOT NULL,
    status_id      TINYINT NOT NULL DEFAULT 1,
    booked_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes          TEXT,
    CONSTRAINT fk_appt_patient
        FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_appt_doctor
        FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_appt_room
        FOREIGN KEY (room_id) REFERENCES room(room_id)
        ON DELETE SET NULL,
    CONSTRAINT fk_appt_status
        FOREIGN KEY (status_id) REFERENCES status_code(status_id),
    CONSTRAINT uq_appt_doctor_slot
        UNIQUE (doctor_id, appt_date, start_time),
    CONSTRAINT uq_appt_room_slot
        UNIQUE (room_id, appt_date, start_time)
);

/* optional 1-to-1: each completed appointment may have one consult note */
CREATE TABLE consult_note (
    appointment_id BIGINT PRIMARY KEY,
    note_text      TEXT NOT NULL,
    written_by     INT NOT NULL,   -- doctor who wrote it
    written_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_note_appt
        FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_note_doctor
        FOREIGN KEY (written_by) REFERENCES doctor(doctor_id)
);

/* 5.  Indexes for fast look-ups --------------------------------------*/
CREATE INDEX idx_appt_patient_date ON appointment(patient_id, appt_date);
CREATE INDEX idx_appt_doctor_date  ON appointment(doctor_id,  appt_date);