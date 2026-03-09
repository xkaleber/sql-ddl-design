-- from the terminal run:
-- psql < music.sql
-- Edit the schema and break up the songs table. An artists table, an albums table, a producers table, and a songs table.

DROP DATABASE IF EXISTS music;

CREATE DATABASE music;

\c music

CREATE TABLE artists
(
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE albums
(
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  release_date DATE NOT NULL
);

CREATE TABLE producers
(
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE songs
(
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  duration_in_seconds INTEGER NOT NULL,
  release_date DATE NOT NULL,
  album_id INTEGER NOT NULL,
  FOREIGN KEY (album_id) REFERENCES albums(id)
);

-- Junction tables to handle many-to-many relationships between songs and artists, and songs and producers.

CREATE TABLE song_artists
(
  song_id INTEGER NOT NULL,
  artist_id INTEGER NOT NULL,
  PRIMARY KEY (song_id, artist_id),
  FOREIGN KEY (song_id) REFERENCES songs(id),
  FOREIGN KEY (artist_id) REFERENCES artists(id)
);

CREATE TABLE song_producers
(
  song_id INTEGER NOT NULL,
  producer_id INTEGER NOT NULL,
  PRIMARY KEY (song_id, producer_id),
  FOREIGN KEY (song_id) REFERENCES songs(id),
  FOREIGN KEY (producer_id) REFERENCES producers(id)
);

INSERT INTO artists
  (name)
VALUES
  ('Hanson'),
  ('Queen'),
  ('Mariah Carey'),
  ('Boyz II Men'),
  ('Lady Gaga'),
  ('Bradley Cooper'),
  ('Nickelback'),
  ('Jay Z'),
  ('Alicia Keys'),
  ('Katy Perry'),
  ('Juicy J'),
  ('Maroon 5'),
  ('Christina Aguilera'),
  ('Avril Lavigne'),
  ('Destiny''s Child');

INSERT INTO albums
  (name, release_date)
VALUES
  ('Middle of Nowhere', '1997-04-15'),
  ('A Night at the Opera', '1975-10-31'),
  ('Daydream', '1995-11-14'),
  ('A Star is Born Soundtrack', '2018-09-27'),
  ('Silver Side Up', '2001-08-21'),
  ('The Blueprint 3', '2009-10-20'),
  ('Prism', '2013-12-17'),
  ('Hands All Over', '2011-06-21'),
  ('Let Go', '2002-05-14'),
  ('The Writing''s on the Wall', '1999-11-07');

INSERT INTO producers
  (name)
VALUES
  ('Dust Brothers'),
  ('Stephen Lironi'),
  ('Roy Thomas Baker'),
  ('Walter Afanasieff'),
  ('Benjamin Rice'),
  ('Rick Parashar'),
  ('Al Shux'),
  ('Max Martin'),
  ('Cirkut'),
  ('Shellback'),
  ('Benny Blanco'),
  ('The Matrix'),
  ('Darkchild');

INSERT INTO songs
  (title, duration_in_seconds, release_date, album_id)
VALUES
  ('MMMBop', 238, '1997-04-15', 1),
  ('Bohemian Rhapsody', 355, '1975-10-31', 2),
  ('One Sweet Day', 282, '1995-11-14', 3),
  ('Shallow', 216, '2018-09-27', 4),
  ('How You Remind Me', 223, '2001-08-21', 5),
  ('New York State of Mind', 276, '2009-10-20', 6),
  ('Dark Horse', 215, '2013-12-17', 7),
  ('Moves Like Jagger', 201, '2011-06-21', 8),
  ('Complicated', 244, '2002-05-14', 9),
  ('Say My Name', 240, '1999-11-07', 10);

INSERT INTO song_artists
  (song_id, artist_id)
VALUES
  (1, 1), -- MMMBop by Hanson
  (2, 2), -- Bohemian Rhapsody by Queen
  (3, 3), -- One Sweet Day by Mariah Carey
  (3, 4), -- One Sweet Day by Boyz II Men
  (4, 5), -- Shallow by Lady Gaga
  (4, 6), -- Shallow by Bradley Cooper
  (5, 7), -- How You Remind Me by Nickelback
  (6, 8), -- New York State of Mind by Jay Z
  (7, 9), -- Dark Horse by Katy Perry
  (7, 10), -- Dark Horse by Juicy J
  (8, 11), -- Moves Like Jagger by Maroon 5
  (9, 12), -- Complicated by Christina Aguilera
  (9, 13), -- Complicated by Avril Lavigne
  (10, 14); -- Say My Name by Destiny's Child

INSERT INTO song_producers
  (song_id, producer_id)
VALUES
  (1, 1), -- MMMBop produced by Dust Brothers
  (1, 2), -- MMMBop produced by Stephen Lironi
  (2, 3), -- Bohemian Rhapsody produced by Roy Thomas Baker
  (3, 4), -- One Sweet Day produced by Walter Afanasieff
  (4, 5), -- Shallow produced by Benjamin Rice
  (5, 6), -- How You Remind Me produced by Rick Parashar
  (6, 7), -- New York State of Mind produced by Al Shux
  (7, 8), -- Dark Horse produced by Max Martin
  (7, 9), -- Dark Horse produced by Cirkut
  (7, 10), -- Dark Horse produced by Shellback
  (7, 11), -- Dark Horse produced by Benny Blanco
  (8, 12), -- Moves Like Jagger produced by The Matrix
  (9, 8), -- Complicated produced by Max Martin
  (9, 12), -- Complicated produced by The Matrix
  (10, 13); -- Say My Name produced by Darkchild

-- Join to get song details along with artist names and producer names. Use STRING_AGG to concatenate multiple artist names and producer names into a single string for each song.

SELECT
  s.title AS song_title,
  s.duration_in_seconds,
  s.release_date,
  a.name AS album_name,
  STRING_AGG(DISTINCT ar.name, ', ') AS artist_names,
  STRING_AGG(DISTINCT p.name, ', ') AS producer_names
FROM
  songs s
JOIN
  albums a ON s.album_id = a.id
JOIN
  song_artists sa ON s.id = sa.song_id
JOIN
  artists ar ON sa.artist_id = ar.id
JOIN
  song_producers sp ON s.id = sp.song_id
JOIN
  producers p ON sp.producer_id = p.id
GROUP BY
  s.id, a.name;