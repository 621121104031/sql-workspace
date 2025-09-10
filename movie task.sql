create database movies_db;
use movies;
create table singam1 (actor_id int,actor_name varchar(100));

CREATE TABLE singam2 (actor_id int,actor_name  varchar(100));

CREATE TABLE singam3 (actor_id int,actor_name  varchar(100));

CREATE TABLE retro (actor_id int,actor_name  varchar(100));

-- Singam 1 
insert into singam1 values
(1,'Suriya'),
(2,'Anushka Shetty'),
(3,'Prakash Raj'),
(4,'Vivek'),
(5,'Nassar'),
(6,'Radha Ravi'),
(7,'Manorama'),
(8,'Santhanam'),
(9,'Delhi Ganesh'),
(10,'Sumithra');

-- Singam 2 
insert into singam2 values
(1,'Suriya'),
(2,'Anushka Shetty'),
(11,'Hansika Motwani'),
(12,'Santhanam'),
(13,'Mukesh Rishi'),
(14,'Nassar'),
(15,'Vivek'),
(16,'Kota Srinivasa Rao'),
(17,'Manorama'),
(18,'Krishna');

-- Singam 3
insert into singam3 values
(1,'Suriya'),
(2,'Anushka Shetty'),
(19,'Shruti Haasan'),
(20,'Thakur Anoop Singh'),
(21,'Nassar'),
(22,'Radha Ravi'),
(23,'Soori'),
(24,'Robo Shankar'),
(25,'Sumithra'),
(26,'Manorama');

-- Retro 
insert into retro values
(1,'Suriya'),
(27,'Samantha'),
(28,'Nithya Menen'),
(29,'Saranya Ponvannan'),
(30,'Ajay'),
(31,'Girija'),
(32,'Mime Gopi'),
(33,'Sudha Chandran'),
(34,'Manobala'),
(35,'Nassar');

select a.actor_name
from singam1 a
join singam2 b on a.actor_name = b.actor_name
join singam3 c on a.actor_name = c.actor_name
join retro  d on a.actor_name = d.actor_name; 

SELECT actor_name
FROM retro;
