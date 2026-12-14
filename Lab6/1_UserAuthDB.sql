CREATE DATABASE UserAuthDB;
GO
USE UserAuthDB;
GO
CREATE TABLE СекретныйВопрос (
    КодСекретногоВопроса INT IDENTITY(1,1) PRIMARY KEY,
    ТекстВопроса NVARCHAR(255) NOT NULL
);
CREATE TABLE Пользователь (
    КодПользователя INT IDENTITY(1,1) PRIMARY KEY,
    Фамилия NVARCHAR(100) NOT NULL,
    Имя NVARCHAR(100) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    Логин NVARCHAR(80) NOT NULL UNIQUE,
    ПарольХэш NVARCHAR(256) NOT NULL,
    КодСекретногоВопроса INT NOT NULL
        CONSTRAINT FK_User_Question REFERENCES СекретныйВопрос(КодСекретногоВопроса),
    КодовоеСлово NVARCHAR(100) NOT NULL
);
INSERT INTO СекретныйВопрос (ТекстВопроса) VALUES
 (N'Девичья фамилия матери'), (N'Кличка первого питомца'), (N'Любимый город');
GO
