-- "בסיעתא דשמיא" --
-- מאגר דירות נופש --


--יצירת המסד נתונים
CREATE DATABASE newDB
USE newDB


--יצירת הטבלאות
CREATE TABLE renter
(
	renteID varchar(10) PRIMARY KEY,
	firstname varchar(10),
	lastname varchar(10),
	phone varchar(12),
	fax varchar(12)
)
GO

CREATE TABLE city
(
	CodeCity smallint PRIMARY KEY IDENTITY(100, 10),
	city varchar(10),
)
GO

ALTER TABLE apartment
(
	ApartmentCode smallint PRIMARY KEY IDENTITY(1, 1),
	CodeCity smallint REFERENCES city,
	renterID varchar(10) REFERENCES renter,
	street varchar(10),
	NumOfRooms tinyint NOT NULL,
	apartment_num smallint,
	NumOfBads smallint NOT NULL,
	AirConditioner bit, -- אין מזגן 0 יש מזגן 1
	PriceForDay money,
	ApartmentCodeToJoin smallint REFERENCES apartment(ApartmentCode),

	CONSTRAINT CK_apartment_PriceForDay CHECK(PriceForDay BETWEEN 500 AND 5000)
)
GO

CREATE TABLE tenant
(
	tenantID varchar(10) PRIMARY KEY,
	firstname varchar(10),
	lastname varchar(10),
	phone varchar(12),
	NumOfChildren smallint
)
GO

CREATE TABLE orders
(
	OrderCode smallint PRIMARY KEY IDENTITY(10, 10),
	ApartmentCode smallint FOREIGN KEY REFERENCES apartment ,
	tenantID varchar(10) FOREIGN KEY REFERENCES tenant,
	DateStart date,
	DateFinish date

	CONSTRAINT CK_orders_DateStart CHECK (DateStart <= DateFinish) 
)
GO


--הוספת אילוצים
ALTER TABLE orders
ADD DEFAULT GETDATE() FOR DateStart 

ALTER TABLE orders
ADD DEFAULT GETDATE() FOR DateFinish 

ALTER TABLE tenant
ADD CONSTRAINT DF_tenant_phone DEFAULT 'UnKnown Phone' FOR phone

ALTER TABLE renter
ADD CONSTRAINT DF_renter_phone DEFAULT 'UnKnown Phone' FOR phone

ALTER TABLE renter
ADD CONSTRAINT DF_renter_fax DEFAULT 'UnKnown Fax' FOR fax


--הכנסת הנתונים לטבלאות
CREATE PROCEDURE InsertRenter (@rentID varchar(10), @firstname varchar(10), @lastname varchar(10), @phone varchar(12), @fax varchar(12))
AS
BEGIN
	INSERT INTO renter(renteID, firstname, lastname, phone, fax)
	VALUES (@rentID, @firstname, @lastname, @phone, @fax)
END
GO

CREATE PROCEDURE InsertCity (@city varchar(10)) 
AS
BEGIN
	INSERT INTO city(City)
	VALUES (@city)
END
GO

CREATE PROCEDURE InsertApartment (@CodeCity smallint, @rentID varchar(10), @street varchar(10), @NumOfRooms tinyint, @ApartmentNum smallint, @NumOfBads smallint, @AirConditioner bit, @PriceForDay money, @ApartmentCodeToJoin smallint) 
AS
BEGIN
	INSERT INTO apartment(code_city, renterID, street, NumOfRooms, apartment_num, NumOfBads, AirConditioner, PriceForDay, ApartmentCodeToJoin)
	VALUES (@CodeCity, @rentID, @street, @NumOfRooms, @ApartmentNum, @NumOfBads, @AirConditioner, @PriceForDay, @ApartmentCodeToJoin)
END
GO

CREATE PROCEDURE InsertTenant (@tenantID varchar(10), @firstname varchar(10), @lastname varchar(10), @phone varchar(12), @NumOfChildren smallint) 
AS
BEGIN
	INSERT INTO tenant(tenantID, firstname, lastname, phone, NumOfChildren)
	VALUES (@tenantID, @firstname, @lastname, @phone, @NumOfChildren)
END
GO

CREATE PROCEDURE InsertOrders (@ApartmentCode smallint, @tenantID varchar(10), @DateStart date, @DateFinish date) 
AS
BEGIN
	INSERT INTO orders(ApartmentCode, tenantID, DateStart, DateFinish)
	VALUES (@ApartmentCode, @tenantID, @DateStart, @DateFinish)
END
GO

EXECUTE InsertRenter 111111111,	'שרה',	'לוי',	'0504177777',	'029999999'
GO
INSERT INTO renter(renteID, firstname, lastname, phone, fax)
VALUES(222222222, 'רבקה',	'ישראלי', '0527600000',	DEFAULT)
GO
EXECUTE InsertRenter 333333333,	'לאה',	'ישראלזון',	'0534188888',	'029997777'
GO
EXECUTE InsertRenter 444444444,	'רחל',	'לוין',	'0556799999',	'035791111'
GO
EXECUTE InsertRenter 555555555,	'לאה',	'לוינגר',	'0533122222',	'046660000'
GO
EXECUTE InsertRenter 666666666,	'רחל',	'לוי',	'0583211111',	'036199999'
GO

EXECUTE InsertCity 'צפת'
GO
EXECUTE InsertCity 'חיפה'
GO
EXECUTE InsertCity 'בני ברק'
GO
EXECUTE InsertCity 'בית שמש'
GO
EXECUTE InsertCity 'ירושלים'
GO

INSERT INTO apartment(code_city, renterID, street, NumOfRooms, apartment_num, NumOfBads, AirConditioner, PriceForDay, ApartmentCodeToJoin)
VALUES(110, 222222222, 'חזון איש',	5,	10,	14,	1,	1600, NULL)
GO
INSERT INTO apartment(code_city, renterID, street, NumOfRooms, apartment_num, NumOfBads, AirConditioner, PriceForDay, ApartmentCodeToJoin)
VALUES(120, 444444444,	'רבי יהודה',	3,	15,	6,	1,	800, NULL)
GO
INSERT INTO apartment(code_city, renterID, street, NumOfRooms, apartment_num, NumOfBads, AirConditioner, PriceForDay, ApartmentCodeToJoin)
VALUES(140, 333333333,	'ירמיהו',	5,	20,	10,	0,	1400, NULL)
GO
INSERT INTO apartment(code_city, renterID, street, NumOfRooms, apartment_num, NumOfBads, AirConditioner, PriceForDay, ApartmentCodeToJoin)
VALUES(130, 111111111,	'רבי עקיבא',	4,	10,	8,	1,	1200, NULL)
GO
INSERT INTO apartment(code_city, renterID, street, NumOfRooms, apartment_num, NumOfBads, AirConditioner, PriceForDay, ApartmentCodeToJoin)
VALUES(130, 444444444,	'אחיעזר',	5,	8,	10,	1,	NULL, NULL)
GO
EXECUTE InsertApartment 130, 111111111,	'רש"י',	3,	1,	8,	1,	1000, 29
GO
EXECUTE InsertApartment 110, 222222222,	'זית',	6,	50,	12,	0,	1800, 26
GO

EXECUTE InsertTenant 121212121,	'אברהם',	'כהנא',	'0504100000',	6
GO
EXECUTE InsertTenant 343434343,	'אהרון',	'כהן',	'0527600000',	6
GO
EXECUTE InsertTenant 565656565,	'יצחק',	'קאהן',	0548400000,	4
GO
INSERT INTO tenant(tenantID, firstname, lastname, phone, NumOfChildren)
VALUES(787878787,	'משה',	'כ"ץ',	'0556700000',	NULL)
GO
EXECUTE InsertTenant 909090909,	'יוסף דוד', 	'כהן',	'0583400000',	0
GO
EXECUTE InsertTenant 101010101,	'יעקב', 	'כהנוביץ',	'0583200000',	12
GO

INSERT INTO orders(ApartmentCode, tenantID, DateStart, DateFinish)
VALUES(10, 787878787,	'10-12-2010',	DEFAULT)
GO
EXECUTE InsertOrders 6, 787878787,	'2010-10-20',	'2010-10-22' --('yyyy-mm-dd')
GO
EXECUTE InsertOrders 12, 101010101,	'2020-08-30',	'2020-09-30'
GO
EXECUTE InsertOrders 7, 565656565,	'2015-10-10',	'2015-10-20'
GO
EXECUTE InsertOrders 6, 909090909,	'2019-04-10',	'2019-04-10'
GO
EXECUTE InsertOrders 9, 101010101, '2021-13-08',	'2021-13-09'
GO


-- פרוצדורה

-- CREATE PROCEDURE ChangeLastName (@NewLastName varchar(10))
-- AS
-- 	UPDATE renter
--	 SET lastname = @NewLastName
-- 	WHERE firstname = 'שרה'
-- GO

-- EXECUTE ChangeLastName 'רוטלוי'
-- GO

-- שיפור הפרוצדורה הקודמת
CREATE PROCEDURE ChangeLastNameByFirstName (@FirstName varchar(10), @NewLastName varchar(10))
AS
	UPDATE renter
	SET lastname = @NewLastName
	WHERE firstname = @FirstName
GO

EXECUTE ChangeLastNameByFirstName 'רוטלוי', 'שרה'
GO

--VIEW הוספת
CREATE VIEW ApartmentDetails
AS
	SELECT a.ApartmentCode AS 'קוד דירה', r.firstname AS 'שם משכיר', r.lastname AS 'שם משפחה משכיר', a.ApartmentCodeToJoin AS 'קוד הדירה הנוספת',
		CASE c.city
			WHEN 'צפת' THEN 'צפון'
			WHEN 'חיפה' THEN 'צפון'
			WHEN 'בני ברק' THEN 'מרכז'
			WHEN 'בית שמש' THEN 'מרכז'
			ELSE 'לא ידוע' 
		END AS 'איזור'
	FROM city c JOIN apartment a
	ON c.CodeCity = a.code_city
	JOIN renter r
	ON a.renterID = r.renteID
	WITH CHECK OPTION
GO
-- SELECT * FROM ApartmentDetails

CREATE VIEW Apartments
AS
	SELECT  a2.ApartmentCode, a2.ApartmentCodeToJoin, a1.NumOfBads + a2.NumOfBads AS [סה"כ מיטות], a1.NumOfRooms + a2.NumOfRooms AS [סה"כ חדרים]
	FROM apartment a1 JOIN apartment a2  --a1 דירה a2 דירה לצירוף 
	ON a1.ApartmentCode = a2.ApartmentCodeToJoin	
	WHERE a2.ApartmentCodeToJoin IS NOT NULL
	WITH CHECK OPTION
GO
-- SELECT * FROM Apartments


-- פונקציה המחזירה סקלאר
CREATE FUNCTION func(@code_city smallint)
RETURNS int
AS
	BEGIN
		DECLARE @max int

		SELECT @max = MAX(ApartmentNum)
		FROM (SELECT code_city, ROW_NUMBER() OVER(PARTITION BY code_city ORDER BY PriceForDay) AS ApartmentNum
				FROM apartment) AS NewTable
		WHERE code_city = @code_city

		RETURN @max
	END
GO 

-- SELECT distinct dbo.func (130), code_city FROM apartment WHERE code_city = 130
-- SELECT distinct dbo.func (120), code_city FROM apartment WHERE code_city = 120
-- SELECT distinct dbo.func (110), code_city FROM apartment WHERE code_city = 110


-- פונקציה המחזירה טבלה
CREATE FUNCTION CountOrders(@day tinyint)
RETURNS table 
AS
	RETURN
			(SELECT tenantID, firstname, lastname
			WHERE DAY(DateFinish) = @day
			GROUP BY tenantID)	
GO

SELECT * FROM CountOrders(20)

-- טריגר
CREATE TRIGGER child ON tenant
FOR UPDATE
	AS
		BEGIN
			IF UPDATE(NumOfChildren)
				BEGIN
					DECLARE @ChildrenInTheBegin smallint
					DECLARE @ChildrenNow smallint
					SELECT @ChildrenInTheBegin = NumOfChildren FROM deleted
					SELECT @ChildrenNow = NumOfChildren FROM inserted
					IF @ChildrenInTheBegin < @ChildrenNow
						PRINT 'מזל טוב! הצטרף תינוק למשפחה'
				END
		END

-- UPDATE tenant SET NumOfChildren = 8 WHERE tenantID = 121212121



