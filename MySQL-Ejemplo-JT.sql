-- Se crea la base de datos SENA_BD

-- Establecer Zona Horaria para la Base de Datos
-- SET GLOBAL time_zone = 'America/Bogota';
SET GLOBAL time_zone = '-05:00';
-- SET time_zone = 'America/Bogota';

CREATE DATABASE IF NOT EXISTS `SENA_JT_10`
    DEFAULT CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE SENA_JT_10;

-- Se crea la tabla Ciudades
CREATE TABLE Citys (
    CityID INT NOT NULL AUTO_INCREMENT,
    CityName VARCHAR(100),
    PRIMARY KEY (CityID)
);

-- Se crea la tabla Documentos
CREATE TABLE Documents (
    DocumentID INT NOT NULL AUTO_INCREMENT,
    DocumentType VARCHAR(10),
    DocumentDescription VARCHAR(50),
    PRIMARY KEY (DocumentID)
);

-- Se crea la Tabla Personas
CREATE TABLE Persons (
    PersonID INT NOT NULL AUTO_INCREMENT,
    DocumentType INT,
    DocumentNumber INT,
    LastName VARCHAR(255),
    FirstName VARCHAR(255),
    Birthdate DATE,
    Address VARCHAR(255),
    City INT,
    PRIMARY KEY (PersonID),
    FOREIGN KEY (DocumentType) REFERENCES Documents (DocumentID),
    FOREIGN KEY (City) REFERENCES Citys (CityID)
);

-- Se inserta datos en la tabla Ciudades
INSERT INTO Citys (CityName) VALUES 
('Bogotá'),
('Medellin'),
('Cali'),
('Barranquilla'),
('Pasto');

-- Se insertan datos en la tabla Documentos
INSERT INTO Documents (DocumentType, DocumentDescription) VALUES 
('TI', 'Tarjeta de Identidad'),
('CC', 'Cédula de Ciudadania'),
('CE', 'Cédula de Extranjería'),
('PPT', 'Permiso de Protección Temporal');

-- Se insertan datos en la tabla Personas
INSERT INTO Persons (DocumentType, DocumentNumber, LastName, FirstName, Birthdate, Address, City) VALUES 
(1, 1028491762, 'Gutierrez Valencia', 'Jorge Esteban', STR_TO_DATE('07/11/2009', '%d/%m/%Y'), 'Calle 4 No 3-5', 5),
(1, 1024522635, ' Cardenas Beltran', 'Jhonier Andrey', STR_TO_DATE('15/10/2009', '%d/%m/%Y'), 'Carrera 27 Sur No. 35F-56', 4),
(1, 1012379189, 'Prada Garcia', 'Jose Daniel', STR_TO_DATE('05/08/2009' , '%d/%m/%Y'),'Diagonal 34 Este No. 89G-25 Sur', 4);
