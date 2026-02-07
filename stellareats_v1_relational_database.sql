SET LINESIZE 500
COLUMN CustomerID FORMAT A10 
COLUMN CustomerFirstName FORMAT A20 
COLUMN CustomerSurname FORMAT A20 
COLUMN CustomerEmail FORMAT A20 
COLUMN CustomerPhone FORMAT A15 
COLUMN ZoneID FORMAT A10
COLUMN DeliveryZone FORMAT A15 
COLUMN ZoneManagerID FORMAT A15 
COLUMN ZoneManagerFirstName FORMAT A20 
COLUMN ZoneManagerSurname FORMAT A20 

COLUMN KitchenManagerID FORMAT A20 
COLUMN KitchenManagerFirstName FORMAT A25
COLUMN KitchenManagerSurname FORMAT A25
COLUMN KitchenID FORMAT A10 
COLUMN KitchenName FORMAT A20
COLUMN MealID FORMAT A6 
COLUMN MealName FORMAT A15
COLUMN MealType FORMAT A15 
COLUMN TeamLeaderID FORMAT A15 
COLUMN TeamLeaderFirstName FORMAT A25
COLUMN TeamLeaderSurname FORMAT A25



CREATE TABLE CustomerTBL (
    CustomerID VARCHAR(5) PRIMARY KEY,
    CustomerFirstName VARCHAR(50) NOT NULL,
    CustomerSurname VARCHAR(50) NOT NULL,
    CustomerEmail VARCHAR(100) NOT NULL,
    CustomerPhone VARCHAR(15) CHECK (REGEXP_LIKE(CustomerPhone, '^\+?\d{10,14}$'))
);

CREATE TABLE OrderTBL (
    OrderID NUMBER(4) PRIMARY KEY,
    CustomerID VARCHAR(5),
    OrderDate DATE Default SYSDATE
);

CREATE TABLE MealTBL (
    MealID VARCHAR(4) PRIMARY KEY,
    KitchenID VARCHAR(4) NOT NULL,
    MealName VARCHAR(15) NOT NULL,
    Calories NUMBER(10,2) NOT NULL,
    Price NUMBER(20,2) NOT NULL,
    DietFriendly VARCHAR(50) CHECK (DietFriendly in ('Vegan', 'Gluten-Free', 'Vegetarian')),
    MealType VARCHAR(15) NOT NULL
);

CREATE TABLE OrderMealTBL (
    OrderID VARCHAR(4) NOT NULL,
    MealID VARCHAR(4) NOT NULL,
    CONSTRAINT pk_OrderMeal PRIMARY KEY (OrderID, MealID)
);

CREATE TABLE KitchenTBL (
    KitchenID VARCHAR(4) PRIMARY KEY,
    KitchenName VARCHAR(20) NOT NULL
);

CREATE TABLE ZoneManagerTBL (
    ZoneManagerID VARCHAR(5) PRIMARY KEY,
    ZoneID VARCHAR(4) NOT NULL,
    RoleID VARCHAR(10) NOT NULL
);

CREATE TABLE DeliveryTBL (
    ZoneID VARCHAR(4) PRIMARY KEY,
    DeliveryZone VARCHAR(30) NOT NULL
);

CREATE TABLE EmployeeTBL (
    EmployeeID VARCHAR(20) PRIMARY KEY,
    RoleID VARCHAR(10),
	FirstName VARCHAR(50) NOT NULL,
	Surname VARCHAR(50) NOT NULL
);

CREATE TABLE RoleTBL(
    RoleID VARCHAR(10) PRIMARY KEY,
    RoleName VARCHAR(40) NOT NULL
);

CREATE TABLE OrderDeliveryTBL (
    OrderDeliveryID NUMBER(4) PRIMARY KEY,
    ZoneID VARCHAR(5) NOT NULL,
	OrderID NUMBER(4) NOT NULL
);

CREATE TABLE DroneTBL (
    DroneID VARCHAR(30) PRIMARY KEY,
    ZoneManagerID VARCHAR(5),
    NoFlyZone VARCHAR(50) CHECK (NoFlyZone in ('Yes', 'No')),
    NarrowStreet VARCHAR(50) CHECK (NarrowStreet in ('Yes', 'No'))
);



---------------------   Alter Table ----------------------------


 
ALTER TABLE OrderTBL
ADD CONSTRAINT fk_Customer FOREIGN KEY (CustomerID) REFERENCES CustomerTBL(CustomerID);

ALTER TABLE MealTBL 
ADD CONSTRAINT fk_Kitchen FOREIGN KEY (KitchenID) REFERENCES KitchenTBL(KitchenID);

ALTER TABLE OrderMealTBL 
ADD CONSTRAINT fk_OrderMeal FOREIGN KEY (MealID) REFERENCES MealTBL(MealID);

ALTER TABLE ZoneManagerTBL 
ADD CONSTRAINT fk_Zone FOREIGN KEY (ZoneID) REFERENCES DeliveryTBL(ZoneID);

ALTER TABLE OrderDeliveryTBL 
ADD CONSTRAINT fk_NewOrder FOREIGN KEY (ZoneID) REFERENCES DeliveryTBL(ZoneID);

ALTER TABLE EmployeeTBL 
ADD CONSTRAINT fk_r FOREIGN KEY (RoleID) REFERENCES RoleTBL(RoleID);

ALTER TABLE ZoneManagerTBL
ADD CONSTRAINT fk_ZoneManagerRole FOREIGN KEY (RoleID) REFERENCES RoleTBL(RoleID);

ALTER TABLE OrderDeliveryTBL 
ADD CONSTRAINT fk_orderID FOREIGN KEY (OrderID) REFERENCES OrderTBL(OrderID);



------------------------------------------------------------------
-------------------  INSERT INTO FILLED --------------------------
------------------------------------------------------------------



-- Inserting data into CustomerTBL
INSERT INTO CustomerTBL VALUES ('C001', 'James', 'Clarke', 'james@email.com', '1234567890');
INSERT INTO CustomerTBL VALUES ('C002', 'Natasha', 'Bill', 'natasha@email.com', '9876530219');
INSERT INTO CustomerTBL VALUES ('C003', 'Christopher', 'Lambie', 'christopher@mail.com', '+44794259050');
INSERT INTO CustomerTBL VALUES ('C004', 'Daniel', 'Smith', 'daniel@email.com', '3456789021');
INSERT INTO CustomerTBL VALUES ('C005', 'Sophia', 'Brown', 'sophia@email.com', '2345678901');
INSERT INTO CustomerTBL VALUES ('C006', 'Emma', 'Davis', 'emma@email.com', '5678901234');
INSERT INTO CustomerTBL VALUES ('C007', 'Michael', 'Miller', 'michael@email.com', '6789012345');
INSERT INTO CustomerTBL VALUES ('C008', 'William', 'Wilson', 'william@email.com', '7890123456');
INSERT INTO CustomerTBL VALUES ('C009', 'Olivia', 'Moore', 'olivia@email.com', '8901234567');
INSERT INTO CustomerTBL VALUES ('C010', 'Liam', 'Taylor', 'liam@email.com', '9012345678');

-- Inserting data into OrderTBL
INSERT INTO OrderTBL VALUES (1001, 'C001', SYSDATE);
INSERT INTO OrderTBL VALUES (1002, 'C002', SYSDATE);
INSERT INTO OrderTBL VALUES (1003, 'C003', SYSDATE);
INSERT INTO OrderTBL VALUES (1004, 'C004', SYSDATE);
INSERT INTO OrderTBL VALUES (1005, 'C005', SYSDATE);
INSERT INTO OrderTBL VALUES (1006, 'C006', SYSDATE);
INSERT INTO OrderTBL VALUES (1007, 'C007', SYSDATE);
INSERT INTO OrderTBL VALUES (1008, 'C008', SYSDATE);
INSERT INTO OrderTBL VALUES (1009, 'C009', SYSDATE);
INSERT INTO OrderTBL VALUES (1010, 'C010', SYSDATE);

-- Inserting data into KitchenTBL
INSERT INTO KitchenTBL VALUES ('K001', 'Red Kitchen');
INSERT INTO KitchenTBL VALUES ('K002', 'Blue Kitchen');
INSERT INTO KitchenTBL VALUES ('K003', 'Yellow Kitchen');
INSERT INTO KitchenTBL VALUES ('K004', 'Gold Kitchen');
INSERT INTO KitchenTBL VALUES ('K005', 'Silver Kitchen');
INSERT INTO KitchenTBL VALUES ('K006', 'Crystal Kitchen');
INSERT INTO KitchenTBL VALUES ('K007', 'Rugby Kitchen');
INSERT INTO KitchenTBL VALUES ('K008', 'Sapphire Kitchen');
INSERT INTO KitchenTBL VALUES ('K009', 'Emerald Kitchen');
INSERT INTO KitchenTBL VALUES ('K010', 'Diamond Kitchen');

-- Inserting data into MealTBL
INSERT INTO MealTBL VALUES ('M001', 'K001', 'Pasta', 400, 12.50, 'Vegetarian', 'Lunch');
INSERT INTO MealTBL VALUES ('M002', 'K002', 'Salad', 200, 10.00, 'Vegan', 'Lunch');
INSERT INTO MealTBL VALUES ('M003', 'K003', 'Pizza', 600, 15.00, NULL, 'Dinner');
INSERT INTO MealTBL VALUES ('M004', 'K004', 'Burger', 700, 14.00, NULL, 'Dinner');
INSERT INTO MealTBL VALUES ('M005', 'K005', 'Sushi', 500, 18.50, 'Gluten-Free', 'Dinner');
INSERT INTO MealTBL VALUES ('M006', 'K006', 'Steak', 800, 20.00, NULL, 'Dinner');
INSERT INTO MealTBL VALUES ('M007', 'K007', 'Soup', 250, 8.50, 'Vegan', 'Lunch');
INSERT INTO MealTBL VALUES ('M008', 'K008', 'Sandwich', 350, 9.00, 'Vegetarian', 'Breakfast');
INSERT INTO MealTBL VALUES ('M009', 'K009', 'Omelette', 300, 7.50, NULL, 'Breakfast');
INSERT INTO MealTBL VALUES ('M010', 'K010', 'Taco', 500, 11.00, NULL, 'Lunch');

-- Inserting data into OrderMealTBL
INSERT INTO OrderMealTBL VALUES (1001, 'M001');
INSERT INTO OrderMealTBL VALUES (1002, 'M002');
INSERT INTO OrderMealTBL VALUES (1003, 'M003');
INSERT INTO OrderMealTBL VALUES (1004, 'M004');
INSERT INTO OrderMealTBL VALUES (1005, 'M005');
INSERT INTO OrderMealTBL VALUES (1006, 'M006');
INSERT INTO OrderMealTBL VALUES (1007, 'M007');
INSERT INTO OrderMealTBL VALUES (1008, 'M008');
INSERT INTO OrderMealTBL VALUES (1009, 'M009');
INSERT INTO OrderMealTBL VALUES (1010, 'M010');

-- Inserting data into ZoneManagerTBL
INSERT INTO ZoneManagerTBL VALUES ('Z001', 'Z01', 'R05');
INSERT INTO ZoneManagerTBL VALUES ('Z002', 'Z02', 'R05');
INSERT INTO ZoneManagerTBL VALUES ('Z003', 'Z03', 'R05');
INSERT INTO ZoneManagerTBL VALUES ('Z004', 'Z04', 'R05');
INSERT INTO ZoneManagerTBL VALUES ('Z005', 'Z05', 'R05');
INSERT INTO ZoneManagerTBL VALUES ('Z006', 'Z06', 'R05');
INSERT INTO ZoneManagerTBL VALUES ('Z007', 'Z07', 'R05');
INSERT INTO ZoneManagerTBL VALUES ('Z008', 'Z08', 'R05');
INSERT INTO ZoneManagerTBL VALUES ('Z009', 'Z09', 'R05');
INSERT INTO ZoneManagerTBL VALUES ('Z010', 'Z10', 'R05');

-- Inserting data into DeliveryTBL
INSERT INTO DeliveryTBL VALUES ('Z01', 'Jesmond');
INSERT INTO DeliveryTBL VALUES ('Z02', 'Gosforth');
INSERT INTO DeliveryTBL VALUES ('Z03', 'Heaton');
INSERT INTO DeliveryTBL VALUES ('Z04', 'Whitley Bay');
INSERT INTO DeliveryTBL VALUES ('Z05', 'Ouseburn');
INSERT INTO DeliveryTBL VALUES ('Z06', 'Quayside');
INSERT INTO DeliveryTBL VALUES ('Z07', 'Central');
INSERT INTO DeliveryTBL VALUES ('Z08', 'Sandyford');
INSERT INTO DeliveryTBL VALUES ('Z09', 'Ponteland');
INSERT INTO DeliveryTBL VALUES ('Z10', 'Airport');

-- Inserting data into EmployeeTBL
INSERT INTO EmployeeTBL VALUES ('E001', 'R01', 'Darren', 'Chin');
INSERT INTO EmployeeTBL VALUES ('E002', 'R02', 'Sophia', 'Smith');
INSERT INTO EmployeeTBL VALUES ('E003', 'R03', 'Michael', 'Brown');
INSERT INTO EmployeeTBL VALUES ('E004', 'R04', 'Emily', 'Davis');
INSERT INTO EmployeeTBL VALUES ('E005', 'R05', 'James', 'Wilson');
INSERT INTO EmployeeTBL VALUES ('E006', 'R06', 'Olivia', 'Taylor');
INSERT INTO EmployeeTBL VALUES ('E007', 'R07', 'Daniel', 'Miller');
INSERT INTO EmployeeTBL VALUES ('E008', 'R08', 'Emma', 'Anderson');
INSERT INTO EmployeeTBL VALUES ('E009', 'R09', 'William', 'Thomas');
INSERT INTO EmployeeTBL VALUES ('E010', 'R10', 'Liam', 'Garcia');


-- Inserting data into RoleTBL
INSERT INTO RoleTBL VALUES ('R01', 'Kitchen Manager');
INSERT INTO RoleTBL VALUES ('R02', 'Team Leader');
INSERT INTO RoleTBL VALUES ('R03', 'Chef');
INSERT INTO RoleTBL VALUES ('R04', 'Cook');
INSERT INTO RoleTBL VALUES ('R05', 'Zone Manager');
INSERT INTO RoleTBL VALUES ('R06', 'Security');
INSERT INTO RoleTBL VALUES ('R07', 'Cleaner');
INSERT INTO RoleTBL VALUES ('R08', 'Customer Service');
INSERT INTO RoleTBL VALUES ('R09', 'Cashier');
INSERT INTO RoleTBL VALUES ('R10', 'Drone Operator');



-- Inserting data into OrderDeliveryTBL
INSERT INTO OrderDeliveryTBL VALUES (2001, 'Z01', 1001);
INSERT INTO OrderDeliveryTBL VALUES (2002, 'Z02', 1002);
INSERT INTO OrderDeliveryTBL VALUES (2003, 'Z03', 1003);
INSERT INTO OrderDeliveryTBL VALUES (2004, 'Z04', 1004);
INSERT INTO OrderDeliveryTBL VALUES (2005, 'Z05', 1005);
INSERT INTO OrderDeliveryTBL VALUES (2006, 'Z06', 1006);
INSERT INTO OrderDeliveryTBL VALUES (2007, 'Z07', 1007);
INSERT INTO OrderDeliveryTBL VALUES (2008, 'Z08', 1008);
INSERT INTO OrderDeliveryTBL VALUES (2009, 'Z09', 1009);
INSERT INTO OrderDeliveryTBL VALUES (2010, 'Z10', 1010);

-- Inserting data into DroneTBL
INSERT INTO DroneTBL VALUES ('D001', 'Z001', 'No', 'No');
INSERT INTO DroneTBL VALUES ('D002', 'Z002', 'Yes', 'No');
INSERT INTO DroneTBL VALUES ('D003', 'Z003', 'No', 'Yes');
INSERT INTO DroneTBL VALUES ('D004', 'Z004', 'Yes', 'Yes');
INSERT INTO DroneTBL VALUES ('D005', 'Z005', 'No', 'No');
INSERT INTO DroneTBL VALUES ('D006', 'Z006', 'Yes', 'No');
INSERT INTO DroneTBL VALUES ('D007', 'Z007', 'No', 'Yes');
INSERT INTO DroneTBL VALUES ('D008', 'Z008', 'Yes', 'Yes');
INSERT INTO DroneTBL VALUES ('D009', 'Z009', 'No', 'No');
INSERT INTO DroneTBL VALUES ('D010', 'Z010', 'Yes', 'No');

SELECT C.CustomerID, 
       C.CustomerFirstName, 
       C.CustomerSurname, 
       C.CustomerEmail, 
       C.CustomerPhone,
       D.ZoneID, 
       D.DeliveryZone,
       E.EmployeeID AS ZoneManagerID, 
       E.FirstName AS ZoneManagerFirstName, 
       E.Surname AS ZoneManagerSurname
FROM CustomerTBL C
JOIN OrderTBL O ON C.CustomerID = O.CustomerID
JOIN OrderDeliveryTBL OD ON O.OrderID = OD.OrderID
JOIN DeliveryTBL D ON OD.ZoneID = D.ZoneID
JOIN ZoneManagerTBL ZM ON D.ZoneID = ZM.ZoneID
JOIN EmployeeTBL E ON E.RoleID = 'R05';


SELECT 
    KM.EmployeeID AS KitchenManagerID,
    KM.FirstName AS KitchenManagerFirstName,
    KM.Surname AS KitchenManagerSurname,
    K.KitchenID,
    K.KitchenName,
    M.MealID,
    M.MealName,
    M.MealType,
    TL.EmployeeID AS TeamLeaderID,
    TL.FirstName AS TeamLeaderFirstName,
    TL.Surname AS TeamLeaderSurname
FROM KitchenTBL K
JOIN MealTBL M ON K.KitchenID = M.KitchenID
JOIN EmployeeTBL KM ON KM.RoleID = 'R01'
JOIN RoleTBL R_KM ON KM.RoleID = R_KM.RoleID AND R_KM.RoleName = 'Kitchen Manager'
LEFT JOIN EmployeeTBL TL ON TL.RoleID = 'R02'
LEFT JOIN RoleTBL R_TL ON TL.RoleID = R_TL.RoleID AND R_TL.RoleName = 'Team Leader'
ORDER BY KitchenManagerID;
