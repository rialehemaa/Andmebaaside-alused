create database transaktsioonVideo;
use transaktsioonVideo;

--Osa 1. Video näide (tblMailingAddress ja tblPhysicalAddress)
--1. tabel Mailing
CREATE TABLE tblMailingAddress(
AddressId int NOT NULL primary key,
EmployeeNumber int,
HouseNumber nvarchar(50),
StreetAddress nvarchar(50),
City nvarchar(10),
PostalCode nvarchar(50));

--tabel Physical
CREATE TABLE tblPhysicalAddress(
AddressId int NOT NULL primary key,
EmployeeNumber int,
HouseNumber nvarchar(50),
StreetAddress nvarchar(50),
City nvarchar(10),
PostalCode nvarchar(50));

INSERT INTO tblMailingAddress VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');
INSERT INTO tblPhysicalAddress VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

--2. kontroll
SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

--3. protseduur
Create Procedure spUpdateAddress
as
Begin
 Begin Try
  Begin Transaction
   Update tblMailingAddress set City = 'LONDON' 
   where AddressId = 1 and EmployeeNumber = 101
   
   Update tblPhysicalAddress set City = 'LONDON' 
   where AddressId = 1 and EmployeeNumber = 101
  Commit Transaction
 End Try
 Begin Catch
  Rollback Transaction
 End Catch
End

Execute spUpdateAddress
SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

--4. teine UPDATE ebaõnnestub
Alter Procedure spUpdateAddress
as
Begin
 Begin Try
  Begin Transaction
   Update tblMailingAddress set City = 'LONDON12' 
   where AddressId = 1 and EmployeeNumber = 101
   
   Update tblPhysicalAddress set City = 'LONDON LONDON' 
   where AddressId = 1 and EmployeeNumber = 101
  Commit Transaction
 End Try
 Begin Catch
  Rollback Transaction
 End Catch
End

Execute spUpdateAddress

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

--5. ilma transaktsioonita
Update tblMailingAddress set City = 'LONDON12' 
where AddressId = 1 and EmployeeNumber = 101
SELECT * FROM tblMailingAddress;

Update tblPhysicalAddress set City = 'LONDON LONDON' 
where AddressId = 1 and EmployeeNumber = 101
SELECT * FROM tblPhysicalAddress;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

--Osa 2. Sama muster uutel tabelitel: pangaülekanne
--1. tabelid
Create Table tblArveldusarve
(
   KontoId int NOT NULL primary key,
   KliendiNr int,
   Omanik nvarchar(30),
   Saldo decimal(10,2) check (Saldo >= 0)
)

Insert into tblArveldusarve values (1, 201, 'Mari Maasikas', 500.00)
SELECT * FROM tblArveldusarve;

Create Table tblHoiusarve
(
   KontoId int NOT NULL primary key,
   KliendiNr int,
   Omanik nvarchar(30),
   Saldo decimal(10,2) check (Saldo >= 0)
)

Insert into tblHoiusarve values (1, 201, 'Mari Maasikas', 1000.00)
SELECT * FROM tblHoiusarve;

--2. kontrollpäring
Select * from tblArveldusarve
Select * from tblHoiusarve

--3. protseduur
Create Procedure spUlekanne
as
Begin
 Begin Try
  Begin Transaction
   Update tblHoiusarve set Saldo = Saldo + 200
   where KontoId = 1 and KliendiNr = 201

   Update tblArveldusarve set Saldo = Saldo - 200
   where KontoId = 1 and KliendiNr = 201
  Commit Transaction
 End Try
 Begin Catch
  Rollback Transaction
 End Catch
End

Execute spUlekanne

Select * from tblArveldusarve
Select * from tblHoiusarve

--4. summa 1000, teine UPDATE ebaõnnestub
Alter Procedure spUlekanne
as
Begin
 Begin Try
  Begin Transaction
   Update tblHoiusarve set Saldo = Saldo + 1000
   where KontoId = 1 and KliendiNr = 201

   Update tblArveldusarve set Saldo = Saldo - 1000   -- CHECK viga: 300 - 1000 < 0
   where KontoId = 1 and KliendiNr = 201
  Commit Transaction
 End Try
 Begin Catch
  Rollback Transaction
 End Catch
End

Execute spUlekanne
Select * from tblArveldusarve
Select * from tblHoiusarve


--5. ilma transaktsioonita
Update tblHoiusarve set Saldo = Saldo + 1000
where KontoId = 1 and KliendiNr = 201
Select * from tblHoiusarve

Update tblArveldusarve set Saldo = Saldo - 1000   -- viga: CHECK
where KontoId = 1 and KliendiNr = 201
Select * from tblArveldusarve

Select * from tblArveldusarve
Select * from tblHoiusarve

--lisaülesanne: parameeter @Summa
Alter Procedure spUlekanne
@Summa decimal(10,2)
as
Begin
 Begin Try
  Begin Transaction
   Update tblHoiusarve set Saldo = Saldo + @Summa
   where KontoId = 1 and KliendiNr = 201

   Update tblArveldusarve set Saldo = Saldo - @Summa
   where KontoId = 1 and KliendiNr = 201
  Commit Transaction
 End Try
 Begin Catch
  Rollback Transaction
 End Catch
End

EXEC spUlekanne @Summa = 50

Select * from tblArveldusarve
Select * from tblHoiusarve

--Osa 3. Oma tabelid: Kino (koht broneeritakse ja pilet müüakse korraga)

--1. tabelid
Create Table tblKohad
(
   KohtId int NOT NULL primary key,
   Saal nvarchar(20),
   Rida int,
   KohaNr int,
   Staatus nvarchar(12) check (Staatus in ('vaba', 'broneeritud'))
)

Insert into tblKohad values (1, 'Saal 1', 5, 1, 'vaba')
Insert into tblKohad values (2, 'Saal 1', 5, 2, 'vaba')
Insert into tblKohad values (3, 'Saal 1', 5, 3, 'broneeritud')
Insert into tblKohad values (4, 'Saal 1', 5, 4, 'vaba')
Insert into tblKohad values (5, 'Saal 1', 6, 1, 'broneeritud')
Insert into tblKohad values (6, 'Saal 1', 6, 2, 'broneeritud')

Create Table tblPiletid
(
   PiletId int NOT NULL primary key,
   KohtId int,
   Film nvarchar(30),
   Ostja nvarchar(15) NOT NULL,   -- piirang: max 15 märki
   Hind decimal(5,2) check (Hind > 0)
)

Insert into tblPiletid values (101, 3, 'Dune', 'Mari Maasikas', 9.50)
Insert into tblPiletid values (102, 5, 'Dune', 'Jaan Tamm', 9.50)
Insert into tblPiletid values (103, 6, 'Dune', 'Kati Karu', 7.00)

--2. kontrollpäring (käivita pärast iga sammu)
Select * from tblKohad
Select * from tblPiletid

--3. protseduur: koht broneeritakse ja pilet müüakse ühe transaktsioonina
Create Procedure spPiletiMuuk
@KohtId int,
@PiletId int,
@Ostja nvarchar(50),
@Hind decimal(5,2)
as
Begin
 Begin Try
  Begin Transaction
   Update tblKohad set Staatus = 'broneeritud'
   where KohtId = @KohtId

   Insert into tblPiletid values (@PiletId, @KohtId, 'Dune', @Ostja, @Hind)
  Commit Transaction
  Print 'Pilet müüdud, koht broneeritud.'
 End Try
 Begin Catch
  Rollback Transaction
  Print 'Viga: ' + ERROR_MESSAGE()
  Select ERROR_MESSAGE() as Veateade
 End Catch
End

--4. õnnestunud käivitus: koht 1, pilet 104
EXEC spPiletiMuuk @KohtId = 1, @PiletId = 104, @Ostja = 'Peeter Pakk', @Hind = 9.50

Select * from tblKohad
Select * from tblPiletid

--5. ebaõnnestunud käivitus: koht 4, ostja nimi on liiga pikk (üle 15 märgi)
EXEC spPiletiMuuk @KohtId = 4, @PiletId = 105, @Ostja = 'Aleksandra Maasikas-Tamm', @Hind = 9.50

Select * from tblKohad
Select * from tblPiletid
