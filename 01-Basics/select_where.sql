SELECT * FROM sample.employees;
use sample;
ALTER TABLE employees ADD COLUMN mobile_num VARCHAR(20);
ALTER TABLE employees RENAME COLUMN mobile_num TO phone_num;
ALTER TABLE employees MODIFY COLUMN phone_num VARCHAR(50);
ALTER TABLE employees DROP COLUMN phone_num;
SELECT * FROM employees WHERE age >15;
SELECT emp_name FROM employees WHERE age>15;
SELECT * FROM employees WHERE age>=15 AND emp_name ='ram';
SELECT *from employees WHERE age>15 AND emp_name IN('ram','joe');

CREATE TABLE students(
std_id INT AUTO_INCREMENT PRIMARY KEY,
std_name VARCHAR(50),
marks DECIMAL(10,2),
department VARCHAR(50)
);
INSERT INTO students (std_name,marks,department) VALUES('sudar',450,'IT'),('jeu',470,'CSE'),('joe',480,'ECE');
SELECT * FROM students;
DELETE FROM students WHERE std_id =1;
UPDATE students SET marks=490 WHERE std_id=2;


CREATE TABLE empdetails(
emp_id INT PRIMARY KEY,
emp_name VARCHAR(50) NOT NULL,
age INT,
salary DECIMAL(10,2) DEFAULT 10000,
department VARCHAR(20)
);
INSERT INTO empdetails (emp_id,emp_name,age,salary,department) VALUES (1,'josh',25,45000,'IT'),(2,'zara',23,50000,'cloud'),(3,'rose',24,34000,'devops');
SELECT * FROM empdetails;


CREATE TABLE studentdetails(
std_id INT AUTO_INCREMENT PRIMARY KEY,
std_name VARCHAR(50) NOT NULL,
std_age INT,
mark INT,
location VARCHAR(50)
);

CREATE TABLE studentdetails(
std_id INT AUTO_INCREMENT PRIMARY KEY,
std_name VARCHAR(50) NOT NULL,
std_age INT,
mark INT,
location VARCHAR(50)
);
INSERT INTO studentdetails(std_name,std_age,mark,location)VALUES('jhansi',22,490,'chennai'),('rose',24,498,'trichy'),('zara',22,480,'chennai'),('santi',23,485,'coimbatore'),('pooja',23,490,'karur'),('sam',21,489,'erode'),('ram',22,491,'salem'),('jack',23,450,'coimbatore'),('josh',21,460,'tripur');
SELECT * FROM  studentdetails;
SELECT std_name FROM studentdetails WHERE std_age >=22 AND location='chennai';
SELECT * FROM studentdetails WHERE mark<=480 AND std_age=22;
SELECT mark FROM studentdetails WHERE std_age =23 AND location !='chennai';
SELECT * from studentdetails WHERE location = 'karur' OR location='coimbatore';
SELECT std_name FROM studentdetails WHERE mark !=480 AND mark>485;
SELECT * FROM studentdetails WHERE location ='salem';
SELECT std_name ,std_age FROM studentdetails WHERE mark>=490;
SELECT std_name ,location FROM studentdetails WHERE std_age >=23 AND mark>=486;
SELECT * FROM studentdetails WHERE location='chennai' AND location='coimbatore' OR std_age>=22;
SELECT * FROM studentdetails WHERE std_age >=23 AND mark>=485 AND location !='trichy';



CREATE TABLE empdata(
emp_id INT PRIMARY KEY,
emp_name VARCHAR(50) ,
age INT,
salary DECIMAL(10,2) ,
department VARCHAR(20)
);
INSERT INTO empdata (emp_id,emp_name,age,salary,department) VALUES (1,'josh',25,45000,'IT'),(2,'zara',23,50000,'cloud'),(3,'rose',24,34000,'devops'),(4,'jack',23,45000,'cloud'),(5,'sam',22,35000,'IT');
SELECT * FROM empdata;
SELECT MAX(salary) FROM empdata;
SELECT MIN(salary) FROM empdata;
SELECT AVG(salary)FROM empdata;
SELECT SUM(salary)FROM empdata;
SELECT * FROM empdata WHERE salary=(SELECT MAX(salary) FROM empdata)
SELECT department, COUNT(*) AS noofcloumn FROM empdata GROUP BY department;
SELECT age, COUNT(*) AS empage FROM empdata GROUP BY age;
SELECT department, SUM(salary) AS totalsalary FROM empdata GROUP BY department;
SELECT department,  COUNT(*) AS noofemp FROM empdata GROUP BY department ORDER BY noofemp  DESC LIMIT 1;
SELECT department,  COUNT(*) AS noofemp FROM empdata GROUP BY department ORDER BY noofemp  DESC ;
SELECT department,  COUNT(*) AS noofemp FROM empdata GROUP BY department ORDER BY noofemp  ASC ;
SELECT department,  COUNT(*) AS noofemployees FROM empdata GROUP BY department HAVING  noofemployees >1;

CREATE TABLE customerdata(
customer_id INT PRIMARY KEY,
customer_name VARCHAR(50),
state VARCHAR(50),
city VARCHAR(50)
);

CREATE TABLE productinfo(
product_id INT PRIMARY KEY,
product_name VARCHAR(50),
price DECIMAL(10,2)
);

CREATE TABLE orderinfo(
order_id INT PRIMARY KEY,
customer_id INT,
product_id INT,
quantity INT,
FOREIGN KEY (customer_id) REFERENCES customerdata(customer_id),
FOREIGN KEY (product_id) REFERENCES productinfo(product_id)
);

INSERT INTO customerdata VALUES(1,"sam","TN","coimbatore"),(2,"ram","TN","trichy"),(3,"josh","TN","karur"),(4,"vishnu","TN","chennai");
INSERT INTO customerdata VALUES(5,"jeu","TN","selam");
INSERT INTO productinfo VALUES(1,"laptop",50000),(2,"mobile",40000),(3,"mouse",1000),(4,"light",1500);
INSERT INTO orderinfo VALUES(1,1,3,2),(2,3,2,1),(3,2,1,3),(4,4,4,2);
SELECT * FROM customerdata;
SELECT * FROM productinfo;
SELECT * FROM orderinfo;
SELECT  o.order_id, c.customer_name, c.state,c.city,p.product_name ,p.price,o.quantity from orderinfo o 
JOIN customerdata c ON o.customer_id=c.customer_id
JOIN productinfo p ON o.product_id=p.product_id;
SELECT  o.order_id, c.customer_name, c.state,c.city,p.product_name ,p.price,o.quantity FROM customerdata c LEFT JOIN orderinfo o ON o.customer_id=c.customer_id
LEFT JOIN productinfo p ON O.product_id=P.product_id;
SELECT  o.order_id, c.customer_name, c.state,c.city,p.product_name ,p.price,o.quantity FROM customerdata c RIGHT JOIN orderinfo o ON o.customer_id=c.customer_id
RIGHT JOIN productinfo p ON O.product_id=P.product_id;
SELECT  o.order_id, c.customer_name, c.state,c.city,p.product_name ,p.price,o.quantity FROM customerdata c LEFT JOIN orderinfo o ON o.customer_id=c.customer_id
LEFT JOIN productinfo p ON O.product_id=P.product_id
UNION
SELECT  o.order_id, c.customer_name, c.state,c.city,p.product_name ,p.price,o.quantity FROM customerdata c RIGHT JOIN orderinfo o ON o.customer_id=c.customer_id
RIGHT JOIN productinfo p ON O.product_id=P.product_id;
SELECT c.customer_name, SUM(o.quantity) AS totalorderedquantity FROM customerdata c JOIN orderinfo o ON o.customer_id=c.customer_id GROUP BY c.customer_name;
SELECT c.customer_name, SUM(o.quantity*p.price) AS totalamount FROM orderinfo o JOIN customerdata c ON o.customer_id =c.customer_id 
JOIN productinfo ON o.product_id =p.product_id;

--------practice-----------

CREATE TABLE student(
student_id INT PRIMARY KEY,
student_name VARCHAR(50),
city VARCHAR(50)
);

CREATE TABLE course(
course_id INT PRIMARY KEY,
course_name VARCHAR(50),
fees DECIMAL(10,2)
);

CREATE TABLE enrollment(
enrollment_id INT PRIMARY KEY,
student_id INT,
course_id INT,
FOREIGN KEY (student_id) REFERENCES student(student_id),
FOREIGN KEY (course_id) REFERENCES course(course_id)
);
INSERT INTO student Values(1,"david","chennai"),(2,"jack","coimbatore"),(3,"jhon","karur"),(4,"sam","trichy"),(5,"rose","salem");
INSERT INTO course VALUES(1,"java",35000),(2,"python",25000),(3,"cloud",40000),(4,"data science",30000),(5,"AI",50000);
INSERT INTO enrollment  VALUES(1,2,3),(2,4,3),(3,5,2),(4,1,4),(5,3,5);


----------INNER JOIN---------

SELECT e.enrollment_id,s.student_name,s.city,c.course_name,c.fees FROM enrollment e JOIN student s ON e.student_id=s.student_id 
JOIN course c ON e.course_id=c.course_id;
SELECT s.student_name,COUNT(c.course_name) AS noof_total FROM enrollment e JOIN student s ON e.student_id=s.student_id
JOIN course c ON e.course_id=c.course_id WHERE c.course_name="cloud" GROUP BY s.student_name ;

SELECT c.course_name,COUNT(*) FROM enrollment e JOIN course c ON e.course_id=c.course_id GROUP BY c.course_name;
SELECT c.course_name,AVG(c.fees) as total_avg FROM enrollment e JOIN course c ON  e.course_id=c.course_id GROUP BY c.course_name;
SELECT s.city,SUM(c.fees) AS total_fees FROM enrollment e JOIN student s ON e.student_id =s.student_id 
JOIN course c ON e.course_id =c.course_id GROUP BY s.city; 
SELECT s.student_name,c.course_name,c.fees FROM enrollment e JOIN student s ON e.student_id=s.student_id 
JOIN course c ON e.course_id=c.course_id WHERE c.fees>35000;
SELECT c.course_name, COUNT(e.student_id) AS total_students FROM enrollment e JOIN student s ON e.student_id = s.student_id
JOIN course c ON e.course_id = c.course_id GROUP BY c.course_name
HAVING COUNT(e.student_id) > 1;

------LEFT JOIN------

SELECT s.student_id, s.student_name, e.enrollment_id FROM student s LEFT JOIN enrollment e ON s.student_id = e.student_id;

SELECT s.student_name, COUNT(e.course_id) AS total_courses FROM student s LEFT JOIN enrollment e
ON s.student_id = e.student_id GROUP BY s.student_id, s.student_name ORDER BY total_courses DESC;

SELECT s.student_name,SUM(c.fees) AS total_fees FROM student s LEFT JOIN enrollment e ON s.student_id = e.student_id
LEFT JOIN course c ON e.course_id = c.course_id GROUP BY s.student_id, s.student_name HAVING SUM(c.fees) >= 8000
ORDER BY total_fees DESC;

---RIGHT JOIN----

SELECT s.student_id, s.student_name, e.enrollment_id FROM student s RIGHT JOIN enrollment e ON s.student_id = e.student_id;

SELECT s.student_name, COUNT(e.enrollment_id) AS total_enrollments FROM student s RIGHT JOIN enrollment e
ON s.student_id = e.student_id GROUP BY s.student_id, s.student_name ORDER BY total_enrollments DESC;

SELECT c.course_name, COUNT(e.student_id) AS total_students FROM course c RIGHT JOIN enrollment e
ON c.course_id = e.course_id GROUP BY c.course_id, c.course_name HAVING COUNT(e.student_id) > 1
ORDER BY total_students DESC;
