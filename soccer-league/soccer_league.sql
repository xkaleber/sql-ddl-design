-- This is the soccer league database schema. It includes tables for teams, players, referees, matches, lineups, goals, results and season.

DROP DATABASE IF EXISTS soccer_league;

CREATE DATABASE soccer_league;

\c soccer_league

-- Teams table
CREATE TABLE teams (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    city VARCHAR(255) NOT NULL
);

-- Players table
CREATE TABLE players (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    birthday DATE NOT NULL,
    height INTEGER NOT NULL,
    weight INTEGER NOT NULL,
    current_team_id INTEGER,
    FOREIGN KEY (current_team_id) REFERENCES teams(id)
);

-- Referees table
CREATE TABLE referees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    experience INTEGER NOT NULL
);

-- Season table
CREATE TABLE season (
    id SERIAL PRIMARY KEY,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL
);

-- Matches table
CREATE TABLE matches (
    id SERIAL PRIMARY KEY,
    home_team_id INTEGER,
    away_team_id INTEGER,
    location VARCHAR(255) NOT NULL,
    date DATE NOT NULL,
    start_time TIME NOT NULL,
    season_id INTEGER,
    head_referee_id INTEGER,
    assistant_referee1_id INTEGER,
    assistant_referee2_id INTEGER,
    FOREIGN KEY (home_team_id) REFERENCES teams(id),
    FOREIGN KEY (away_team_id) REFERENCES teams(id),
    FOREIGN KEY (season_id) REFERENCES season(id),
    FOREIGN KEY (head_referee_id) REFERENCES referees(id),
    FOREIGN KEY (assistant_referee1_id) REFERENCES referees(id),
    FOREIGN KEY (assistant_referee2_id) REFERENCES referees(id)
);

-- Lineups table
CREATE TABLE lineups (
    id SERIAL PRIMARY KEY,
    match_id INTEGER,
    team_id INTEGER,
    player_id INTEGER,
    position VARCHAR(255) NOT NULL,
    FOREIGN KEY (match_id) REFERENCES matches(id),
    FOREIGN KEY (team_id) REFERENCES teams(id),
    FOREIGN KEY (player_id) REFERENCES players(id)
);

-- Goals table
CREATE TABLE goals (
    id SERIAL PRIMARY KEY,
    match_id INTEGER,
    player_id INTEGER,
    goals_scored INTEGER NOT NULL,
    FOREIGN KEY (match_id) REFERENCES matches(id),
    FOREIGN KEY (player_id) REFERENCES players(id)
);

-- Results table
CREATE TABLE results (
    id SERIAL PRIMARY KEY,
    match_id INTEGER,
    team_id INTEGER,
    goals_scored INTEGER NOT NULL,
    result VARCHAR(255) CHECK (result IN ('win', 'loss', 'draw')) NOT NULL,
    FOREIGN KEY (match_id) REFERENCES matches(id),
    FOREIGN KEY (team_id) REFERENCES teams(id)
);

-- Insert some sample data into the teams table
INSERT INTO teams (name, city) VALUES ('Red Warriors', 'New York');
INSERT INTO teams (name, city) VALUES ('Blue Knights', 'Los Angeles');
INSERT INTO teams (name, city) VALUES ('Green Giants', 'Chicago');
INSERT INTO teams (name, city) VALUES ('Yellow Tigers', 'Houston');
INSERT INTO teams (name, city) VALUES ('Purple Panthers', 'Phoenix');

-- Insert some sample data into the players table
INSERT INTO players (name, birthday, height, weight, current_team_id) 
    VALUES ('John Doe', '1990-01-01', 180, 75, 1);

INSERT INTO players (name, birthday, height, weight, current_team_id) 
    VALUES ('Jane Smith', '1992-02-02', 165, 60, 2);

INSERT INTO players (name, birthday, height, weight, current_team_id) 
    VALUES ('Bob Brown', '1988-03-03', 190, 85, 3);

INSERT INTO players (name, birthday, height, weight, current_team_id) 
    VALUES ('Alice Green', '1995-04-04',  170, 65, 4);

INSERT INTO players (name, birthday, height, weight, current_team_id) 
    VALUES ('Charlie Black', '1991-05-05', 185, 80, 5);

-- Insert some sample data into the referees table
INSERT INTO referees (name, experience) VALUES ('Referee A', 10);
INSERT INTO referees (name, experience) VALUES ('Referee B', 5);
INSERT INTO referees (name, experience) VALUES ('Referee C', 8);
INSERT INTO referees (name, experience) VALUES ('Referee D', 12);
INSERT INTO referees (name, experience) VALUES ('Referee E', 7);

-- Insert some sample data into the season table
INSERT INTO season (start_date, end_date) VALUES ('2024-01-01', '2024-12-31');

-- Insert some sample data into the matches table
INSERT INTO matches (home_team_id, away_team_id, location, date, start_time, season_id, head_referee_id, assistant_referee1_id, assistant_referee2_id) 
    VALUES (1, 2, 'New York', '2024-01-15', '15:00', 1, 1, 2, 3);

INSERT INTO matches (home_team_id, away_team_id, location, date, start_time, season_id, head_referee_id, assistant_referee1_id, assistant_referee2_id) 
    VALUES (3, 4, 'Chicago', '2024-02-20', '18:00', 1, 4, 5, 1);

INSERT INTO matches (home_team_id, away_team_id, location, date, start_time, season_id, head_referee_id, assistant_referee1_id, assistant_referee2_id) 
    VALUES (5, 1, 'Phoenix', '2024-03-10', '20:00', 1, 2, 3, 4);

INSERT INTO matches (home_team_id, away_team_id, location, date, start_time, season_id, head_referee_id, assistant_referee1_id, assistant_referee2_id) 
    VALUES (2, 3, 'Los Angeles', '2024-04-05', '17:00', 1, 3, 4, 5);

INSERT INTO matches (home_team_id, away_team_id, location, date, start_time, season_id, head_referee_id, assistant_referee1_id, assistant_referee2_id) 
    VALUES (4, 5, 'Houston', '2024-05-25', '19:00', 1, 5, 1, 2);     

-- Insert some sample data into the lineups table
INSERT INTO lineups (match_id, team_id, player_id, position) VALUES (1, 1, 1, 'Forward');
INSERT INTO lineups (match_id, team_id, player_id, position) VALUES (1, 2, 2, 'Midfielder');
INSERT INTO lineups (match_id, team_id, player_id, position) VALUES (2, 3, 3, 'Defender');
INSERT INTO lineups (match_id, team_id, player_id, position) VALUES (2, 4, 4, 'Goalkeeper');
INSERT INTO lineups (match_id, team_id, player_id, position) VALUES (3, 5, 5, 'Forward');

-- Insert some sample data into the goals table
INSERT INTO goals (player_id, match_id, goals_scored) VALUES (1, 1, 2);
INSERT INTO goals (player_id, match_id, goals_scored) VALUES (2, 1, 1);
INSERT INTO goals (player_id, match_id, goals_scored) VALUES (3, 2, 1);
INSERT INTO goals (player_id, match_id, goals_scored) VALUES (4, 2, 0);
INSERT INTO goals (player_id, match_id, goals_scored) VALUES (5, 3, 3);

-- Insert some sample data into the results table
INSERT INTO results (match_id, team_id, goals_scored, result) VALUES (1, 1, 2, 'win');
INSERT INTO results (match_id, team_id, goals_scored, result) VALUES (1, 2, 1, 'loss');
INSERT INTO results (match_id, team_id, goals_scored, result) VALUES (2, 3, 1, 'win');
INSERT INTO results (match_id, team_id, goals_scored, result) VALUES (2, 4, 0, 'loss');
INSERT INTO results (match_id, team_id, goals_scored, result) VALUES (3, 5, 3, 'win');
INSERT INTO results (match_id, team_id, goals_scored, result) VALUES (3, 1, 0, 'loss');
INSERT INTO results (match_id, team_id, goals_scored, result) VALUES (4, 2, 2, 'win');
INSERT INTO results (match_id, team_id, goals_scored, result) VALUES (4, 3, 1, 'loss');
INSERT INTO results (match_id, team_id, goals_scored, result) VALUES (5, 4, 0, 'loss');
INSERT INTO results (match_id, team_id, goals_scored, result) VALUES (5, 5, 1, 'win'); 

