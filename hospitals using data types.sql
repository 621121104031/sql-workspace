create table hospital(hospital_id INT,hospital_name VARCHAR(100),established_date DATE ,total_beds INT,available_beds INT,rating decimal (5,1),phone_number VARCHAR(15),email VARCHAR(100),adress TEXT,emergency_available BOOLEAN,hospital_type VARCHAR(100),website VARCHAR(100),num_doctors SMALLINT,specialities TEXT);
insert into hospital value(100,"aaa","2020-01-20",250,50,4.6,"8656798985","aaa85g@gmail.com","kallakurichi",true,"private","www.aaaa.com",25,"cardiologist");
insert into hospital value(101,"bbb","2018-05-15",250,50,4.6,"8757458754","bbb62@gmail.com","salem",true,"private","www.bbbb.com",30,"neurologist");
insert into hospital value(102,"ccc","2021-08-22",250,50,4.6,"4596769543","ccc34@gmail.com","chennai",true,"government","www.cccc.com",28,"dermatologist");
insert into hospital value(103,"ddd","2017-12-29",250,50,4.6,"6544567732","ddd76@gmail.com","coimbatore",false,"private","www.dddd.com",40,"orthologist");
select* from hospital;

describe hospital

select * from hospital 
;
select hospital_name,total_beds,available_beds,(total_beds-available_beds) as occupied_beds,
((total_beds-available_beds)/total_beds)*100 as occupancy_percentage
from hospital;

select*from hospital where total_beds>100;
select*from hospital where adress = "chennai";