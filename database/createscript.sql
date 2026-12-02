-- stap : 01 
-- *********************************************************************************************
-- doel : maak een nieuwe database aan: rollercoaster2608b
-- *********************************************************************************************
-- versie   datum         auteur                   omschrijving
-- ******   *****         ******                   ************
--   01     12/2/2026     arjan de ruijter         database met de hoogste achtbanen van Europa
--
-- *********************************************************************************************

-- verwijder database rollercoaster_2608b
DROP DATABASE IF EXISTS rollercoaster_2608b;


-- maak de database rollercoaster_2608b
CREATE DATABASE rollercoaster_2608b;

-- gebruik de database rollercoasters_2608b
USE rollercoaster_2608b;

-- stap : 02 
-- *********************************************************************************************
-- doel : maak een nieuwe tabel aan: rollercoaster2608b
-- *********************************************************************************************
-- versie   datum         auteur                   omschrijving
-- ******   *****         ******                   ************
--   01     12/2/2026     arjan de ruijter         tabel met de hoogste achtbanen van Europa
--
-- *********************************************************************************************

-- maak de tabel rollercoaster 

CREATE TABLE Rollercoaster
(
     Id                 SMALLINT      UNSIGNED     NOT NULL     AUTO_INCREMENT     COMMENT 'Primary key of the Rollercoaster table'
    ,RollerCoaster      VARCHAR(50)                NOT NULL                        COMMENT 'Name of the rollercoaster'
    ,AmusementPark      VARCHAR(50)                NOT NULL                        COMMENT 'Name of the amusementpark'
    ,Country            VARCHAR(50)                NOT NULL                        COMMENT 'Country where it is located'
    ,TopSpeed           SMALLINT      UNSIGNED     NOT NULL                        COMMENT 'Topspeed in km/h'
    ,Height             TINYINT       UNSIGNED     NOT NULL                        COMMENT 'Height in meters'
    ,YearOfConstruction DATE                       NOT NULL                        COMMENT 'Year of construction'
    ,IsActive           BIT                        NOT NULL     DEFAULT 1          COMMENT 'Indicates whether the rollercoaster is Active(1)'
    ,Remark             VARCHAR(255)                    NULL     DEFAULT NULL       COMMENT 'Optional remark or additional information'
    ,DateCreated        DATETIME(6)                NOT NULL     DEFAULT NOW(6)     COMMENT 'Timestamp when the record was created'
    ,DateChanged        DATETIME(6)                NOT NULL     DEFAULT NOW(6)     COMMENT 'Timestamp of the latest update'
    ,CONSTRAINT         PK_Rollercoaster_Id        PRIMARY KEY (Id)
) ENGINE=InnoDB;

-- stap : 03
-- *********************************************************************************************
-- doel : vul de rolercoaster met data 
-- *********************************************************************************************
-- versie   datum         auteur                   omschrijving
-- ******   *****         ******                   ************
--   01     12/2/2026     arjan de ruijter         tabel met de hoogste achtbanen van Europa
--
-- *********************************************************************************************

-- vul de tabel 

INSERT INTO Rollercoaster
(
     RollerCoaster
    ,AmusementPark
    ,Country
    ,TopSpeed
    ,Height
    ,YearOfConstruction
)
VALUES
 ('Kingda Ka', 'Six Flags Great Adventure', 'Verenigd Koninkrijk', 206, 127, '2005-10-21')
,('Red Force', 'Ferrari Land', 'Spanje', 180, 112, '2017-04-07')
,('Hyperion', 'Energylandia', 'Polen', 142, 77, '2018-08-14')
,('Shambhala', 'PortAventura Park', 'Spanje', 134, 76, '2012-04-07')
,('Schwur des Karnen', 'Hansa Park', 'Duitsland', 127, 73, '2017-02-25');

