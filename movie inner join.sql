create database movie_db;
use movie_db;

create table movies(movie_id int,movie_name varchar(100));
create table acters(acter_id int,acter_name varchar(100));
create table movie_acters(acter_id int,acter_name varchar(100));

insert into movies values(1,'Ghajini'),(2,'Singam'),(3,'24'),(4,'Soorarai Pottru'),(5,'Kaakha Kaakha');
insert into acters values(1,'surya'), (2,'Asin'), (3,'Nayanthara'), (4,'Pradeep Rawat'), (5,'Manobala'),
(6,'Kalabhavan Mani'), (7,'Ramesh Khanna'), (8,'Sathyan'), (9,'Chitra Lakshmanan'), (10,'Vaiyapuri');
insert into acters values(11,'surya'), (12,'Anushka Shetty'), (13,'Nassar'), (14,'Radha Ravi'), (15,'Vivek'),
(16,'Manorama'), (17,'Santhanam'), (18,'Delhi Ganesh'), (19, 'Yuvan Shankar Raja'), (20, 'Kovai Sarala');
insert into acters values(21, 'surya'), (22, 'Samantha'), (23, 'Nithya Menen'), (24, 'Ajay'), (25, 'Girija'),
(26, 'Sathyan'), (27, 'RJ Balaji'), (28,'Mohan Raman'), (29,'Kiran'), (30,'Mime Gopi');
insert into acters values(31, 'surya'), (32, 'Aparna Balamurali'), (33, 'Urvashi'), (34, 'Karunas'), (35, 'Vivek Prasanna'),
(36, 'Achyuth Kumar'), (37, 'Kaali Venkat'), (38,'Vinodhini Vaidyanathan'), (39,'Mohan Babu'), (40, 'Krishnakumar');
insert into acters values(41, 'surya'), (42, 'Jyothika'), (43,'Vivek'), (44,'Devadarshini'), (45, 'Kalabhavan Mani'),
(46,'Rajesh'), (47,'Ramesh Khanna'), (48,'Sathyan'), (49,'Sudha Chandran'), (50,'Manobala');

insert into movie_acters values (1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10);
insert into movie_acters values(2,11),(2,12),(2,13),(2,14),(2,15),(2,16),(2,17),(2,18),(2,19),(2,20);
insert into movie_acters values(3,21),(3,22),(3,23),(3,24),(3,25),(3,26),(3,27),(3,28),(3,29),(3,30);
insert into movie_acters values (4,31),(4,32),(4,33),(4,34),(4,35),(4,36),(4,37),(4,38),(4,39),(4,40);
insert into movie_acters values(5,41),(5,42),(5,43),(5,44),(5,45),(5,46),(5,47),(5,48),(5,49),(5,50);

drop table movie_acters;
create table movie_acters (movie_id int, acter_id int);

select a.acter_id, a.acter_name, ma.movie_id from acters a inner join movie_acters ma ON a.acter_id = ma.acter_id;
select a.acter_name from acters a inner join movie_acters ma on a.acter_id = ma.acter_id where ma.movie_id in
 (select movie_id from movies where movie_name like 'K%');
 
 
select movie_name
from movies
where movie_name REGEXP '(.)\\1';

select acter_name
from acters
where acter_name REGEXP '(.)\\1';
