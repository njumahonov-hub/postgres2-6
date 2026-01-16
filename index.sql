
create database student;

create table students(
    student_id serial primary key,
    name varchar(50),
    kurs varchar(50),
    grades int,
    city varchar(50),
    birth_day int
);
-- 1
CREATE INDEX index_student_id ON students (student_id);
-- 2
SELECT * FROM students ORDER BY grades ASC;
SELECT * FROM students ORDER BY grades DESC;
-- 3
SELECT * FROM students ORDER BY student_id OFFSET 4 LIMIT 10;
-- 4
SELECT city, COUNT(*) AS total_students FROM students GROUP BY city;
-- 5
ALTER TABLE students RENAME COLUMN birth_day TO tugulgan_yil;
-- 6
SELECT name, kurs, grades, city
FROM students
WHERE kurs = 'IT'
UNION ALL
SELECT name, kurs, grades, city
FROM students
WHERE kurs = 'smm' ORDER BY kurs, name;
-- 7
SELECT kurs, AVG(grades) AS avg_grade FROM students GROUP BY kurs HAVING AVG(grades) > 8;
-- 9
SELECT * FROM students WHERE (grades BETWEEN 7 AND 9) OR city = 'Toshkent';
-- 10
SELECT * FROM students WHERE name ILIKE 'sh%' OR name ILIKE '%sh';  



create table teachers(
    teacher_id serial primary key,
    name varchar(50),
    kurs varchar(50),
    city varchar(50),
    birth_day int
);
-- 1
CREATE INDEX index_student_id ON students (student_id);
CREATE INDEX index_teacher_id ON teachers (teacher_id);
-- 2
SELECT name, kurs, grades
FROM (
    SELECT name,
           kurs,
           grades,
           ROW_NUMBER() OVER (PARTITION BY kurs ORDER BY grades DESC) AS rn
    FROM students
) AS ranked
WHERE rn <= 10
ORDER BY kurs, grades DESC;
-- 3
SELECT name AS student_name,
       ARRAY_AGG(kurs) AS high_grade_courses
FROM students
WHERE grades > 8
GROUP BY name
ORDER BY name;
-- 4
SELECT name, city, 'Talaba' AS shaxs_turi
FROM students

UNION ALL

SELECT name, city, 'Oqituvchi' AS shaxs_turi
FROM teachers

ORDER BY city, shaxs_turi, name;
-- 5
SELECT * FROM students WHERE (tugulgan_yil BETWEEN 18 AND 25)  OR city IN ('Samarqand', 'Toshkent');
-- 6
SELECT * FROM students WHERE name ILIKE '%o';
SELECT * FROM teachers WHERE name ILIKE 'R%';
-- 7
SELECT * FROM teachers ORDER BY teacher_id OFFSET 9 LIMIT 6;






