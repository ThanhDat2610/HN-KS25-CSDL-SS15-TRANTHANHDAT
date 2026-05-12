create database StudentManagement;
use StudentManagement;


CREATE TABLE students (
    student_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    total_debt DECIMAL(10,2) DEFAULT 0
);

CREATE TABLE subjects (
    subject_id VARCHAR(5) PRIMARY KEY,
    subject_name VARCHAR(50) NOT NULL,
    credits INT CHECK (credits > 0)
);

CREATE TABLE grades (
    student_id VARCHAR(5),
    subject_id VARCHAR(5),
    score DECIMAL(4,2) CHECK (score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

CREATE TABLE grade_log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(5),
    old_score DECIMAL(4,2),
    new_score DECIMAL(4,2),
    change_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);
-- cau 1
delimiter //

create trigger tg_check_score
before insert
on grades
for each row
begin

	if new.score < 0 then
		set new.score = 0;
	end if;

	if new.score > 10 then
		set new.score = 10;
	end if;

end //

delimiter ;
-- cau2

start transaction;
insert into students(student_id, full_name)
values ('SV02', 'Ha Bich Ngoc');

update students
set total_debt = 5000000
where student_id = 'SV02';
commit;


select * from students;

-- cau3

delimiter //
create trigger tg_log_grade
before update
on grades
for each row
begin

if old.score <> new.score then
insert into grade_log(student_id, old_score, new_score, change_date)
values(old.student_id, old.score, new.score, now());
end if;
end //
delimiter ;
