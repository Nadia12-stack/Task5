CREATE SCHEMA Movies 
Go

  CREATE TABLE Actor (
actor_id int IDENTITY PRIMARY KEY,
Fname varchar(20) NOT NULL,
Lname varchar(20) NOT NULL,
gender varchar NOT NULL
 
 );
  
  CREATE TABLE Director(
 director_id int IDENTITY PRIMARY KEY,
Fname varchar(20) NOT NULL,
Lname varchar(20) NOT NULL 
 );

  CREATE TABLE Movie (
 movie_id int IDENTITY PRIMARY KEY,
 Tittle varchar(20) NOT NULL,
 movie_year INT  NOT NULL,
 movie_time INT  NOT NULL,
  movie_lang varchar(20) NOT NULL,
  date_rel date NOT NULL,
  rel_country varchar(20) NOT NULL,
 );

  CREATE TABLE Genres (
 genres_id int IDENTITY PRIMARY KEY,
 tittle varchar(20) NOT NULL, 
 
 );

  CREATE TABLE Reviewer (
  reviewer_id int IDENTITY PRIMARY KEY,
  reviewer_Name varchar(30) NOT NULL,
 
 
 );

  CREATE TABLE Rating (
 movie_id INT REFERENCES Movie(movie_id),
 reviewer_id INT REFERENCES Reviewer(reviewer_id),
  reviewer_stars INT,
  Num_Of_Rating INT

 );

  CREATE TABLE movie_direction (
director_id INT REFERENCES Director(director_id),
movie_id INT REFERENCES Movie(movie_id)
 
 );

  CREATE TABLE movie_cast(
actor_id INT REFERENCES Actor(actor_id),
movie_id INT REFERENCES Movie(movie_id),
 role_ varchar(30) NOT NULL 
 );

  CREATE TABLE movie_genres(
movie_id INT REFERENCES Movie(movie_id),
genres_id INT REFERENCES Genres(genres_id)
 
 );