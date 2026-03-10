CREATE DATABASE CarDb
GO
USE CarDb
GO

CREATE TABLE Cars(
[Id] INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
[Vendor] NVARCHAR(100) NOT NULL,
[Model] NVARCHAR(100) NOT NULL,
[Year] INT NOT NULL,
[Engine] FLOAT NOT NULL,
[OwnerId] INT FOREIGN KEY REFERENCES Owners([Id]),
CHECK([Year] >= 1900),
CHECK([Engine] >= 0),
)

CREATE TABLE Owners(
[Id] INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
[Fullname] NVARCHAR (150)NOT NULL,
[Age] INT NOT NULL,
CHECK([Age] >= 18)
)

CREATE TABLE PowerOfAttorneys(
[Id] INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
[OwnerId] INT FOREIGN KEY REFERENCES Owners([Id]) NOT NULL,
[CarId] INT FOREIGN KEY REFERENCES Cars([Id]) NOT NULL,
[AutorizedPersonId] INT FOREIGN KEY REFERENCES AuthorizedPersons([Id]) NOT NULL,
[CanSell] BIT NOT NULL DEFAULT(0)
)

CREATE TABLE AuthorizedPersons(
[Id] INT PRIMARY KEY IDENTITY(1,1),
[FullName] NVARCHAR(150) NOT NULL,
[Age] INT NOT NULL,
CHECK([Age] >= 18)
)

INSERT INTO Owners ([Fullname], [Age]) 
VALUES
		('Ali Aliyev', 45),
		('Murad Mammadov', 38),
		('Kamran Huseynov', 50),
		('Rashad Quliyev', 29),
		('Nihat Karimov', 33),
		('Orxan Hasanov', 41),
		('Elvin Abbasov', 27),
		('Tural Safarov', 36),
		('Rauf Mehdiyev', 48),
		('Fərid Hüseynli', 39),
		('Elnur Vəliyev', 30),
		('Rəşad Əliyev', 42),
		('Vusal Məmmədov', 35),
		('Cavid Hüseynov', 31),
		('Samir Quliyev', 28),
		('Nadir Məmmədli', 40),
		('Eldar Əliyev', 37),
		('Ramil Həsənov', 34),
		('Fərhad Rzayev', 32),
		('Tahir Qasımov', 44);

INSERT INTO AuthorizedPersons ([FullName], [Age]) 
VALUES
		('Nihat Karimov', 30),
		('Elvin Abbasov', 41),
		('Tural Hasanov', 27),
		('Orxan Quliyev', 35),
		('Kamran Məmmədov', 33),
		('Murad Hüseynov', 36),
		('Rashad Əliyev', 29),
		('Fərid Həsənli', 40),
		('Eldar Məmmədli', 38),
		('Ramil Quliyev', 32),
		('Tahir Hüseynli', 31),
		('Samir Vəliyev', 34),
		('Cavid Məmmədov', 39),
		('Vusal Həsənov', 37),
		('Elnur Quliyev', 28),
		('Nadir Hüseynov', 43),
		('Rəşad Rzayev', 30),
		('Fərhad Məmmədli', 35),
		('Orxan Əliyev', 41),
		('Kamran Həsənov', 33);

INSERT INTO Cars ([Vendor], [Model], [Year], [Engine], [OwnerId]) 
VALUES
		('BMW', 'X5', 2020, 3.0, 1),
		('Mercedes', 'E200', 2019, 2.0, 2),
		('Toyota', 'Camry', 2021, 2.5, 3),
		('Kia', 'Sorento', 2018, 2.4, 4),
		('Audi', 'A6', 2022, 2.8, 5),
		('Ford', 'Focus', 2017, 2.0, 6),
		('Hyundai', 'Tucson', 2020, 2.4, 7),
		('Nissan', 'Altima', 2019, 2.5, 8),
		('Volkswagen', 'Passat', 2018, 2.0, 9),
		('Honda', 'Civic', 2021, 1.8, 10),
		('Chevrolet', 'Malibu', 2020, 2.0, 11),
		('Mazda', 'CX-5', 2021, 2.5, 12),
		('Subaru', 'Outback', 2019, 2.5, 13),
		('Tesla', 'Model 3', 2022, 0.0, 14),
		('Volvo', 'XC60', 2018, 2.0, 15),
		('Jaguar', 'XE', 2020, 2.0, 16),
		('Renault', 'Megane', 2017, 1.6, 17),
		('Peugeot', '308', 2019, 1.6, 18),
		('Opel', 'Astra', 2020, 1.4, 19),
		('Fiat', 'Tipo', 2021, 1.4, 20);

INSERT INTO PowerOfAttorneys (OwnerId, CarId, AutorizedPersonId, CanSell) 
VALUES
		(1, 1, 1, 0),
		(2, 2, 2, 1),
		(3, 3, 3, 0),
		(4, 4, 4, 1),
		(5, 5, 5, 0),
		(6, 6, 6, 1),
		(7, 7, 7, 0),
		(8, 8, 8, 1),
		(9, 9, 9, 0),
		(10, 10, 10, 1),
		(11, 11, 11, 0),
		(12, 12, 12, 1),
		(13, 13, 13, 0),
		(14, 14, 14, 1),
		(15, 15, 15, 0),
		(16, 16, 16, 1),
		(17, 17, 17, 0),
		(18, 18, 18, 1),
		(19, 19, 19, 0),
		(20, 20, 20, 1);
                  