-- from the terminal run:
-- psql < air_traffic.sql
-- Break up the tickets table. A passengers table, an airlines table, a locations table, a flights table, and a tickets table.

DROP DATABASE IF EXISTS air_traffic;

CREATE DATABASE air_traffic;

\c air_traffic

CREATE TABLE passengers
(
  id SERIAL PRIMARY KEY,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL
);

CREATE TABLE airlines
(
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE locations
(
  id SERIAL PRIMARY KEY,
  city TEXT NOT NULL,
  country TEXT NOT NULL
);

CREATE TABLE flights
(
  id SERIAL PRIMARY KEY,
  departure TIMESTAMP NOT NULL,
  arrival TIMESTAMP NOT NULL,
  airline_id INTEGER NOT NULL,
  from_location_id INTEGER NOT NULL,
  to_location_id INTEGER NOT NULL,
  FOREIGN KEY (airline_id) REFERENCES airlines(id),
  FOREIGN KEY (from_location_id) REFERENCES locations(id),
  FOREIGN KEY (to_location_id) REFERENCES locations(id)
);

CREATE TABLE tickets
(
  id SERIAL PRIMARY KEY,
  passenger_id INTEGER NOT NULL,
  flight_id INTEGER NOT NULL,
  seat TEXT NOT NULL,
  FOREIGN KEY (passenger_id) REFERENCES passengers(id),
  FOREIGN KEY (flight_id) REFERENCES flights(id)
);

INSERT INTO passengers
  (first_name, last_name)
VALUES
  ('Jennifer', 'Finch'),
  ('Thadeus', 'Gathercoal'),
  ('Sonja', 'Pauley'),
  ('Waneta', 'Skeleton'),
  ('Berkie', 'Wycliff'),
  ('Alvin', 'Leathes'),
  ('Cory', 'Squibbes');

INSERT INTO airlines
  (name)
VALUES
  ('United'),
  ('British Airways'),
  ('Delta'),
  ('TUI Fly Belgium'),
  ('Air China'),
  ('American Airlines'),
  ('Avianca Brasil');

INSERT INTO locations
  (city, country)
VALUES
  ('Washington DC', 'United States'),
  ('Seattle', 'United States'),
  ('Tokyo', 'Japan'),
  ('London', 'United Kingdom'),
  ('Los Angeles', 'United States'),
  ('Las Vegas', 'United States'),
  ('Mexico City', 'Mexico'),
  ('Paris', 'France'),
  ('Casablanca', 'Morocco'),
  ('Dubai', 'UAE'),
  ('Beijing', 'China'),
  ('New York', 'United States'),
  ('Charlotte', 'United States'),
  ('New Orleans', 'United States'),
  ('Sao Paolo', 'Brazil'),
  ('Santiago', 'Chile');

INSERT INTO flights
  (departure, arrival, airline_id, from_location_id, to_location_id)
VALUES
  ('2018-04-08 09:00:00', '2018-04-08 12:00:00', 1, 1, 2), -- United flight from Washington DC to Seattle
  ('2018-12-19 12:45:00', '2018-12-19 16:15:00', 2, 3, 4), -- British Airways flight from Tokyo to London
  ('2018-01-02 07:00:00', '2018-01-02 08:03:00', 3, 5, 6), -- Delta flight from Los Angeles to Las Vegas
  ('2018-04-15 16:50:00', '2018-04-15 21:00:00', 3, 2, 7), -- Delta flight from Seattle to Mexico City
  ('2018-08-01 18:30:00', '2018-08-01 21:50:00', 4, 8, 9), -- TUI Fly Belgium flight from Paris to Casablanca 
  ('2018-10-31 01:15:00', '2018-10-31 12:55:00', 5, 10, 11), -- Air China flight from Dubai to Beijing
  ('2019-02-06 06:00:00', '2019-02-06 07:47:00', 1, 12, 13), -- United flight from New York to Charlotte
  ('2018-12-22 14:42:00', '2018-12-22 15:56:00', 6, 14, 15), -- American Airlines flight from Cedar Rapids to Chicago
  ('2019-02-06 16:28:00', '2019-02-06 19:18:00', 6, 13, 14), -- American Airlines flight from Charlotte to New Orleans
  ('2019-01-20 19:30:00', '2019-01-20 22:45:00', 7, 15, 16); -- Avianca Brasil flight from Sao Paolo to Santiago

INSERT INTO tickets
  (passenger_id, flight_id, seat)
VALUES
  (1, 1, '12A'), -- Jennifer Finch on United flight from Washington DC to Seattle
  (2, 2, '7B'), -- Thadeus Gathercoal on British Airways flight from Tokyo to London
  (3, 3, '14C'), -- Sonja Pauley on Delta flight from Los Angeles to Las Vegas
  (4, 4, '3D'), -- Waneta Skeleton on Delta flight from Seattle to Mexico City
  (5, 5, '9F'), -- Berkie Wycliff on TUI Fly Belgium flight from Paris to Casablanca 
  (6, 6, '1A'), -- Alvin Leathes on Air China flight from Dubai to Beijing
  (7, 7, '22B'); -- Cory Squibbes on United flight from New York to Charlotte

-- Join to get ticket details along with passenger names, airline names, and flight details. Use JOINs to combine the relevant tables and get all the necessary information in a single query.

SELECT
  p.first_name,
  p.last_name,
  a.name AS airline_name,
  f.departure,
  f.arrival,
  l_from.city AS from_city,
  l_from.country AS from_country,
  l_to.city AS to_city,
  l_to.country AS to_country,
  t.seat
FROM tickets t
JOIN passengers p ON t.passenger_id = p.id
JOIN flights f ON t.flight_id = f.id
JOIN airlines a ON f.airline_id = a.id
JOIN locations l_from ON f.from_location_id = l_from.id
JOIN locations l_to ON f.to_location_id = l_to.id;