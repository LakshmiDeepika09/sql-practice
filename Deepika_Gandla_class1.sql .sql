-- class 1 

create table college(
			s_id int,
            f_name varchar(20),
            l_name varchar(20),
            age int,
            email varchar(30),
            dob date,
            contact int
            );
select * from college;

insert into college (s_id,f_name,l_name,age,email,dob,contact) values (1,'Ganla','Deepika',30,'deepika59@gmail.com','2024-11-09',1234);

insert into college (s_id,f_name,l_name,age,email,dob,contact)
	values 
    (2,'magalappagari','Dinesh',25,'Dinesh59@gmail.com','2010-09-16',1434),
    (3,'malappagari','mansi',21,'mansi@123','2020-01-01',234),
    (4,'gandla','Uday',18,'udau@1gamil','2007-08-07',123456),
    (5,'malappagari','kusuma',21,'kusuma@123','2020-01-01',234),
    (4,'gandla','mouthika',18,'mouthka@1gamil','2007-08-07',123456);

update college set f_name='Gandla' where s_id=1;
update college set age=21 where s_id=1;
-- delete value inside the column
update college set f_name=null where s_id=5;

-- delete column in table 
alter table college drop column contact;

-- delect rows 
delete from college where s_id=4;
    
Drop table college;

-- class 2

select * from college;
-- slect age grater than 20
select * from college where age>20;
-- fatch l_name and dob from table 
select l_name,dob from college;
-- fatch the order by age acending and decending
select * from college order by age asc;
select * from college order by age desc;
-- fatch the date where s_id 4 
select * from college where s_id=4;
-- remove duplicate id
select distinct s_id, f_name from college;

-- fatch data using limit
select * from college limit 1;
-- Aggregationl
select count(s_id) as count_of_rows from college;

select sum(s_id) as sum_of_data from college;

select min(age) as minium_age from college;

select max(age) as maximum_age from college;

--- group by
select age, count(age) as age_count from college group by age;
select s_id from college group by s_id;
-- having
select s_id, f_name,L_name,age from college group by 1,2,3,4 having min(age)<22;

select * from college where age in (18,21);  
select * from college where age between 18 and 21;

select * from college where l_name like 'm%';
select * from college where l_name like 'm%i';

select * from college;

-- Subquery--

select * from college where age>(
	select min(age) from college);


DROP TABLE college;

CREATE TABLE college (
    s_id INT PRIMARY KEY,       -- student id as primary key
    f_name VARCHAR(20) NOT NULL,
    l_name VARCHAR(20) NOT NULL,
    age INT,
    email VARCHAR(50) UNIQUE,   -- each student has unique email
    dob DATE,
    contact BIGINT              -- BIGINT (better than INT for phone numbers)
);

INSERT INTO college (s_id, f_name, l_name, age, email, dob, contact) VALUES
(1, 'Deepika', 'Gandla', 20, 'deepika59@gmail.com', '2005-11-09', 9876543210),
(2, 'Dinesh', 'Magalappagari', 25, 'dinesh59@gmail.com', '2000-09-16', 9876543211),
(3, 'Mansi', 'Malappagari', 21, 'mansi123@gmail.com', '2004-01-01', 9876543212),
(4, 'Uday', 'Gandla', 22, 'uday123@gmail.com', '2003-08-07', 9876543213),
(5, 'Kusuma', 'Malappagari', 23, 'kusuma123@gmail.com', '2002-02-15', 9876543214),
(6, 'Mouthika', 'Gandla', 19, 'mouthika123@gmail.com', '2006-07-05', 9876543215);

select * from college;

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    s_id INT,
    course_name VARCHAR(50),
    instructor VARCHAR(30),
    FOREIGN KEY (s_id) REFERENCES college(s_id)
);

INSERT INTO courses (course_id, s_id, course_name, instructor) VALUES
(101, 1, 'Data Science', 'Prof. Rao'),
(102, 2, 'SQL Basics', 'Prof. Sharma'),
(103, 3, 'Python Programming', 'Prof. Singh'),
(104, 4, 'Web Development', 'Prof. Patel'),
(105, 5, 'Machine Learning', 'Prof. Iyer'),
(106, 2, 'Cloud Computing', 'Prof. Rao'); 

select * from courses ;

select a.f_name,a.l_name, b.course_name,b.instructor
from college a
inner join courses b on a.s_id=b.s_id;

select college.f_name,college.l_name, courses.course_name,courses.instructor
from college 
right join courses  on college.s_id=courses.s_id; 

select a.f_name,a.l_name, b.course_name,b.instructor
from college a
left join courses b on a.s_id=b.s_id;

select a.f_name,a.l_name, b.course_name,b.instructor
from college a
left join courses b on a.s_id=b.s_id
union 
select a.f_name,a.l_name, b.course_name,b.instructor
from college a
left join courses b on a.s_id=b.s_id;
