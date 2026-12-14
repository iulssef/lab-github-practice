CREATE DATABASE MobileBilling;
GO
USE MobileBilling;
GO
CREATE TABLE Абонент (
    ID_абонента INT IDENTITY PRIMARY KEY,
    ИНН NVARCHAR(12) NOT NULL UNIQUE,
    Расчетный_счет CHAR(20) NOT NULL,
    Телефонные_точки NVARCHAR(200) NOT NULL
);
CREATE TABLE Город (
    ID_города INT IDENTITY PRIMARY KEY,
    Название NVARCHAR(100) NOT NULL UNIQUE,
    Базовая_цена_день DECIMAL(10,2) NOT NULL CHECK (Базовая_цена_день > 0),
    Базовая_цена_ночь DECIMAL(10,2) NOT NULL CHECK (Базовая_цена_ночь > 0)
);
CREATE TABLE Звонок (
    ID_звонка INT IDENTITY PRIMARY KEY,
    ID_абонента INT NOT NULL REFERENCES Абонент,
    ID_города INT NOT NULL REFERENCES Город,
    Дата DATE NOT NULL,
    Длительность INT NOT NULL CHECK (Длительность > 0),
    Время_суток NVARCHAR(5) NOT NULL CHECK (Время_суток IN (N'день', N'ночь'))
);
CREATE TABLE Скидка (
    ID_города INT NOT NULL REFERENCES Город,
    Мин_длительность INT NOT NULL CHECK (Мин_длительность > 0),
    Процент_скидки DECIMAL(5,2) NOT NULL CHECK (Процент_скидки BETWEEN 0 AND 100),
    PRIMARY KEY (ID_города, Мин_длительность)
);
GO
