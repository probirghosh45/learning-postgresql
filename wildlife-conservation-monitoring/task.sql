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
