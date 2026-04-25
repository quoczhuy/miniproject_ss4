
create database miniproject;
use miniproject;
create table students(
id int primary key auto_increment,
fullname char(50) not null,
dob date null,
email char(50) not null unique
);

create table teacher(
id int primary key auto_increment,
fullname char(50) not null,
email char(50) not null unique
);

create table courses(
id int primary key auto_increment,
name char(50) not null,
description text,
duration int,
teacherId int,
foreign key (teacherId) references teacher(id)
);

create table Enrollment(
id int primary key auto_increment,
studentId int,
courseId int,
enrollment_date date,
foreign key (studentId) references students(id),
foreign key(courseId) references courses(id)
);

create table score(
id int primary key auto_increment,
studentId int,
courseId int,
between_score float check (between_score>0 and between_score<10),
last_score float check(last_score>0 and last_score <10)
);

insert into students(fullname,dob,email)
values('Huynh Quoc Huy','2007-06-24','huy123@gmail.com'),
('Nguyen Van A','2007-09-21','nva@gmail.com'),
('Tran Thi B','2007-04-12','ttb@gmail.com'),
('Lo Thi C','2007-12-12','ltc@gmail.com'),
('Nguyen Van S','2007-03-06','nvd@gmail.com');

insert into teacher(fullname, email) values 
('Nguyen Van An', 'an.nv@school.edu.vn'),
('Tran Thi Binh', 'binh.tt@school.edu.vn'),
('Le Quang Cuong', 'cuong.lq@school.edu.vn'),
('Pham Minh Duc', 'duc.pm@school.edu.vn'),
('Hoang Lan Anh', 'anh.hl@school.edu.vn');

insert into courses(name, description, duration, teacherId) values 
('SQL Basic', 'Học về truy vấn dữ liệu cơ bản', 10, 1),
('Web Front-end', 'HTML, CSS và JavaScript cơ bản', 15, 2),
('Java Core', 'Lập trình hướng đối tượng với Java', 20, 3),
('Database Design', 'Thiết kế hệ thống CSDL chuẩn hóa', 12, 1),
('Python for AI', 'Lập trình Python ứng dụng AI', 18, 5);

insert into enrollment(studentId, courseId, enrollment_date) values 
(1, 1, '2026-04-01'),
(1, 2, '2026-04-01'),
(2, 1, '2026-04-02'),
(3, 3, '2026-04-05'),
(4, 5, '2026-04-10');

insert into score(studentId, courseId, between_score, last_score) values 
(1, 1, 8.5, 9.0),
(1, 2, 7.0, 8.0),
(2, 1, 6.5, 7.5),
(3, 3, 9.0, 9.5),
(4, 5, 5.5, 6.0);

update students set email = 'huynewemail@gmail.yahoo' where id = 1;

update courses set description = 'Học WEBSITE nâng cao' where id = 2;

update score set last_score = 7.0 where studentId = 4 and courseId = 5;

delete from enrollment where id = 5;

delete from score where studentId = 2 and courseId = 1;

select * from students;
select * from teacher;
select * from courses;
select * from enrollment;
select * from score;