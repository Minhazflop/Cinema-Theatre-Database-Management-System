Create database Cinema_Theatre ;
use Cinema_Theatre;

create table Theatre 
(theatre_id int primary key,
name varchar (50) not null, 
location char (20) not null , 
capacity int not null check (capacity>0)  
);
insert into Theatre values 
(1,'Star Cineplex','Basundhara',300),
(2,'BlockBuster','Basundhara',400),
(3,'Star Cineplex-SKS','Mohakhali',400),
(4,'Star Cineplex-Shamoli','Shamoli',300),
(5,'Star Cineplex-Sony','Mirpur',350),
(6,'Star Cineplex-Shimanto Square','Dhanmondi',300),
(7,'Bolaka Cinemahall','Dhanmomdi',250),
(8,'Anondo Cinemahall','Farmgate',200),
(9,'Purnima Cinemahall','Mirpur',200),
(10,'Modhumita Cinemahall','Motijhil',200);
select * from Theatre

create table Movie
(
movie_id int primary key, 
title varchar (50) not null, 
genre varchar (20) not null, 
duration varchar (50) not null
);

insert into Movie values
(1000, 'Mission Impossible', 'Action', '2hrs 50 mins'),
(2000, 'The Nun' , 'Horor', '2hrs 30mins'),
(3000, 'The Hangover', 'Comedy', '2hrs 40mins'),
(4000, 'Junglebook', 'Adventure' , '2hr 40 mins'),
(5000, 'Jawan', 'Action', '2hrs 20 mins'),
(6000, 'Titanic' , 'Romantic', '2hrs 30mins'),
(7000, 'Hawa', 'Thriller', '2hrs 40mins'),
(8000, 'Sujon Majhi', 'Drama' , '2hr 40 mins'),
(9000, 'Dhaka Attack', 'Action' , '2hr 40 mins'),
(10100, 'Surongo', 'Thriller' , '2hr 40 mins');
select * from Movie

create table Theatre_Movie (
  theatre_id int ,
  movie_id int ,
  primary key (theatre_id, movie_id),
  foreign key (theatre_id) references Theatre(theatre_id) on delete cascade on update cascade,
  foreign key (movie_id) references Movie(movie_id) on delete cascade on update cascade
);

insert into theatre_movie values
(1,1000),
(2,2000),
(3,3000),
(4,4000),
(5,5000),
(6,6000),
(7,7000),
(8,8000),
(1,2000),
(2,3000),
(4,1000),
(5,4000),
(6,7000),
(9,10100),
(10,9000),
(9,9000);


create table Showtime (
  showtime_id int primary key,
  start_time varchar(10) not null,
  end_time varchar(10) not null,
  date varchar(50) not null,
  theatre_id int,
  movie_id int ,
  foreign key (theatre_id) references Theatre(theatre_id) on delete cascade on update cascade,
  foreign key (movie_id) references Movie(movie_id) on delete cascade on update cascade
);
insert into showtime values
(111, '9:30 am', '12:30 pm','2023-11-20' ,  1 , 1000),
(222, '2:30 pm', '5:30 pm','2023-11-20' ,  2 , 2000),
(333, '9:30 am', '12:20 pm','2023-11-20' ,  3 , 3000),
(444, '9:30 am', '12:20 pm','2023-11-20' ,  4 , 4000),
(555, '9:30 am', '12:20 pm','2023-11-20' ,  5 , 5000),
(666, '9:30 am', '12:30 pm','2023-11-20' ,  6 , 6000),
(777, '9:30 am', '12:25 pm','2023-11-20' ,  7 , 7000),
(888, '9:30 am', '12:25 pm','2023-11-20' ,  8 , 8000),
(999, '2:30 pm', '05:20 pm','2023-11-20' ,  1 , 2000),
(1010, '7:30 pm', '10:30 pm','2023-11-20' ,  2 , 3000),
(1111, '2:30 pm', '05:20 pm','2023-11-20' ,  4 , 1000),
(1212, '1:30 pm', '4:30 pm','2023-11-20' ,  5 , 4000),
(1313, '9:30 am', '12:30 pm','2023-11-20' ,  6 , 7000),
(1414, '9:30 am', '12:30 pm','2023-11-20' ,  9 , 10100),
(1515, '9:30 am', '12:30 pm','2023-11-20' ,  10 , 9000),
(1616, '9:30 am', '12:30 pm','2023-11-20' ,  9 , 9000);

create table Customer
(
  contact_number varchar(30) primary key,
  name varchar (20),
  email varchar (30),
  number_of_tickets int check (number_of_tickets > 0)
);
insert into Customer values
  ('+880123456789', 'Rahim', 'rahim@gmail.com', 2),
  ('+880987654321', 'Karim', 'karim@gmail.com', 4),
  ('+880111222333', 'Jahanara', 'jahanara@gmail.com', 3),
  ('+880444555666', 'Nur', 'nur@gmail.com', 2),
  ('+880777888999', 'Ayesha', 'ayesha@gmail.com', 3),
  ('+880666777888', 'Farid', 'farid@gmail.com', 4),
  ('+880999000111', 'Hasan', 'hasan@gmail.com', 3),
  ('+8801796581948', 'Minhaz', 'minhaz@gmail.com', 3),
  ('+8801711958487', 'Mizan', 'mizan@gmail.com', 3),
  ('+8801714987420', 'Nahar', 'nahar@gmail.com', 3),
  ('+880222333444', 'Mina', 'mina@gmail.com', 5);
  Create table tickets
(
code int primary key, 
price int not null,
 seat_number char(50) unique not null,
 contact_number varchar(30) not null,
 showtime_id int ,
 foreign key (showtime_id) references Showtime(showtime_id) on delete cascade on update cascade, 
 foreign key (contact_number) references Customer(contact_number) on delete cascade on update cascade 
); 
insert into Tickets values 
  (1, 600, 'A1 A2', '+880123456789', 111),
  (2, 1200, 'B1 B2 B3 B4', '+880987654321', 222),
  (3, 900, 'C1 C2 C3', '+880111222333', 333),
  (4, 600, 'D7,D8', '+880444555666', 444),
  (5, 900, 'E4 E5 E6', '+880777888999', 555),
  (6, 1200, 'F10 F11 F12 F13', '+880666777888', 666),
  (7, 950, 'G13 G14 G15', '+880999000111', 777),
  (8,750,'Z1 Z2 Z3','+8801796581948', 1414),
  (9,750,'K1 K2 K3','+8801711958487', 1515),
  (10,750,'L1 L2 L3','+8801796581948', 1616),
  (11, 1500, 'H10 H11 H12 H13 H14 H15', '+880222333444', 888);

 select contact_number, name, sum(number_of_tickets) as total_tickets_purchased
from Customer
group by contact_number, name;

select t.code, t.price, t.seat_number, c.name as customer_name, c.contact_number, s.start_time, s.end_time, m.title as movie_title
from Tickets t
join Customer c on t.contact_number = c.contact_number
join Showtime s on t.showtime_id = s.showtime_id
join Movie m on s.movie_id = m.movie_id;

select m.title as movie_title, t.name as theatre_name
from Movie m, Theatre t, Showtime s
where m.movie_id = s.movie_id and t.theatre_id = s.theatre_id;

select name,contact_number
from Customer 
where number_of_tickets > 3;



select c.name, c.contact_number, t.price, t.seat_number
from Customer c, Tickets t, Showtime s, Movie m
where c.contact_number = t.contact_number
 and t.showtime_id = s.showtime_id
  and s.movie_id = m.movie_id
  and m.title = 'The nun';

select m.title as movie_title, t.name as theatre_name, t.location
from Movie m
join Showtime s on m.movie_id = s.movie_id
join Theatre t on s.theatre_id = t.theatre_id
where t.location = (
    select location 
    from Theatre 
    where name = 'Star Cineplex'
);
select c.name , c.contact_number, m.title, t.price
from Customer c
join Tickets t on c.contact_number = t.contact_number
join Showtime s on t.showtime_id = s.showtime_id
join Movie m on s.movie_id = m.movie_id
where s.theatre_id in (
    select theatre_id 
    from Theatre 
    where capacity > 300
);
select * from Theatre;
select name,capacity 
from Theatre 
where Theatre.name='Bolaka Cinemahall';

update Theatre
set capacity = 400
where name = 'Bolaka Cinemahall';

select * from tickets
delete from Tickets
where showtime_id=111;
select * from tickets;
