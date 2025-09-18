CREATE DATABASE Task18_09_2025
USE Task18_09_2025
CREATE TABLE Genders
(
Id INT PRIMARY KEY IDENTITY,
Name VARCHAR(6) NOT NULL
)

CREATE TABLE Users
(
Id INT PRIMARY KEY IDENTITY,
[Name] NVARCHAR(25) NOT NULL,
Surname NVARCHAR(25) NOT NULL,
Username VARCHAR(50) NOT NULL UNIQUE ,
[Password] VARCHAR(50) CHECK(LEN([Password])>=8)	NOT NULL,
UserGender INT FOREIGN KEY REFERENCES Genders(Id) NOT NULL
)
CREATE TABLE Artists
(
Id INT PRIMARY KEY IDENTITY,
[Name] NVARCHAR(25) NOT NULL,
Surname NVARCHAR(25) NOT NULL,
Birthday DATETIME NOT NULL,
ArtistGender INT FOREIGN KEY REFERENCES Genders(Id) NOT NULL
)
CREATE TABLE Categories
(
Id INT PRIMARY KEY IDENTITY,
[Name] NVARCHAR(50) UNIQUE NOT NULL 
)
CREATE TABLE Musics
(
Id INT PRIMARY KEY IDENTITY,
[Name] NVARCHAR(100) NOT NULL,
Duration INT CHECK(Duration>0) NOT NULL,
CategoryID INT FOREIGN KEY REFERENCES Categories(Id) NOT NULL,
ArtistID INT FOREIGN KEY REFERENCES Artists(Id) NOT NULL
)
CREATE TABLE Playlist 
(
UserID INT FOREIGN KEY REFERENCES Users(Id) NOT NULL,
MusicID INT FOREIGN KEY REFERENCES Musics(Id) NOT NULL
)
INSERT INTO Genders VALUES 
('Male'),('Female')
INSERT INTO Users VALUES
('Ferid','Aghayev','Fako34','adfsd42ddd',1),
('Gulshen','Aghayeva','Gulka43','ttttd42ddd',2)
INSERT INTO Artists VALUES 
('Muslum','Magomayev','1990-04-03',1),
('Qara','Qarayev','1970-02-01',1)
INSERT INTO Categories VALUES
('Pop'),('Jazz'),('Rock')
INSERT INTO Musics VALUES
('Azerbaycan',300,1,2),
('Baki',200,2,1)
INSERT INTO Playlist VALUES
(1,2),(2,1)

CREATE VIEW MusicDesc
AS
SELECT m.Name AS [Music Name],m.Duration AS [Music Duration],C.Name [Category Name],A.Name AS [Artist Name] FROM Musics AS m
JOIN Categories AS c
ON M.CategoryID = C.Id
JOIN Artists AS a
ON M.ArtistID=A.Id
SELECT * FROM MusicDesc

CREATE PROCEDURE usp_GetUserPlaylist @userid INT
AS
SELECT m.Name  FROM Playlist AS p
JOIN Musics AS m
ON m.Id=p.MusicID
WHERE P.UserID=@userid

EXEC  usp_GetUserPlaylist @userid=1

