CREATE TABLE IF NOT EXISTS schools (
    id TEXT NOT NULL PRIMARY KEY,
    name TEXT NOT NULL,
    address TEXT NOT NULL,
    logo TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS learning_areas (
    id TEXT NOT NULL PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS student_classes (
    id TEXT NOT NULL PRIMARY KEY,
    name TEXT NOT NULL,
    starting_year INTEGER NOT NULL,
    finishing_year INTEGER NOT NULL,
    learning_area_id TEXT NOT NULL REFERENCES learning_areas(id)
);

CREATE TABLE IF NOT EXISTS students (
    id TEXT NOT NULL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    other_names TEXT,
    email TEXT,
    phone TEXT,
    is_seminarian BOOLEAN NOT NULL,
    learning_area_id TEXT NOT NULL REFERENCES learning_areas(id),
    student_class_id TEXT NOT NULL REFERENCES student_classes(id),
    school_id TEXT NOT NULL REFERENCES schools(id)
);

CREATE TABLE IF NOT EXISTS subjects (
    id TEXT NOT NULL PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TYPE subject_categories AS ENUM ('CORE', 'ELECTIVE', 'OPTIONAL');

CREATE TABLE IF NOT EXISTS learning_area_subjects (
    id TEXT NOT NULL PRIMARY KEY,
    learning_area_id TEXT NOT NULL REFERENCES learning_areas(id),
    subject_id TEXT NOT NULL REFERENCES subjects(id),
    category subject_categories NOT NULL,
    is_required BOOLEAN NOT NULL
);

CREATE TABLE IF NOT EXISTS student_classes (
    id TEXT NOT NULL PRIMARY KEY,
    name TEXT NOT NULL,
    starting_year INTEGER NOT NULL,
    finishing_year INTEGER NOT NULL,
    learning_area_id TEXT NOT NULL REFERENCES learning_areas(id)
);

CREATE TABLE IF NOT EXISTS student_learning_area_subjects (
    student_id TEXT NOT NULL REFERENCES students(id),
    learning_area_subject_id TEXT NOT NULL REFERENCES learning_area_subjects(id),
    PRIMARY KEY (student_id, learning_area_subject_id)
);

CREATE type semesters AS ENUM (
    'ONE', 'TWO', 'THREE'
);

CREATE TABLE IF NOT EXISTS semester_sessions (
    id TEXT NOT NULL PRIMARY KEY,
    semester_index semesters NOT NULL,
    academic_year TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS subject_reports (
    exam_session_id TEXT NOT NULL REFERENCES semester_sessions(id),
    student_id TEXT NOT NULL REFERENCES students(id),
    learning_area_subject_id TEXT NOT NULL REFERENCES learning_area_subjects(id),
    class_score FLOAT NOT NULL,
    exam_score FLOAT NOT NULL,
    total_score FLOAT,
    class_position INTEGER
);

CREATE TABLE IF NOT EXISTS semester_reports (
    id TEXT NOT NULL PRIMARY KEY,
    student_id TEXT NOT NULL REFERENCES students(id),
    exam_session_id TEXT NOT NULL REFERENCES semester_sessions(id),
    total_score FLOAT,
    average_score FLOAT,
    class_position INTEGER
);