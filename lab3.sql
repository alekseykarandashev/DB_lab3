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
CREATE TABLE ReviewRating(ReviewRating  TINYINT NOT NULL  CHECK(ReviewRating >0 AND ReviewRating < 6) , Login VARCHAR(30) REFERENCES User(Login) ,MovieID INTEGER REFERENCES Movie(ID),PRIMARY KEY(Login,MovieID));
CREATE TABLE MovieReview (MovieReview VARCHAR(200) NOT NULL ,Login VARCHAR(30) REFERENCES User(Login), MovieID INTEGER REFERENCES Movie(ID),Visible BOOLEAN DEFAULT 0, Spoiler TEXT,PRIMARY KEY(Login,MovieID));
CREATE TABLE MovieRating(MovieRating  TINYINT CHECK(MovieRating >0 AND MovieRating < 11), Login VARCHAR(30) REFERENCES User(Login) ,MovieID INTEGER REFERENCES Movie(ID),PRIMARY KEY(Login,MovieID));
CREATE TABLE Country(Country VARCHAR(100) PRIMARY KEY);
CREATE TABLE MovieMaker(Country VARCHAR(100) REFERENCES Country(Country),MovieID INTEGER REFERENCES Movie(ID),PRIMARY KEY(Country,MovieID));
CREATE TABLE PremiereDate(PremiereDate DATE,Country VARCHAR(100) REFERENCES Country(Country),MovieID INTEGER REFERENCES Movie(ID),PRIMARY KEY(Country,MovieID));
CREATE TABLE Actor(ID INTEGER PRIMARY KEY,FIO VARCHAR(100) NOT NULL,Birthdate DATE NOT NULL,DateOfDeath DATE,CHECK(Birthdate < DateOfDeath));
CREATE TABLE Role(NameOfRole VARCHAR(100),MovieID INTEGER REFERENCES Movie(ID),ActorID INTEGER REFERENCES Actor(ID),PRIMARY KEY(NameOfRole,MovieID) );
CREATE TABLE ActorGenres(Genre VARCHAR(100) REFERENCES Genre(Genre),ActorID INTEGER REFERENCES Actor(ID),PRIMARY KEY(Genre,ActorID));
CREATE TABLE director(ID INTEGER PRIMARY KEY,FIO VARCHAR(100) NOT NULL,Birthdate DATE);
CREATE TABLE directorMovie(DirectorID INTEGER REFERENCES director(ID),MovieID INTEGER REFERENCES Movie(ID),PRIMARY KEY(DirectorID,MovieID) );


-- Заполнение данными
-- INSERT INTO Table1 ...
-- ваш код здесь!

INSERT INTO AgeRating  VALUES ('6+'),('12+'),('14+'),('16+'),('18+');

INSERT INTO Genre VALUES ('Детектив'), ('Документальный'),('Драма'),('Комедия'),('Трагедия'),('Триллер'),('Фентези');

INSERT INTO Movie(Name,ProductionDate,Genre,AgeRaiting) VALUES
('Фильм1','2024-10-01','Детектив','16+'),
('Фильм2','2024-01-15','Драма','18+'),
('Фильм3','2024-10-01','Комедия','14+'),
('Фильм4','2024-10-01','Комедия','6+'),
('Фильм5','2024-10-01','Триллер','18+');
 
INSERT INTO User VALUES ('user1'),('user2'),('user3'),('user4'),('user5');

INSERT INTO ReviewRating(ReviewRating,Login,MovieID) VALUES (5,'user1',1),(1,'user1',3),(4,'user2',5),
(3,'user3',2),(4,'user4',5);

INSERT INTO MovieReview(MovieReview,Login,MovieID) VALUES ('Рецензия1','user1',1),
('Рецензия2','user1',2),('Рецензия2','user2',3),('Рецензия3','user3',4),('Рецензия4','user4',5);

INSERT INTO MovieRating(MovieRating, Login ,MovieID)VALUES (5,'user1',1),(6,'user2',2),(1,'user3',3),
(4,'user4',2),(5,'user5',5);

INSERT INTO Country VALUES('Индия'),('Китай'),('Россия'),('США'),('Франция');

INSERT INTO MovieMaker(Country,MovieID) VALUES ('Индия',5),('Китай',4),('Россия',1),('Россия',2),('США',3);

INSERT INTO PremiereDate(PremiereDate,Country,MovieID) VALUES  ('2025-03-13','Индия',5),('2025-03-14','Китай',3),
('2025-02-06','Россия',1),('2025-03-13','Россия',2),('2025-03-07','США',1) ;

INSERT INTO Actor(FIO,Birthdate,DateOfDeath) VALUES ('Актёр1','1970-10-01',NULL),
 ('Актёр2','1970-10-01','1980-10-01'), ('Актёр3','1970-11-01',NULL), ('Актёр4','1975-05-01',NULL),
 ('Актёр5','1978-07-04',NULL), ('Актёр6','1979-01-01',NULL), ('Актёр7','1981-10-01',NULL),
 ('Актёр8','1982-10-01',NULL), ('Актёр9','1983-10-01',NULL), ('Актёр10','1985-10-01',NULL);

INSERT INTO Role(NameOfRole,MovieID,ActorID)VALUES ('Роль1',1,1),
('Роль2',1,2),('Роль3',2,10),('Роль4',5,8),('Роль5',3,3),('Роль6',4,5),
('Роль7',5,7),('Роль8',3,5),('Роль9',3,5),('Роль10',1,6);

INSERT INTO ActorGenres(Genre,ActorID) VALUES ('Детектив',2),('Драма',3),('Комедия',5),('Комедия',7),('Триллер',8) ;

INSERT INTO  director(ID,FIO,Birthdate) VALUES (1,'Директор1','1975-05-05'),(2,'Директор2','1976-01-01'),
(3,'Директор3','1977-03-02'),(4,'Директор4','1980-07-11'),(5,'Директор5','1987-09-22');

INSERT INTO  directorMovie(DirectorID,MovieID) VALUES (1,1),(1,2),(2,3),(2,4),(3,5),(4,5);

