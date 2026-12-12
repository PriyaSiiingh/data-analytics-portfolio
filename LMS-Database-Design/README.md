
# Learning Management System (LMS) Database Architecture

A relational database design for a learning management system, implemented in MySQL. The project includes a SQL schema script and a MySQL Workbench EER diagram describing students, instructors, courses, enrollments, lessons, and lesson progress.

## Project overview

The schema provides a foundation for managing LMS users and course delivery. It defines six tables, primary and foreign keys, uniqueness rules, validation checks, defaults, and delete behaviors. The ER diagram presents the entities and their relationships.

## Business problem and objective

An LMS needs a consistent way to organize learner and instructor records, course offerings, enrollment status, lesson order, and learner completion progress. This design aims to:

- Store core student, instructor, and course details.
- Prevent duplicate enrollment of a student in the same course.
- Track enrollment status and overall completion percentage.
- Organize lessons within courses and record lesson completion for each enrollment.
- Protect data consistency through relational constraints and validation rules.

## Tools and technologies

- **MySQL** for the relational database
- **SQL** for database and table creation, constraints, and schema inspection
- **MySQL Workbench** for the EER diagram and visual schema design

## Dataset and schema description

This project defines a database structure; it does not include populated student, instructor, course, enrollment, or progress records. The SQL script creates the `lms_db` database and these tables:

| Table | Purpose | Key fields and rules |
| --- | --- | --- |
| `students` | Stores learner profiles and account state | Auto-increment `student_id`; unique, required `email`; enrollment date; account status limited to active, suspended, or graduated |
| `instructors` | Stores instructor profiles and departments | Auto-increment `instructor_id`; unique, required `email`; department and hire date |
| `courses` | Stores course catalog information | Auto-increment `course_id`; required instructor; unique course code; positive credits; difficulty limited to beginner, intermediate, or advanced; publication flag |
| `enrollments` | Connects students to courses and tracks participation | Auto-increment `enrollment_id`; unique student/course pair; enrollment date and status; completion percentage from 0 to 100 |
| `lessons` | Stores ordered lessons within each course | Auto-increment `lesson_id`; positive lesson order and duration; unique course/order pair |
| `lesson_progress` | Tracks whether a lesson is complete for a given enrollment | Composite primary key (`enrollment_id`, `lesson_id`); completion flag and optional completion timestamp |

### Relationships

- One instructor can teach multiple courses; each course references one instructor.
- Students and courses have a many-to-many relationship through `enrollments`.
- Courses can contain multiple lessons; each lesson belongs to one course.
- Enrollments and lessons have a many-to-many relationship through `lesson_progress`, which records progress for each enrollment/lesson pair.

## Step-by-step methodology

1. **Create and select the database** with `CREATE DATABASE lms_db` and `USE lms_db`.
2. **Define the core entities** for students, instructors, and courses, including their primary keys and required fields.
3. **Model student participation** in `enrollments`, using a unique constraint on (`student_id`, `course_id`) to prevent duplicate course enrollment.
4. **Model course content** in `lessons`, with a unique ordering number per course.
5. **Track lesson completion** in `lesson_progress`, using a composite primary key to allow one progress record per enrollment and lesson.
6. **Add integrity rules** through foreign keys, unique constraints, checks, default values, and explicit delete/update behavior.
7. **Inspect the schema** with `SHOW TABLES`, `DESCRIBE`, and `SHOW INDEX` statements included at the end of the SQL file.
8. **Review the EER diagram** in MySQL Workbench and compare its tables and relationships with the SQL definitions.

## Key findings and insights

The SQL and EER files describe a schema design rather than an analyzed dataset, so there are no record counts or operational KPIs to report. The key design observations are:

- The two junction tables, `enrollments` and `lesson_progress`, represent the many-to-many relationships between learners and courses, and between enrollments and lessons.
- Uniqueness constraints prevent duplicate student/course enrollments and duplicate lesson order numbers within a course.
- Check constraints limit account and enrollment statuses, course difficulty, credits, lesson order and duration, and completion percentage to expected values.
- Deleting a student, instructor, or course is restricted where dependent records exist. Deleting a course cascades to its lessons; deleting an enrollment or lesson cascades to related lesson progress.
- The script includes inspection commands so the created tables, column definitions, and indexes can be reviewed after setup.

## Conclusion and recommendations

The schema establishes a clear relational foundation for core LMS activity and includes useful safeguards for duplicate records, invalid statuses, and out-of-range values. Before using it as a production design, align the ER diagram and SQL script, test the constraints with representative records, and review expected deletion and retention behavior with the application requirements.

Potential next steps:

- Add sample or seed data in a separate script for demonstrations and development.
- Define application workflows for enrollment changes, course publication, and completion updates.
- Decide whether the database should retain historical status changes rather than only the current status.
- Add indexes based on expected queries and workload after reviewing the indexes already created by primary, unique, and foreign-key constraints.
- Document data retention, access controls, and backup requirements for user profile information.

## Requirements

- A MySQL server compatible with the SQL features used in the script
- MySQL Workbench to open and review the `.mwb` EER diagram (optional for running the SQL schema)

## Set up the schema

1. Open a MySQL client or MySQL Workbench and connect to a development database server.
2. Run `LMS_Architecture_Priya Singh.sql` to create `lms_db`, select it, and create the six tables.
3. Review the command results from `SHOW TABLES`, `DESCRIBE`, and `SHOW INDEX`.
4. Open `LMS_ER_Diagram_Priya Singh.mwb` in MySQL Workbench and compare its entities and relationships with the SQL schema.

The script creates a database and tables, but does not insert sample records.

## Repository contents

```text
.
├── LMS_Architecture_Priya Singh.sql
├── LMS_ER_Diagram_Priya Singh.mwb
└── README.md
```



