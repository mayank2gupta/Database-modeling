create table theatre (
	id int primary key,
	name varchar(20),
	address varchar(30),
	contact bigint(10)
);

create table movie (
	name varchar(20) primary key,
	runtime int(3),
	release_date date
);


create table shows (
	theatre_id int,
	movie_name varchar(20),
	show_date date,
	show_time time,
	available_seats int(2)
);

alter table shows add constraint primary key (theatre_id, movie_name, show_date, show_time)

insert into theatre values
(1, 'PVR', 'Gandhi Nagar', '9876235467'),
(2, 'Wave', 'RDC', '9876235468'),
(3, 'Cinepolis', 'Rajnagar', '9876235469'),
(4, 'Rajhans', 'Gaurcity', '9876235460')

insert into movie values
('Dhurandhar', 180, '2026-01-20'),
('Assi', 190, '2026-02-21'),
('Border 2', 210, '2026-02-28'),
('Mardaani 3', 200, '2026-01-20')

insert into shows values
(1, 'Dhurandar', '2026-02-22', '09:00:00', 10),
(1, 'Assi', '2026-02-22', '09:00:00', 10),
(1, 'Border 2', '2026-02-22', '09:00:00', 10),
(1, 'Mardaani 3', '2026-02-22', '09:00:00', 10),
(1, 'Dhurandar', '2026-02-22', '10:00:00', 10),
(1, 'Assi', '2026-02-22', '10:00:00', 10),
(1, 'Border 2', '2026-02-22', '10:00:00', 20),
(1, 'Mardaani 3', '2026-02-22', '10:00:00', 10),
(1, 'Dhurandar', '2026-02-23', '09:00:00', 30),
(1, 'Assi', '2026-02-23', '09:00:00', 10),
(1, 'Border 2', '2026-02-23', '09:00:00', 50),
(1, 'Mardaani 3', '2026-02-23', '09:00:00', 10),
(1, 'Dhurandar', '2026-02-23', '11:00:00', 05),
(1, 'Assi', '2026-02-23', '11:00:00', 10),
(1, 'Border 2', '2026-02-23', '11:00:00', 10),
(1, 'Mardaani 3', '2026-02-23', '11:00:00', 07),

(2, 'Dhurandar', '2026-02-22', '09:00:00', 10),
(2, 'Assi', '2026-02-22', '09:00:00', 10),
(2, 'Border 2', '2026-02-22', '09:00:00', 10),
(2, 'Mardaani 3', '2026-02-22', '09:00:00', 10),
(2, 'Dhurandar', '2026-02-22', '10:00:00', 10),
(2, 'Assi', '2026-02-22', '10:00:00', 10),
(2, 'Border 2', '2026-02-22', '10:00:00', 20),
(2, 'Mardaani 3', '2026-02-22', '10:00:00', 10),
(2, 'Dhurandar', '2026-02-23', '09:00:00', 30),
(2, 'Assi', '2026-02-23', '09:00:00', 10),
(2, 'Border 2', '2026-02-23', '09:00:00', 50),
(2, 'Mardaani 3', '2026-02-23', '09:00:00', 10),
(2, 'Dhurandar', '2026-02-23', '11:00:00', 05),
(2, 'Assi', '2026-02-23', '11:00:00', 10),
(2, 'Border 2', '2026-02-23', '11:00:00', 10),
(2, 'Mardaani 3', '2026-02-23', '11:00:00', 07)



select s.movie_name, t.name as theatre, s.show_date ,s.show_time as start_time
from shows s inner join theatre t on s.theatre_id = t.id 
where s.show_date >= '2026-02-22' and t.name = 'PVR'
order by s.show_date 