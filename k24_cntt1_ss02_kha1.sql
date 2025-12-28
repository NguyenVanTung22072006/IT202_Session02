create database k24_cntt1_ss02_kha1;
use k24_cntt1_ss02_kha1;
CREATE TABLE Class (
    class_id INT PRIMARY KEY,
    class_name VARCHAR(50) NOT NULL,
    school_year VARCHAR(20) NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    class_id INT,
    CONSTRAINT fk_student_class
        FOREIGN KEY (class_id)
        REFERENCES Class(class_id)
);
