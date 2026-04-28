create database bkt2;
use bkt2;

create table Games (
game_id varchar(5) primary key not null,
game_name varchar(100) unique not null,
genre VARCHAR(50) not null,
developer VARCHAR(100) not null
);

create table Matches (
match_id VARCHAR(5) primary key not null,
game_id varchar(5) not null,
foreign key(game_id) references Games(game_id),
arena_name VARCHAR(50)  not null,
start_time DATETIME,
entry_fee DECIMAL(10, 2) not null
);

create table Players (
player_id VARCHAR(5) primary key not null,
nickname VARCHAR(100) not null,
email VARCHAR(100) UNIQUE,
rank_level VARCHAR(50) not null
);

create table Registrations (
reg_id int auto_increment primary key,
match_id VARCHAR(5) not null,
foreign key (match_id) references Matches(match_id),
player_id varchar(5) not null,
foreign key (player_id) references Players(player_id),
team_name VARCHAR(50) not null,
Registrations_status VARCHAR(20) not null
); 

insert into Games(game_id,game_name,genre,developer)values
('G01','League of Legends','MOBA','Riot'),
('G02','Valorant','FPS','Riot'),
('G03','DOTA 2','MOBA','Valve'),
('G04','CS2','FPS','Valve');

insert into Matches (match_id,game_id,arena_name,start_time,entry_fee)values
('S01','G01','Stadium A','2025-11-10 18:00:00',500000.00),
('S02','G02','Studio B','2025-11-10 20:00:00',300000.00),
('S03','G01','Stadium A','2025-11-11 09:00:00',200000.00),
('S04','G04','Online Server','2025-11-12 14:00:00',150000.00);

insert into Players (player_id,nickname,email,rank_level)values
('P01','Faker','faker@t1.com','Challenger'),
('P02','TenZ','tenz@sentinels.com','Radiant'),
('P03','S1mple','simple@navi.com','Global Elite');

insert into Registrations (reg_id,match_id,player_id,team_name,Registrations_status)values
(1,'S01','P01','T1','Confirmed'),
(2,'S02','P02','Sentinels','Confirmed'),
(3,'S01','P03','NAVI','Canceled'),
(4,'S04','P01','T1','Confirmed'),
(5,'S03','P02','MixTeam','Pending');
-- 3
 SET SQL_SAFE_UPDATES = 0;
update Matches
set entry_fee = entry_fee*1.15
where match_id ='Faker';
-- 4
update Players
set rank_level = 'Legendary'
where nickname ='S01';
-- 5
delete from Registrations
where Registrations_status = 'Canceled';
-- 6
alter table Matches
add constraint entry_fee
check (entry_fee >= 0);
-- 7
alter table Registrations
alter column Registrations_status set default 'Pending';
-- 8
alter table Players
add nationality varchar(50);
-- 9
select *
from Games 
where genre = 'MOBA';
-- 10
select nickname,email
from Players 
where nickname like '%e%';
-- 11
select match_id, arena_name, start_time
from Matches 
order by start_time desc;
-- 12
select *  
from Matches
order by entry_fee asc
limit 3;
-- 13
select game_name, genre
from Games
limit 1,2;
-- 14
update Matches
set entry_fee = entry_fee * 0.8
where arena_name = 'Online Server';
-- 15
update Players
set nickname = upper(nickname);
-- 17
select r.reg_id, p.nickname, g.game_name,r.team_name
from Registrations r
join Players p on r.player_id=p.player_id
join  Matches m on r.match_id = m.match_id
join Games g on m.game_id = g.game_id
where r.Registrations_status ='Confirmed';
-- 18
select g.game_name,m.start_time
from Games g
left join Matches m on g.game_id=m.game_id;
-- 19
SELECT Registrations_status, COUNT(*) AS total_registrations
FROM registrations
GROUP BY Registrations_status;
-- 20
SELECT player_id, COUNT(match_id) AS total_matches
FROM registrations
GROUP BY player_id
HAVING COUNT(match_id) >= 2;
-- 21
SELECT *
FROM Matches
WHERE entry_fee < (
    SELECT AVG(entry_fee)
    FROM Matches
);
-- 22
SELECT DISTINCT p.nickname, p.rank_level
FROM players p
JOIN registrations r ON p.player_id = r.player_id
JOIN matches m ON r.match_id = m.match_id
JOIN games g ON m.game_id = g.game_id
WHERE g.game_name = 'League of Legends';
-- 23
SELECT *
FROM Matches
WHERE start_time >='2025-11-01'
  AND start_time < '2025-12-01'