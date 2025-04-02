-- Лабораторная работа №3, дисциплина "Базы данных", ГУАП, весенний семестр 2025

-- Включение форсирования ограничений ссылочной целостности
PRAGMA foreign_keys = ON;

-- Очистка схемы данных
-- DROP TABLE IF EXISTS Table1 ...
-- ваш код здесь!
DROP TABLE IF EXISTS directorMovie;
DROP TABLE IF EXISTS director;
DROP TABLE IF EXISTS ActorGenres;
DROP TABLE IF EXISTS Role;
DROP TABLE IF EXISTS Actor;
DROP TABLE IF EXISTS PremiereDate;
DROP TABLE IF EXISTS MovieMaker;
DROP TABLE IF EXISTS Country;
DROP TABLE IF EXISTS MovieRating;
DROP TABLE IF EXISTS MovieReview;
DROP TABLE IF EXISTS ReviewRating;
DROP TABLE IF EXISTS User;
DROP TABLE IF EXISTS Movie;
DROP TABLE IF EXISTS Genre;
DROP TABLE IF EXISTS AgeRating;


-- Создание схемы данных
-- CREATE TABLE Table1 ...
-- ваш код здесь!
CREATE TABLE AgeRating(AgeRating VARCHAR(10) PRIMARY KEY) ;
CREATE TABLE Genre(Genre VARCHAR(100) PRIMARY KEY) ;
CREATE TABLE Movie(ID INTEGER PRIMARY KEY, Name VARCHAR(100) NOT NULL,Plot TEXT,ProductionDate DATE ,Genre VARCHAR(100) REFERENCES Genre(Genre),AgeRaiting VARCHAR(10) REFERENCES AgeRating(AgeRating));
CREATE TABLE User(Login VARCHAR(30) PRIMARY KEY);
CREATE TABLE ReviewRating(ReviewRating  TINYINT NOT NULL , Login VARCHAR(30) REFERENCES User(Login) ,MovieID INTEGER REFERENCES Movie(ID),PRIMARY KEY(Login,MovieID));
CREATE TABLE MovieReview (MovieReview VARCHAR(200)NOT NULL ,Login VARCHAR(30) REFERENCES User(Login), MovieID INTEGER REFERENCES Movie(ID),Visible BOOLEAN DEFAULT 0, Spoiler TEXT,PRIMARY KEY(Login,MovieID));
CREATE TABLE MovieRating(MovieRating  TINYINT PRIMARY KEY, Login VARCHAR(30) REFERENCES User(Login) ,MovieID INTEGER REFERENCES Movie(ID));
CREATE TABLE Country(Country VARCHAR(100) PRIMARY KEY);
CREATE TABLE MovieMaker(Country VARCHAR(100) REFERENCES Country(Country),MovieID INTEGER REFERENCES Movie(ID),PRIMARY KEY(Country,MovieID));
CREATE TABLE PremiereDate(PremiereDate DATE,Country VARCHAR(100) REFERENCES Country(Country),MovieID INTEGER REFERENCES Movie(ID),PRIMARY KEY(Country,MovieID));
CREATE TABLE Actor(ID INTEGER PRIMARY KEY,FIO VARCHAR(100) NOT NULL,Birthdate DATE,DateOfDeath DATE);
CREATE TABLE Role(NameOfRole VARCHAR(100),MovieID INTEGER REFERENCES Movie(ID),ActorID INTEGER REFERENCES Actor(ID),PRIMARY KEY(NameOfRole,MovieID) );
CREATE TABLE ActorGenres(Genre VARCHAR(100) REFERENCES Genre(Genre),ActorID INTEGER REFERENCES Actor(ID),PRIMARY KEY(Genre,ActorID));
CREATE TABLE director(ID INTEGER PRIMARY KEY,FIO VARCHAR(100) NOT NULL,Birthdate DATE);
CREATE TABLE directorMovie(DirectorID INTEGER REFERENCES director(ID),MovieID INTEGER REFERENCES Movie(ID),PRIMARY KEY(DirectorID,MovieID) );


-- Заполнение данными
-- INSERT INTO Table1 ...
-- ваш код здесь!

INSERT INTO AgeRating  VALUES ('1');


INSERT INTO Genre VALUES ('1') ;

INSERT INTO Movie(Name,ProductionDate,Genre,AgeRaiting) VALUES ('Movie1',2000,'1','1');
 
INSERT INTO User VALUES ('1');


INSERT INTO ReviewRating(ReviewRating,Login,MovieID) VALUES (3,'1','1');

INSERT INTO MovieReview(MovieReview,Login,,MovieID) VALUES ('MovieReview1','1',1) ;
--INSERT INTO MovieReview(MovieReview,Login,,MovieID) VALUES ('MovieReview1','1','1') ;

--CREATE TABLE MovieRating(MovieRating  TINYINT PRIMARY KEY, Login VARCHAR(30) REFERENCES User(Login) ,MovieID INTEGER REFERENCES Movie(ID));
--CREATE TABLE Country(Country VARCHAR(100) PRIMARY KEY);
--CREATE TABLE MovieMaker(Country VARCHAR(100) REFERENCES Country(Country),MovieID INTEGER REFERENCES Movie(ID),PRIMARY KEY(Country,MovieID));
--CREATE TABLE PremiereDate(PremiereDate DATE,Country VARCHAR(100) REFERENCES Country(Country),MovieID INTEGER REFERENCES Movie(ID),PRIMARY KEY(Country,MovieID));
--CREATE TABLE Actor(ID INTEGER PRIMARY KEY,FIO VARCHAR(100) NOT NULL,Birthdate DATE,DateOfDeath DATE);
--CREATE TABLE Role(NameOfRole VARCHAR(100),MovieID INTEGER REFERENCES Movie(ID),ActorID INTEGER REFERENCES Actor(ID),PRIMARY KEY(NameOfRole,MovieID) );
--CREATE TABLE ActorGenres(Genre VARCHAR(100) REFERENCES Genre(Genre),ActorID INTEGER REFERENCES Actor(ID),PRIMARY KEY(Genre,ActorID));
--CREATE TABLE director(ID INTEGER PRIMARY KEY,FIO VARCHAR(100) NOT NULL,Birthdate DATE);
--CREATE TABLE directorMovie(DirectorID INTEGER REFERENCES director(ID),MovieID INTEGER REFERENCES Movie(ID),PRIMARY KEY(DirectorID,MovieID) );

