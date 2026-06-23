-- -- DELIMITER changes the statement end symbol.
delimiter $$


-- Procedure stores and runs multiple SQL statements together.
create procedure addStudent(
student_name varchar(50),
student_gender enum("M", "F"),
student_contact varchar(50),
student_email varchar(50)
)

-- BEGIN starts a block of SQL statements.
begin
 insert into students(student_name, student_gender, student_contact, student_email)
 values (student_name , student_gender , student_contact,student_email); 


end $$
delimiter $$

-- Insert the Values in Student Table using function ;
call addStudent("Aditya", "M", "+91,745747598", "adityamish@gmail.com");


-- Insert the values in Subject Table 
insert into subjects (subject_name)
values("Hindi"), ("Maths"),("English");


-- Insert the Values in Marks table 
insert into marks( student_id , subject_id , marks)
values(1,1,45),(1,2,55),(1,3,76);

insert into marks( student_id , subject_id , marks)
values(2,1,80),(2,2,15),(2,3,72);

insert into marks( student_id , subject_id , marks)
values(3,1,40),(3,2,59),(3,3,90);



SELECT m.mark_id,
       m.marks,
       s.subject_name,
       st.student_name
FROM marks m
JOIN subjects s
    ON m.subject_id = s.subject_id
JOIN students st
    ON m.student_id = st.student_id
ORDER BY m.mark_id;

-- Students Order By  Ascending To Descending Order List in Total Marks
select s.student_id, s.student_name, sum(m.marks) as Total_marks 
from students s join marks m on s.student_id = m.student_id
group by s.student_id, s.student_name order by s.student_id asc ;


-- Students Order By Descending to Ascending Order List in Total Marks
select s.student_id, s.student_name, sum(m.marks) as Total_marks 
from students s join marks m on s.student_id = m.student_id
group by s.student_id, s.student_name order by s.student_id desc;


-- Toppers  1 Rank students 
select s.student_id, s.student_name, sum(m.marks) as Total_marks 
from students s join marks m on s.student_id = m.student_id
group by s.student_id, s.student_name order by s.student_id desc limit 1; 


 -- Topper scores students  List
select s.student_id, s.student_name, sum(m.marks)as Total_marks , avg(m.marks) as Total_avg
from students s join marks m on s.student_id = m.student_id
group by s.student_id, s.student_name order by Total_marks desc ;


-- Total Number of students in class and Total Number of Marks with Count of students;
select s.student_id, s.student_name, sum(m.marks)as 
Total_marks , avg(m.marks) as Total_avg,
count(s.student_name) as Total_students
from students s join marks m 
on s.student_id = m.student_id
group by s.student_id, s.student_name 
order by Total_marks desc ;
