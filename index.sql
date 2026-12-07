-- SQL Server indeksid – harjutused (andmebaas AdventureWorksDW2019)
USE AdventureWorksDW2019;
GO

-- Ettevalmistus / Harjutus 1: tabel tblEmployee
IF OBJECT_ID('tblEmployee') IS NOT NULL
DROP TABLE tblEmployee;
GO

CREATE TABLE tblEmployee
(
Id int PRIMARY KEY,
FirstName nvarchar(50),
LastName nvarchar(50),
Salary int,
Gender nvarchar(10),
City nvarchar(50)
);
GO

INSERT INTO tblEmployee VALUES (3, 'John', 'Menco', 4500, 'Male', 'New York');
INSERT INTO tblEmployee VALUES (1, 'Sam', 'Grant', 2500, 'Male', 'London');
INSERT INTO tblEmployee VALUES (4, 'Sara', 'Lacy', 5500, 'Female', 'Tokyo');
INSERT INTO tblEmployee VALUES (5, 'Todd', 'Wilson', 3100, 'Male', 'Toronto');
INSERT INTO tblEmployee VALUES (2, 'Pam', 'Hart', 6500, 'Female', 'Sydney');
INSERT INTO tblEmployee VALUES (6, 'Mary', 'Lambeth', 8000, 'Female', 'Tallinn');
INSERT INTO tblEmployee VALUES (7, 'Ben', 'Hoskins', 7000, 'Male', 'Tartu');
GO

SELECT * FROM tblEmployee;

-- Harjutus 2: päring ilma indeksita (Ctrl + M)
SELECT * FROM tblEmployee
WHERE Salary > 5000 AND Salary < 7000;

-- Harjutus 3: indeks Salary veerule
CREATE INDEX IX_tblEmployee_Salary
ON tblEmployee (Salary ASC);

-- harjutuse 2 päring uuesti
SELECT * FROM tblEmployee
WHERE Salary > 5000 AND Salary < 7000;

-- Harjutus 4: indeks IX_tblEmployee_City_GUI luuakse graafiliselt (Object Explorer)

-- Harjutus 5: tabeli indeksid
EXECUTE sp_helpindex tblEmployee;

-- Harjutus 6: indeksi kustutamine
DROP INDEX tblEmployee.IX_tblEmployee_City_GUI;
-- teine kirjaviis:
-- DROP INDEX IX_tblEmployee_City_GUI ON tblEmployee;
EXECUTE sp_helpindex tblEmployee;

-- Harjutus 7: Index Seek suures tabelis (tsükli ajaks täitmisplaan välja, Ctrl + M)
SET NOCOUNT ON;
DECLARE @i int = 100;
WHILE @i < 20100
BEGIN
INSERT INTO tblEmployee
VALUES (@i, 'Nimi' + CAST(@i AS nvarchar(10)), 'Perenimi',
1000 + (@i * 37) % 9000, 'Male', 'Linn');
SET @i = @i + 1;
END;

SELECT * FROM tblEmployee
WHERE Salary > 5000 AND Salary < 5010;

-- Ettevalmistus uuesti (tabel jälle 7 reaga)
IF OBJECT_ID('tblEmployee') IS NOT NULL
DROP TABLE tblEmployee;
GO

CREATE TABLE tblEmployee
(
Id int PRIMARY KEY,
FirstName nvarchar(50),
LastName nvarchar(50),
Salary int,
Gender nvarchar(10),
City nvarchar(50)
);
GO

INSERT INTO tblEmployee VALUES (3, 'John', 'Menco', 4500, 'Male', 'New York');
INSERT INTO tblEmployee VALUES (1, 'Sam', 'Grant', 2500, 'Male', 'London');
INSERT INTO tblEmployee VALUES (4, 'Sara', 'Lacy', 5500, 'Female', 'Tokyo');
INSERT INTO tblEmployee VALUES (5, 'Todd', 'Wilson', 3100, 'Male', 'Toronto');
INSERT INTO tblEmployee VALUES (2, 'Pam', 'Hart', 6500, 'Female', 'Sydney');
INSERT INTO tblEmployee VALUES (6, 'Mary', 'Lambeth', 8000, 'Female', 'Tallinn');
INSERT INTO tblEmployee VALUES (7, 'Ben', 'Hoskins', 7000, 'Male', 'Tartu');
GO

-- Harjutus 8: primaarvõtme indeks
EXECUTE sp_helpindex tblEmployee;
SELECT * FROM tblEmployee;

-- Harjutus 9: teine klastreeritud indeks (viga)
CREATE CLUSTERED INDEX IX_tblEmployee_FirstName
ON tblEmployee (FirstName);

-- Harjutus 10: primaarvõtme indeksi kustutamine koodiga (viga); PK nimi on harjutuse 8 tulemusest
-- kustutatakse hiljem Object Exploreris (paremklõps → Delete)
DROP INDEX tblEmployee.PK__tblEmplo__3214EC073E1FCEB9;

-- Harjutus 11: klastreeritud ühendindeks
CREATE CLUSTERED INDEX IX_tblEmployee_Gender_Salary
ON tblEmployee (Gender DESC, Salary ASC);

SELECT * FROM tblEmployee;

-- Harjutus 12: mitte-klastreeritud indeks
CREATE NONCLUSTERED INDEX IX_tblEmployee_FirstName
ON tblEmployee (FirstName);

EXECUTE sp_helpindex tblEmployee;

-- Ettevalmistus uuesti (tabelil jälle primaarvõti)
IF OBJECT_ID('tblEmployee') IS NOT NULL
DROP TABLE tblEmployee;
GO

CREATE TABLE tblEmployee
(
Id int PRIMARY KEY,
FirstName nvarchar(50),
LastName nvarchar(50),
Salary int,
Gender nvarchar(10),
City nvarchar(50)
);
GO

INSERT INTO tblEmployee VALUES (3, 'John', 'Menco', 4500, 'Male', 'New York');
INSERT INTO tblEmployee VALUES (1, 'Sam', 'Grant', 2500, 'Male', 'London');
INSERT INTO tblEmployee VALUES (4, 'Sara', 'Lacy', 5500, 'Female', 'Tokyo');
INSERT INTO tblEmployee VALUES (5, 'Todd', 'Wilson', 3100, 'Male', 'Toronto');
INSERT INTO tblEmployee VALUES (2, 'Pam', 'Hart', 6500, 'Female', 'Sydney');
INSERT INTO tblEmployee VALUES (6, 'Mary', 'Lambeth', 8000, 'Female', 'Tallinn');
INSERT INTO tblEmployee VALUES (7, 'Ben', 'Hoskins', 7000, 'Male', 'Tartu');
GO

-- Harjutus 13: primaarvõtme indeks
EXECUTE sp_helpindex tblEmployee;

-- Harjutus 14: korduv Id
INSERT INTO tblEmployee VALUES (1, 'Mike', 'Sandoz', 4500, 'Male', 'New York');

-- Harjutus 15: pärast PK indeksi kustutamist Object Exploreris
INSERT INTO tblEmployee VALUES (1, 'Mike', 'Sandoz', 4500, 'Male', 'New York');
INSERT INTO tblEmployee VALUES (1, 'John', 'Menco', 2500, 'Male', 'London');

SELECT * FROM tblEmployee WHERE Id = 1;

-- Harjutus 16: unikaalne mitte-klastreeritud indeks kahel veerul
DELETE FROM tblEmployee WHERE Id = 1 AND LastName IN ('Sandoz', 'Menco');

CREATE UNIQUE NONCLUSTERED INDEX UIX_tblEmployee_FirstName_LastName
ON tblEmployee (FirstName, LastName);

-- test: sama ees- ja perekonnanimi
INSERT INTO tblEmployee VALUES (8, 'Sara', 'Lacy', 3000, 'Female', 'Paris');

-- Harjutus 17: UNIQUE piirang loob indeksi
ALTER TABLE tblEmployee
ADD CONSTRAINT UQ_tblEmployee_City
UNIQUE NONCLUSTERED (City);

EXECUTE sp_helpconstraint tblEmployee;

-- Harjutus 18: IGNORE_DUP_KEY
ALTER TABLE tblEmployee DROP CONSTRAINT UQ_tblEmployee_City;

CREATE UNIQUE INDEX IX_tblEmployee_City
ON tblEmployee (City)
WITH (IGNORE_DUP_KEY = ON);

INSERT INTO tblEmployee VALUES
(20, 'Ann', 'Kask', 3000, 'Female', 'Pärnu'),
(21, 'Mart', 'Tamm', 3200, 'Male', 'Tallinn'),
(22, 'Liis', 'Saar', 3400, 'Female', 'Narva');

SELECT * FROM tblEmployee;

-- Ettevalmistus uuesti (indeksite plussid ja miinused)
IF OBJECT_ID('tblEmployee') IS NOT NULL
DROP TABLE tblEmployee;
GO

CREATE TABLE tblEmployee
(
Id int PRIMARY KEY,
FirstName nvarchar(50),
LastName nvarchar(50),
Salary int,
Gender nvarchar(10),
City nvarchar(50)
);
GO

INSERT INTO tblEmployee VALUES (3, 'John', 'Menco', 4500, 'Male', 'New York');
INSERT INTO tblEmployee VALUES (1, 'Sam', 'Grant', 2500, 'Male', 'London');
INSERT INTO tblEmployee VALUES (4, 'Sara', 'Lacy', 5500, 'Female', 'Tokyo');
INSERT INTO tblEmployee VALUES (5, 'Todd', 'Wilson', 3100, 'Male', 'Toronto');
INSERT INTO tblEmployee VALUES (2, 'Pam', 'Hart', 6500, 'Female', 'Sydney');
INSERT INTO tblEmployee VALUES (6, 'Mary', 'Lambeth', 8000, 'Female', 'Tallinn');
INSERT INTO tblEmployee VALUES (7, 'Ben', 'Hoskins', 7000, 'Male', 'Tartu');
GO

-- Harjutus 19: indeks Salary veerule
CREATE NONCLUSTERED INDEX IX_tblEmployee_Salary
ON tblEmployee (Salary ASC);

SELECT * FROM tblEmployee;
EXECUTE sp_helpindex tblEmployee;

-- Harjutus 20: vahemikupäring
SELECT * FROM tblEmployee
WHERE Salary > 4000 AND Salary < 8000;

-- Harjutus 21: DELETE ja UPDATE
DELETE FROM tblEmployee WHERE Salary = 2500;
UPDATE tblEmployee SET Salary = 9000 WHERE Salary = 7000;

SELECT * FROM tblEmployee;

-- Harjutus 22: sortimine
SELECT * FROM tblEmployee ORDER BY Salary;
SELECT * FROM tblEmployee ORDER BY Salary DESC;

-- Harjutus 23: GROUP BY
SELECT Salary, COUNT(Salary) AS Total
FROM tblEmployee
GROUP BY Salary;

-- Harjutus 24: kaetud ja katmata päring
SELECT Salary FROM tblEmployee WHERE Salary > 4000;
SELECT Salary, FirstName FROM tblEmployee WHERE Salary > 4000;

