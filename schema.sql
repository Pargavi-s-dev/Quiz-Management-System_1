CREATE TABLE department (
    dept_id INTEGER PRIMARY KEY AUTOINCREMENT,
    dept_name TEXT UNIQUE NOT NULL
);

CREATE TABLE class (
    class_id INTEGER PRIMARY KEY AUTOINCREMENT,
    class_name TEXT NOT NULL,
    dept_id INTEGER NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE app_user (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    role TEXT CHECK (role IN ('student','teacher','admin')) NOT NULL
);

CREATE TABLE teacher (
    teacher_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL UNIQUE,
    name TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES app_user(user_id)
);

CREATE TABLE student (
    student_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL UNIQUE,
    name TEXT NOT NULL,
    class_id INTEGER NOT NULL,
    dept_id INTEGER NOT NULL,
    FOREIGN KEY (user_id) REFERENCES app_user(user_id),
    FOREIGN KEY (class_id) REFERENCES class(class_id),
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE quiz (
    quiz_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    subject TEXT NOT NULL,
    class_id INTEGER NOT NULL,
    dept_id INTEGER NOT NULL,
    no_of_question INTEGER DEFAULT 10 NOT NULL,
    mark_per_question INTEGER DEFAULT 1 NOT NULL,
    start_date TEXT NOT NULL,
    end_date TEXT NOT NULL,
    duration_minutes INTEGER NOT NULL,
    created_by INTEGER NOT NULL,
    starttime TEXT,
    endtime TEXT,
    status TEXT default 'active',
    total_marks INTEGER GENERATED ALWAYS AS (no_of_question * mark_per_question) VIRTUAL,
    FOREIGN KEY (class_id) REFERENCES class(class_id),
    FOREIGN KEY (dept_id) REFERENCES department(dept_id),
    FOREIGN KEY (created_by) REFERENCES teacher(teacher_id)
);

CREATE TABLE quiz_question (
    question_id INTEGER PRIMARY KEY AUTOINCREMENT,
    quiz_id INTEGER NOT NULL,
    question TEXT NOT NULL,
    op1 TEXT NOT NULL,
    op2 TEXT NOT NULL,
    op3 TEXT NOT NULL,
    op4 TEXT NOT NULL,
    correct_answer TEXT CHECK (correct_answer IN ('op1','op2','op3','op4')) NOT NULL,
    mark INTEGER DEFAULT 1 NOT NULL,
    FOREIGN KEY (quiz_id) REFERENCES quiz(quiz_id)
);

CREATE TABLE result_for_each_question (
    result_for_each_question_id INTEGER PRIMARY KEY AUTOINCREMENT,
    quiz_id INTEGER NOT NULL,
    question_id INTEGER NOT NULL,
    student_id INTEGER NOT NULL,
    question TEXT NOT NULL,
    op1 TEXT NOT NULL,
    op2 TEXT NOT NULL,
    op3 TEXT NOT NULL,
    op4 TEXT NOT NULL,
    crt_ans TEXT CHECK (crt_ans IN ('op1','op2','op3','op4')) NOT NULL,
    student_ans TEXT CHECK (student_ans IN ('op1','op2','op3','op4') OR student_ans IS NULL),
    FOREIGN KEY (quiz_id) REFERENCES quiz(quiz_id),
    FOREIGN KEY (question_id) REFERENCES quiz_question(question_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id)
);

CREATE TABLE result_for_quiz (
    result_id INTEGER PRIMARY KEY AUTOINCREMENT,
    quiz_id INTEGER NOT NULL,
    student_id INTEGER NOT NULL,
    total_mark INTEGER DEFAULT 0,
    FOREIGN KEY (quiz_id) REFERENCES quiz(quiz_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id)
);
