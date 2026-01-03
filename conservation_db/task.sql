-- creating database
create database
  conservation_db;

create table
  rangers (
    ranger_id serial primary key unique not null,
    name varchar(30) not null,
    region varchar(50) not null
  )
insert into
  rangers (name, region)
values
  ('Alice Green', 'Northern Hills'),
  ('Bob White', 'River Delta'),
  ('Carol King', 'Mountain Range')
create table
  species (
    species_id serial primary key unique not null,
    common_name varchar(30) not null,
    scientific_name varchar(30) not null,
    discovery_date date not null,
    conservation_status varchar(30) check (
      conservation_status in ('Endangered', 'Vulnerable')
    ) not null
  )
insert into
  species (
    common_name,
    scientific_name,
    discovery_date,
    conservation_status
  )
values
  (
    'Snow Leopard',
    'Panthera uncia',
    '1775-01-01',
    'Endangered'
  ),
  (
    'Bengal Tiger',
    'Panthera tigris tigris',
    '1758-01-01',
    'Endangered'
  ),
  (
    'Red Panda',
    'Ailurus fulgens',
    '1825-01-01',
    'Vulnerable'
  ),
  (
    'Asiatic Elephant',
    'Elephas maximus indicus',
    '1758-01-01',
    'Endangered'
  )
create table
  sightings (
    sighting_id serial primary key unique not null,
    ranger_id integer references rangers (ranger_id) not null,
    species_id integer references species (species_id) not null,
    location varchar(100) not null,
    sighting_time timestamp not null,
    notes text
  )
INSERT INTO
  sightings (
    species_id,
    ranger_id,
    location,
    sighting_time,
    notes
  )
VALUES
  (
    1,
    1,
    'Peak Ridge',
    '2024-05-10 07:45:00',
    'Camera trap image captured'
  ),
  (
    2,
    2,
    'Bankwood Area',
    '2024-05-12 16:20:00',
    'Juvenile seen'
  ),
  (
    3,
    3,
    'Bamboo Grove East',
    '2024-05-15 09:10:00',
    'Feeding observed'
  ),
  (
    1,
    2,
    'Snowfall Pass',
    '2024-05-18 18:30:00',
    NULL
  );

-- Task 1 : Register a new ranger with provided data with name = 'Derek Fox' and region = 'Coastal Plains'
insert into
  rangers (name, region)
values
  ('Derek Fox', 'Coastal Plains')
  -- Task 2 : Count unique species ever sighted.
select
  count(distinct species_id) as unique_species_count
from
  sightings;

-- Task 3 : Find all sightings where the location includes "Pass"
select
  *
from
  sightings
where
  location like '%Pass%'

  
  -- Task 4 : List each ranger's name and their total number of sightings.

select rangers.name,count(rangers.name) as total_sightings 
  from rangers
 right join sightings
  on rangers.ranger_id = sightings.ranger_id
  group by rangers.name 
 order by rangers.name asc


-- Task 5 : List species that have never been sighted.
select common_name 
  from sightings
  right join species
  on species.species_id = sightings.species_id 
  where sightings.species_id is null


-- Task 6 : Show the most recent 2 sightings. 
select common_name,sighting_time,name
  from sightings 
left join species
  on species.species_id = sightings.species_id
left join rangers
  on rangers.ranger_id = sightings.ranger_id
  order by sighting_time desc limit 2


-- Task 7 :Update all species discovered before year 1800 to have status 'Historic'.



  
-- Task 8 : Label each sighting's time of day as 'Morning', 'Afternoon', or 'Evening'.

  

-- Task 9 : Delete rangers who have never sighted any species
delete rangers.ranger_id
from
  rangers
where
  ranger_id is null in sightings