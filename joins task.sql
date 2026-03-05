create database institute;
use institute;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50));

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50),
    department VARCHAR(50),
    fees DECIMAL(10,2));

CREATE TABLE enrollments (
    enroll_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id));

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount_paid DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id));

INSERT INTO students (name, age, city) VALUES
('Arun', 20, 'Chennai'),
('Bala', 22, 'Madurai'),
('Charan', 21, 'Chennai'),
('Divya', 23, 'Coimbatore'),
('Eswar', 24, 'Salem');
insert into students (name, age, city) values
('Nivetha', 24, 'banglore'),('ramya', 25, 'visakhapatnam');

INSERT INTO courses (course_name, department, fees) VALUES
('Full Stack', 'IT', 50000),
('Data Science', 'IT', 60000),
('Mechanical Design', 'Mechanical', 40000),
('Civil Planning', 'Civil', 35000);

INSERT INTO enrollments (student_id, course_id, enroll_date) VALUES
(1,1,'2024-01-10'),
(2,2,'2024-02-12'),
(3,1,'2024-03-15'),
(4,3,'2024-01-20'),
(5,4,'2024-04-01');

INSERT INTO payments (student_id, amount_paid, payment_date) VALUES
(1,50000,'2024-01-15'),
(2,30000,'2024-02-20'),
(3,50000,'2024-03-20'),
(4,40000,'2024-01-25'),
(5,20000,'2024-04-05');

SELECT s.name, c.course_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

SELECT s.name, p.amount_paid
FROM students s
JOIN payments p ON s.student_id = p.student_id
WHERE p.amount_paid > 40000;

select*from students;
select*from courses;
select*from enrollments;
select*from payments;

SELECT s.name, p.amount_paid
FROM students s
JOIN payments p ON s.student_id = p.payment_id;

SELECT s.student_id, s.name, s.city, e.course_id, e.enroll_date
FROM students s
LEFT JOIN enrollments e 
ON s.student_id = e.student_id;

select c.course_id,c.fees,p.payment_id,p.amount_paid,p.student_id
from courses c
join payments p on c.course_id=p.student_id;

select s.name,s.city,p.amount_paid
from students s 
join payments p on s.student_id=p.payment_id 
where s.city='chennai' and p.amount_paid>30000;

select count(e.course_id) as total_courses,s.student_id,s.name
from students s
join enrollments e on s.student_id=e.student_id
group by s.student_id,s.name 
having total_courses>1;

select c.department,sum(c.fees) as totalrevenue
from courses c 
join enrollments e on c.course_id=e.course_id 
group by c.department;

select  s.student_id,s.name,c.fees,c.course_name,sum(p.amount_paid) as total_paid  from students s 
join enrollments e on e.student_id=s.student_id 
join courses c on c.course_id=e.course_id
join payments p on p.student_id=s.student_id
group by s.student_id,s.name,c.course_name,c.fees
having total_paid <c.fees ;

SELECT s.student_id,s.name,c.course_name,c.fees, SUM(p.amount_paid) as amount_paid,(c.fees-sum(p.amount_paid)) as balance
FROM students s join enrollments e on s.student_id=e.student_id join courses c on c.course_id=e.course_id 
LEFT JOIN payments p 
ON s.student_id = p.student_id
GROUP BY s.name,c.course_name,c.fees;

select s.student_id,s.name,c.course_name,c.fees,p.amount_paid,c.fees-p.amount_paid as balance from students s 
join payments p  on s.student_id=p.student_id 
join enrollments e on e.student_id=s.student_id  
join courses c on c.course_id=e.course_id ;


 