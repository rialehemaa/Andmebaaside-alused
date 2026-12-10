-- Kasutame andmebaasis olevaid tabeleid, uusi tabeleid ei tee
USE AdventureWorksDW2019;
GO

-- Harjutus 1: tutvu tabelitega
SELECT COUNT(*) AS Ridu FROM dbo.DimEmployee;
SELECT COUNT(*) AS Ridu FROM dbo.ProspectiveBuyer;
SELECT TOP 10 EmployeeKey, FirstName, LastName, Gender, BaseRate, DepartmentName
FROM dbo.DimEmployee;

-- Harjutus 2: päring ilma indeksita (Ctrl + M)
SELECT EmployeeKey, FirstName, LastName, BaseRate
FROM dbo.DimEmployee
WHERE BaseRate > 20 AND BaseRate < 40;

-- Harjutus 3: loo indeks BaseRate veerule
CREATE INDEX IX_DimEmployee_BaseRate
ON dbo.DimEmployee (BaseRate ASC);

-- Harjutus 3: sama päring uuesti
SELECT EmployeeKey, FirstName, LastName, BaseRate
FROM dbo.DimEmployee
WHERE BaseRate > 20 AND BaseRate < 40;

-- Harjutus 4: indeks IX_DimEmployee_DepartmentName_GUI loodi graafiliselt (Object Explorer)

-- Harjutus 5: vaata tabeli indekseid
EXECUTE sp_helpindex 'dbo.DimEmployee';

-- Harjutus 6: kustuta indeks
DROP INDEX IX_DimEmployee_DepartmentName_GUI ON dbo.DimEmployee;
EXECUTE sp_helpindex 'dbo.DimEmployee';

-- Harjutus 7: 1) ilma indeksita
SELECT SalesOrderNumber, SalesAmount
FROM dbo.FactInternetSales
WHERE SalesAmount BETWEEN 1000 AND 1001;

-- Harjutus 7: 2) loo indeks
CREATE INDEX IX_FactInternetSales_SalesAmount
ON dbo.FactInternetSales (SalesAmount);

-- Harjutus 7: 3) sama päring uuesti
SELECT SalesOrderNumber, SalesAmount
FROM dbo.FactInternetSales
WHERE SalesAmount BETWEEN 1000 AND 1001;

-- Harjutus 8: primaarvõtme indeks
EXECUTE sp_helpindex 'dbo.DimEmployee';
SELECT TOP 20 EmployeeKey, FirstName, LastName FROM dbo.DimEmployee;

-- Harjutus 9: proovi luua teine klastreeritud indeks
CREATE CLUSTERED INDEX IX_DimEmployee_LastName
ON dbo.DimEmployee (LastName);

-- Harjutus 10: proovi kustutada primaarvõtme indeks
DROP INDEX PK_DimEmployee_EmployeeKey ON dbo.DimEmployee;

-- Harjutus 11: klastreeritud ühendindeks (ProspectiveBuyer)
EXECUTE sp_helpindex 'dbo.ProspectiveBuyer';
ALTER TABLE dbo.ProspectiveBuyer DROP CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey;
CREATE CLUSTERED INDEX IX_ProspectiveBuyer_Gender_YearlyIncome
ON dbo.ProspectiveBuyer (Gender DESC, YearlyIncome ASC);
SELECT TOP 20 ProspectiveBuyerKey, FirstName, Gender, YearlyIncome FROM dbo.ProspectiveBuyer;

-- Harjutus 11: taasta primaarvõti
DROP INDEX IX_ProspectiveBuyer_Gender_YearlyIncome ON dbo.ProspectiveBuyer;
ALTER TABLE dbo.ProspectiveBuyer ADD CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey
PRIMARY KEY CLUSTERED (ProspectiveBuyerKey);

-- Harjutus 12: mitte-klastreeritud indeks
CREATE NONCLUSTERED INDEX IX_DimEmployee_FirstName
ON dbo.DimEmployee (FirstName);
EXECUTE sp_helpindex 'dbo.DimEmployee';

-- Harjutus 13: unikaalne primaarvõtme indeks
EXECUTE sp_helpindex 'dbo.ProspectiveBuyer';

-- Harjutus 14: proovi sisestada korduv võti
BEGIN TRANSACTION;
SET IDENTITY_INSERT dbo.ProspectiveBuyer ON;
INSERT INTO dbo.ProspectiveBuyer (ProspectiveBuyerKey, FirstName, LastName)
VALUES (1, 'Mike', 'Sandoz');
SET IDENTITY_INSERT dbo.ProspectiveBuyer OFF;
ROLLBACK TRANSACTION;

-- Harjutus 15: kustuta unikaalne indeks ja sisesta duplikaat
ALTER TABLE dbo.ProspectiveBuyer DROP CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey;
BEGIN TRANSACTION;
SET IDENTITY_INSERT dbo.ProspectiveBuyer ON;
INSERT INTO dbo.ProspectiveBuyer (ProspectiveBuyerKey, FirstName, LastName)
VALUES (1, 'Mike', 'Sandoz');
SELECT ProspectiveBuyerKey, FirstName, LastName
FROM dbo.ProspectiveBuyer WHERE ProspectiveBuyerKey = 1;
SET IDENTITY_INSERT dbo.ProspectiveBuyer OFF;
ROLLBACK TRANSACTION;
ALTER TABLE dbo.ProspectiveBuyer ADD CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey
PRIMARY KEY CLUSTERED (ProspectiveBuyerKey);

-- Harjutus 16: unikaalne mitte-klastreeritud indeks
SELECT EmailAddress, COUNT(*) AS Kordi
FROM dbo.DimEmployee
GROUP BY EmailAddress
HAVING COUNT(*) > 1;
CREATE UNIQUE NONCLUSTERED INDEX UIX_DimEmployee_EmailAddress
ON dbo.DimEmployee (EmailAddress);

-- Harjutus 17: UNIQUE piirang loob indeksi
ALTER TABLE dbo.ProspectiveBuyer
ADD CONSTRAINT UQ_ProspectiveBuyer_ProspectAlternateKey UNIQUE NONCLUSTERED (ProspectAlternateKey);
EXECUTE sp_helpconstraint 'dbo.ProspectiveBuyer';
EXECUTE sp_helpindex 'dbo.ProspectiveBuyer';

-- Harjutus 17 (jätk): ProspectAlternateKey sisaldab kordusi (4 gruppi), seega UNIQUE piirangut luua ei saa.
-- Teeme sama olemasolevas tabelis DimCustomer, kus EmailAddress on unikaalne (18484 erinevat väärtust)
ALTER TABLE dbo.DimCustomer
ADD CONSTRAINT UQ_DimCustomer_EmailAddress UNIQUE NONCLUSTERED (EmailAddress);
EXECUTE sp_helpconstraint 'dbo.DimCustomer';
EXECUTE sp_helpindex 'dbo.DimCustomer';

-- Harjutus 18: IGNORE_DUP_KEY (DimCustomer.EmailAddress)
ALTER TABLE dbo.DimCustomer DROP CONSTRAINT UQ_DimCustomer_EmailAddress;
CREATE UNIQUE INDEX IX_DimCustomer_EmailAddress
ON dbo.DimCustomer (EmailAddress)
WITH (IGNORE_DUP_KEY = ON);
BEGIN TRANSACTION;
INSERT INTO dbo.DimCustomer (CustomerAlternateKey, EmailAddress, FirstName, LastName)
SELECT 'EE-001', 'ann.kask@test.ee', 'Ann', 'Kask'
UNION ALL
SELECT TOP 1 'EE-002', EmailAddress, 'Mart', 'Tamm' FROM dbo.DimCustomer
UNION ALL
SELECT 'EE-003', 'liis.saar@test.ee', 'Liis', 'Saar';
SELECT CustomerAlternateKey, EmailAddress, FirstName, LastName
FROM dbo.DimCustomer WHERE CustomerAlternateKey LIKE 'EE-%';
ROLLBACK TRANSACTION;
DROP INDEX IX_DimCustomer_EmailAddress ON dbo.DimCustomer;

-- Harjutus 19: indeks BaseRate veerule (kui puudub)
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_DimEmployee_BaseRate')
    CREATE NONCLUSTERED INDEX IX_DimEmployee_BaseRate ON dbo.DimEmployee (BaseRate ASC);
EXECUTE sp_helpindex 'dbo.DimEmployee';

-- Harjutus 20: vahemikupäring
SELECT EmployeeKey, BaseRate
FROM dbo.DimEmployee
WHERE BaseRate > 40 AND BaseRate < 80;

-- Harjutus 21: UPDATE ja DELETE kasutavad indeksit
BEGIN TRANSACTION;
UPDATE dbo.DimEmployee SET BaseRate = BaseRate * 1.1 WHERE BaseRate > 100;
DELETE FROM dbo.ProspectiveBuyer WHERE ProspectiveBuyerKey = 1;
ROLLBACK TRANSACTION;

-- Harjutus 22: sortimine kasvavalt ja kahanevalt
SELECT EmployeeKey, BaseRate FROM dbo.DimEmployee ORDER BY BaseRate;
SELECT EmployeeKey, BaseRate FROM dbo.DimEmployee ORDER BY BaseRate DESC;

-- Harjutus 23: GROUP BY
SELECT BaseRate, COUNT(BaseRate) AS Total
FROM dbo.DimEmployee
GROUP BY BaseRate;

-- Harjutus 24: kaetud ja katmata päring
SELECT BaseRate FROM dbo.DimEmployee WHERE BaseRate > 40;
SELECT BaseRate, FirstName FROM dbo.DimEmployee WHERE BaseRate > 40;

-- Koristamine
DROP INDEX IF EXISTS IX_DimEmployee_BaseRate ON dbo.DimEmployee;
DROP INDEX IF EXISTS IX_DimEmployee_FirstName ON dbo.DimEmployee;
DROP INDEX IF EXISTS UIX_DimEmployee_EmailAddress ON dbo.DimEmployee;
DROP INDEX IF EXISTS IX_FactInternetSales_SalesAmount ON dbo.FactInternetSales;
EXECUTE sp_helpindex 'dbo.DimEmployee';

