-- This is the craigslist database schema. It includes tables for users, posts, regions and categories.

DROP DATABASE IF EXISTS craigslist;

CREATE DATABASE craigslist;

\c craigslist

-- Regions table
CREATE TABLE regions (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE
);

-- Users table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    preferred_region_id INTEGER,
    FOREIGN KEY (preferred_region_id) REFERENCES regions(id)
);

-- Categories table
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE
);

-- Posts table
CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    text TEXT NOT NULL,
    location VARCHAR(255) NOT NULL,
    user_id INTEGER,
    region_id INTEGER,
    category_id INTEGER,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (region_id) REFERENCES regions(id),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- Insert some sample data into the regions table
INSERT INTO regions (name) VALUES ('New York');
INSERT INTO regions (name) VALUES ('Los Angeles');
INSERT INTO regions (name) VALUES ('Chicago');
INSERT INTO regions (name) VALUES ('Houston');
INSERT INTO regions (name) VALUES ('Phoenix');

-- Insert some sample data into the categories table
INSERT INTO categories (name) VALUES ('For Sale');
INSERT INTO categories (name) VALUES ('Housing');
INSERT INTO categories (name) VALUES ('Jobs');
INSERT INTO categories (name) VALUES ('Services');
INSERT INTO categories (name) VALUES ('Community');

-- Insert some sample data into the users table
INSERT INTO users (username, password, preferred_region_id) VALUES ('john_doe', 'password123', 1);
INSERT INTO users (username, password, preferred_region_id) VALUES ('jane_smith', 'password456', 2);

-- Insert some sample data into the posts table
INSERT INTO posts (title, text, location, user_id, region_id, category_id) VALUES ('Selling my bike', 'I am selling my bike for $100. It is in good condition.', 'New York', 1, 1, 1);
INSERT INTO posts (title, text, location, user_id, region_id, category_id) VALUES ('Looking for a roommate', 'I am looking for a roommate to share my apartment in Los Angeles. Rent is $800 per month.', 'Los Angeles', 2, 2, 2);
INSERT INTO posts (title, text, location, user_id, region_id, category_id) VALUES ('Hiring a software developer', 'We are looking for a software developer to join our team in Chicago. Salary is competitive.', 'Chicago', 1, 3, 3);
INSERT INTO posts (title, text, location, user_id, region_id, category_id) VALUES ('Offering lawn care services', 'I am offering lawn care services in Houston. Contact me for a quote.', 'Houston', 2, 4, 4);
INSERT INTO posts (title, text, location, user_id, region_id, category_id) VALUES ('Community event in Phoenix', 'There is a community event happening in Phoenix this weekend. Join us for fun and games!', 'Phoenix', 1, 5, 5);   
