CREATE DATABASE lms_db;
USE lms_db;
-- students: the primary key speeds up student ID lookups; the unique email index speeds up email searches. 
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    enrollment_date DATE NOT NULL,
    account_status VARCHAR(20) NOT NULL DEFAULT 'active',
    CONSTRAINT chk_students_account_status
        CHECK (account_status IN ('active', 'suspended', 'graduated'))
);
-- instructors: the primary key speeds up instructor ID lookups; the unique email index speeds up email searches.
CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    department VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL
);
-- courses: the primary key speeds up course ID lookups; course_code supports quick code searches;
-- instructor_id supports joins from courses to instructors.
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    instructor_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    course_code VARCHAR(30) NOT NULL UNIQUE,
    credits INT NOT NULL CHECK (credits > 0),
    difficulty_level VARCHAR(20) NOT NULL
        CHECK (difficulty_level IN ('beginner', 'intermediate', 'advanced')),
    is_published BOOLEAN NOT NULL DEFAULT FALSE,

    CONSTRAINT fk_courses_instructor
        FOREIGN KEY (instructor_id)
        REFERENCES instructors(instructor_id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT
);
-- enrollments: the primary key finds enrollment records; UNIQUE(student_id, course_id)
-- prevents duplicate enrollments and supports lookups by student and course.
-- Foreign-key indexes support joins to students and courses.
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrolled_on DATETIME NOT NULL,
    enrollment_status VARCHAR(20) NOT NULL DEFAULT 'active',
    completion_pct DECIMAL(5,2) NOT NULL DEFAULT 0.00,

    CONSTRAINT uq_enrollment_student_course
        UNIQUE (student_id, course_id),
    CONSTRAINT chk_enrollment_status
        CHECK (enrollment_status IN ('active', 'completed', 'dropped')),
    CONSTRAINT chk_enrollment_completion_pct
        CHECK (completion_pct >= 0 AND completion_pct <= 100),
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT
);
-- lessons: the primary key finds lessons; UNIQUE(course_id, lesson_order)
-- supports ordered lesson lookups within a course.
CREATE TABLE lessons (
    lesson_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    lesson_order INT NOT NULL CHECK (lesson_order > 0),
    title VARCHAR(150) NOT NULL,
    duration_mins INT NOT NULL CHECK (duration_mins > 0),

    CONSTRAINT uq_lessons_course_order
        UNIQUE (course_id, lesson_order),
    CONSTRAINT fk_lessons_course
        FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
        ON DELETE CASCADE
        ON UPDATE RESTRICT
);

-- lesson_progress: the composite primary key supports lookups by enrollment and lesson;
-- its leftmost enrollment_id column also supports lookups by enrollment.
CREATE TABLE lesson_progress (
    enrollment_id INT NOT NULL,
    lesson_id INT NOT NULL,
    is_completed BOOLEAN NOT NULL DEFAULT FALSE,
    completed_at TIMESTAMP NULL DEFAULT NULL,

    PRIMARY KEY (enrollment_id, lesson_id),

    CONSTRAINT fk_progress_enrollment
        FOREIGN KEY (enrollment_id)
        REFERENCES enrollments(enrollment_id)
        ON DELETE CASCADE
        ON UPDATE RESTRICT,
    CONSTRAINT fk_progress_lesson
        FOREIGN KEY (lesson_id)
        REFERENCES lessons(lesson_id)
        ON DELETE CASCADE
        ON UPDATE RESTRICT
);
SHOW TABLES;
DESCRIBE students;
DESCRIBE instructors;
DESCRIBE courses;
DESCRIBE enrollments;
DESCRIBE lessons;
DESCRIBE lesson_progress;
SHOW INDEX FROM students;
SHOW INDEX FROM instructors;
SHOW INDEX FROM courses;
SHOW INDEX FROM enrollments;
SHOW INDEX FROM lessons;
SHOW INDEX FROM lesson_progress;
