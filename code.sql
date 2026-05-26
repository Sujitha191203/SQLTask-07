CREATE DATABASE IMDB;

USE IMDB;

CREATE TABLE Movie (
    movie_id INT PRIMARY KEY ,
    title VARCHAR(50),
    release_year INT,
    duration INT
);

CREATE TABLE Media (
    media_id INT PRIMARY KEY,
    movie_id INT,
    media_type VARCHAR(20),  
    media_url VARCHAR(255),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id)
);

CREATE TABLE Genre (
    genre_id INT PRIMARY KEY,
    genre_name VARCHAR(50)
);

CREATE TABLE Movie_Genre (
    movie_id INT,
    genre_id INT,
    PRIMARY KEY (movie_id, genre_id),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (genre_id) REFERENCES Genre(genre_id)
);

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(50)
);

CREATE TABLE Review (
    review_id INT PRIMARY KEY,
    movie_id INT,
    user_id INT,
    rating INT,
    comment TEXT,
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Artist (
    artist_id INT PRIMARY KEY,
    artist_name VARCHAR(50)
);

CREATE TABLE Skill (
    skill_id INT PRIMARY KEY,
    skill_name VARCHAR(100)
);

CREATE TABLE Artist_Skill (
    artist_id INT,
    skill_id INT,
    PRIMARY KEY (artist_id, skill_id),
    FOREIGN KEY (artist_id) REFERENCES Artist(artist_id),
    FOREIGN KEY (skill_id) REFERENCES Skill(skill_id)
);

CREATE TABLE Role (
    role_id INT PRIMARY KEY,
    role_name VARCHAR(50)
);

CREATE TABLE Artist_Movie_Role (
    artist_id INT,
    movie_id INT,
    role_id INT,
    PRIMARY KEY (artist_id, movie_id, role_id),
    FOREIGN KEY (artist_id) REFERENCES Artist(artist_id),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (role_id) REFERENCES Role(role_id)
);

INSERT INTO Movie (movie_id,title, release_year, duration)
VALUES (1,'Karuppu', 2026, 160);

INSERT INTO Media (movie_id, media_type, media_url)
VALUES
(1, 'Image', 'karuppu.jpg'),
(1, 'Video', 'karuppu.mp4');

INSERT INTO Genre (genre_name)
VALUES ('Action'), ('Thriller');

INSERT INTO Movie_Genre (movie_id, genre_id)
VALUES (1,1), (1,2);

INSERT INTO Users (user_name)
VALUES ('Sujitha');

INSERT INTO Review (movie_id, user_id, rating, comment)
VALUES (1,1,5,'Excellent Movie');

INSERT INTO Artist (artist_name)
VALUES ('Suriya');

INSERT INTO Skill (skill_name)
VALUES ('Acting'), ('Dancing');

INSERT INTO Artist_Skill (artist_id, skill_id)
VALUES (1,1), (1,2);

INSERT INTO Role (role_name)
VALUES ('Hero'), ('Singer');

INSERT INTO Artist_Movie_Role (artist_id, movie_id, role_id)
VALUES
(1,1,1),
(1,1,2);

SELECT * FROM Movie;
SELECT * FROM Media;
SELECT * FROM Genre;
SELECT * FROM Movie_Genre;
SELECT * FROM Users;
SELECT * FROM Review;
SELECT * FROM Artist;
SELECT * FROM Skill;
SELECT * FROM Artist_Skill;
SELECT * FROM Role;
SELECT * FROM Artist_Movie_Role;