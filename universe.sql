--
-- PostgreSQL database dump
--

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

-- Erase if that already exist
DROP TABLE IF EXISTS moon;
DROP TABLE IF EXISTS planet;
DROP TABLE IF EXISTS star;
DROP TABLE IF EXISTS galaxy;
DROP TABLE IF EXISTS galaxy_type;

-- 1. Table galaxy_type
CREATE TABLE galaxy_type (
    galaxy_type_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT
);

INSERT INTO galaxy_type (name, description) VALUES 
('Spiral', 'Berbentuk piringan dengan lengan spiral'),
('Elliptical', 'Berbentuk bola lonjong'),
('Irregular', 'Tidak memiliki struktur tetap');

-- 2. Table galaxy
CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    distance_from_earth NUMERIC NOT NULL,
    has_black_hole BOOLEAN NOT NULL,
    description TEXT
);

INSERT INTO galaxy (name, age_in_millions_of_years, distance_from_earth, has_black_hole) VALUES 
('Milky Way', 13600, 0, TRUE),
('Andromeda', 10000, 2.5, TRUE),
('Triangulum', 12000, 2.7, FALSE),
('Sombrero', 13000, 29.3, TRUE),
('Whirlpool', 400, 23.0, TRUE),
('Black Eye', 13000, 17.0, TRUE);

-- 3. Table star
CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    galaxy_id INT REFERENCES galaxy(galaxy_id) NOT NULL,
    name VARCHAR(50) UNIQUE NOT NULL,
    mass_relative_to_sun INT NOT NULL,
    is_main_sequence BOOLEAN NOT NULL,
    star_type VARCHAR(50)
);

INSERT INTO star (galaxy_id, name, mass_relative_to_sun, is_main_sequence) VALUES 
(1, 'Sun', 1, TRUE),
(1, 'Alpha Centauri', 1, TRUE),
(1, 'Sirius', 2, TRUE),
(2, 'Andromeda Star A', 3, TRUE),
(2, 'Andromeda Star B', 5, FALSE),
(3, 'Triangulum Star 1', 1, TRUE);

-- 4. Table planet
CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    star_id INT REFERENCES star(star_id) NOT NULL,
    name VARCHAR(50) UNIQUE NOT NULL,
    has_life BOOLEAN NOT NULL,
    is_spherical BOOLEAN NOT NULL,
    orbital_period_days INT
);

INSERT INTO planet (star_id, name, has_life, is_spherical, orbital_period_days) VALUES 
(1, 'Mercury', FALSE, TRUE, 88),
(1, 'Venus', FALSE, TRUE, 225),
(1, 'Earth', TRUE, TRUE, 365),
(1, 'Mars', FALSE, TRUE, 687),
(1, 'Jupiter', FALSE, TRUE, 4333),
(1, 'Saturn', FALSE, TRUE, 10759),
(1, 'Uranus', FALSE, TRUE, 30687),
(1, 'Neptune', FALSE, TRUE, 60190),
(2, 'Alpha P1', FALSE, TRUE, 100),
(2, 'Alpha P2', FALSE, TRUE, 200),
(3, 'Sirius P1', FALSE, TRUE, 50),
(4, 'Andromeda P1', FALSE, TRUE, 500);

-- 5. Table moon
CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    planet_id INT REFERENCES planet(planet_id) NOT NULL,
    name VARCHAR(50) UNIQUE NOT NULL,
    radius_km INT NOT NULL,
    is_geologically_active BOOLEAN NOT NULL
);

INSERT INTO moon (planet_id, name, radius_km, is_geologically_active) VALUES 
(3, 'Moon', 1737, FALSE),
(4, 'Phobos', 11, FALSE),
(4, 'Deimos', 6, FALSE),
(5, 'Io', 1821, TRUE),
(5, 'Europa', 1560, TRUE),
(5, 'Ganymede', 2634, FALSE),
(5, 'Callisto', 2410, FALSE),
(6, 'Mimas', 198, FALSE),
(6, 'Enceladus', 252, TRUE),
(6, 'Tethys', 531, FALSE),
(6, 'Dione', 561, FALSE),
(6, 'Rhea', 763, FALSE),
(6, 'Titan', 2574, TRUE),
(6, 'Iapetus', 734, FALSE),
(7, 'Ariel', 578, FALSE),
(7, 'Umbriel', 584, FALSE),
(7, 'Titania', 788, FALSE),
(7, 'Oberon', 761, FALSE),
(7, 'Miranda', 235, FALSE),
(8, 'Triton', 1353, TRUE);
