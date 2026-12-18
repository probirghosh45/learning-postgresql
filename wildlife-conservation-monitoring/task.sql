-- Task Requirements : https://github.com/Apollo-Level2-Web-Dev/B5A2

-- database creation
create database conservation_db;

-- creating table of rangers,species,sightings
create table rangers (
    ranger_id SERIAL PRIMARY KEY,
    name varchar(100) not null,
    region varchar(100) not null
);

create table species (
    species_id serial primary key,
    common_name varchar(100) not null,
    scientific_name varchar(100) not null,
    discovery_date date not null,
    conservation_status varchar(100) not null
);

create table sightings (
    sighting_id serial primary key,
    ranger_id int not null,
    species_id int not null,
    sighting_time timestamp not null,
    location varchar(255) not null,
    notes text,
    FOREIGN KEY (species_id) REFERENCES species (species_id),
    FOREIGN KEY (ranger_id) REFERENCES rangers (ranger_id)
);


 -- data insertion
insert into rangers (name,region) values
 ('Alice Green','Northern Hills'),
 ('Bob White','River Delta'),
 ('Carol King','Mountain Range');

select * from rangers;


insert into species (common_name,scientific_name,discovery_date,conservation_status) values
  ('Snow Leopard','Panthera uncia','1775-01-01','Endangered'),
  ('Bengal Tiger','Panthera tigris tigris','1758-01-01','Endangered'),
  ('Red Panda','Ailurus fulgens','1825-01-01','Vulnerable'),
  ('Asiatic Elephant','Elephas maximus indicus','1758-01-01','Endangered');

select * from species;


insert into sightings (species_id, ranger_id, location, sighting_time, notes) values
    (1, 1, 'Peak Ridge', '2024-05-10 07:45:00', 'Camera trap image captured'),
    (2, 2, 'Bankwood Area', '2024-05-12 16:20:00', 'Juvenile seen'),
    (3, 3, 'Bamboo Grove East', '2024-05-15 09:10:00', 'Feeding observed'),
    (1, 2, 'Snowfall Pass', '2024-05-18 18:30:00', NULL);

select * from sightings;



-- Task 01 : Register a new ranger with provided data with name = 'Derek Fox' and region = 'Coastal Plains'
insert into rangers (name,region) values
('Derek Fox','Coastal Plains');
select * from rangers;
-- delete from rangers
-- where ranger_id = 10

-- select * from species;
-- select * from sightings;
-- delete from sightings
-- where sighting_id in (5,6,7,8);


-- Task 02 : Count unique species ever sighted.
select count (distinct species_id) as unique_species_count from sightings;


--Task 03 : Find all sightings where the location includes "Pass".
select * from sightings where location ilike '%Pass%'


--Task 04 : List each ranger's name and their total number of sightings.
select r.name,count (s.sighting_id) as total_sightings
  from rangers r
join sightings s on r.ranger_id = s.ranger_id
group by r.name
order by name ASC;


--Task 05 : List species that have never been sighted.
-- select * from species
select sp.common_name
from species sp
left join sightings s on sp.species_id = s.species_id
where s.species_id is null;


--Task 06 : Show the most recent 2 sightings.
select sp.common_name, s.sighting_time, r.name
from
    sightings s
    join species sp on s.species_id = sp.species_id
    join rangers r on s.ranger_id = r.ranger_id
order by sighting_time desc
limit 2;






