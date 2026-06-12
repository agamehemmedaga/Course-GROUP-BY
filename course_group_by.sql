DROP TABLE IF EXISTS courses CASCADE ;
DROP TABLE IF EXISTS students CASCADE ;
DROP TABLE IF EXISTS students_courses CASCADE;

CREATE TABLE students (
id SERIAL PRIMARY KEY ,
    fullname VARCHAR (100) NOT NULL
);

CREATE TABLE courses(
    id SERIAL PRIMARY KEY ,
    course_name VARCHAR (100) NOT NULL
);

CREATE TABLE students_courses(
    student_id INT REFERENCES  students (id),
    course_id INT REFERENCES courses (id),
    PRIMARY KEY (student_id , course_id)
);

INSERT INTO students (fullname) VALUES
                                             ('Aga Mehemmed'),
                                             ('Ismayil Agayev'),
                                             ('Naib Naib ');
INSERT INTO courses(course_name) VALUES
                                      ('Compar Academy'),
                                      ('Jet Academy'),
                                      ('Code Academy');

INSERT INTO students_courses (student_id, course_id) VALUES
                                                         (1 , 2),
                                                         (2,3),
                                                         (3 ,2);


SELECT  c.course_name ,COUNT (sc.student_id) AS telebesayi
FROM courses c
LEFT JOIN students_courses sc ON c.id =sc.student_id
GROUP BY  c.course_name






