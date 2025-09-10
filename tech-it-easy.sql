-- User Table
CREATE TABLE Users (
                       username VARCHAR(50)PRIMARY KEY,
                       password VARCHAR(50) NOT NULL,
                       adres VARCHAR(50),
                       functie VARCHAR(50),
                       loonschaal INT CHECK(loonschaal >= 0),
                       vakantiedagen INT CHECK (vakantiedagen >= 0)
);

-- Abstract Product Table
CREATE TABLE Products (
                          id BIGINT PRIMARY KEY,
                          name VARCHAR(100) NOT NULL,
                          brand VARCHAR(100),
                          price DOUBLE PRECISION CHECK(price >= 0),
                          currentStock INT CHECK(currentStock >= 0),
                          sold INT CHECK(sold >= 0),
                          date_sold DATE,
                          type VARCHAR(50) NOT NULL
);

-- Television Table
CREATE TABLE Televisions (
                             id BIGINT PRIMARY KEY,
                             height DOUBLE PRECISION,
                             width DOUBLE PRECISION,
                             schermKwaliteit VARCHAR(50),
                             schermType VARCHAR(50),
                             wifi BOOLEAN,
                             smartTv BOOLEAN,
                             voiceControl BOOLEAN,
                             HDR BOOLEAN,
                             FOREIGN KEY (id) REFERENCES Products(id)
);

-- Remote Controller Table
CREATE TABLE RemoteControllers (
                                   id BIGINT PRIMARY KEY,
                                   smart BOOLEAN,
                                   batteryType VARCHAR(50),
                                   televisionId BIGINT,
                                   FOREIGN KEY (id) REFERENCES Products(id),
                                   FOREIGN KEY (televisionId) REFERENCES Televisions(id)
);

-- Module Table
CREATE TABLE CIModules (
                           id BIGINT PRIMARY KEY,
                           provider VARCHAR(100),
                           encoding VARCHAR(50),
                           televisionId BIGINT,
                           FOREIGN KEY (id) REFERENCES Products(id),
                           FOREIGN KEY (televisionId) REFERENCES Televisions(id)
);

-- Wall Bracket Table
CREATE TABLE WallBrackets (
                              id BIGINT PRIMARY KEY,
                              adjustable BOOLEAN,
                              bevestigingsmethode VARCHAR(50),
                              height DOUBLE PRECISION,
                              width DOUBLE PRECISION,
                              televisionId BIGINT,
                              FOREIGN KEY (id) REFERENCES Products(id),
                              FOREIGN KEY (televisionId) REFERENCES Televisions(id)
);


-- Insert Sample Data
--User
INSERT INTO Users VALUES ('afriani123', 'securePass!', 'Utrechtstraat 12', 'Verkoper', 3, 25);

-- Products
-- Television
INSERT INTO Products VALUES (1, 'Ultra HD OLED', 'LG', 1299.99, 5, 2, '2025-08-01', 'Television');

-- RemoteController
INSERT INTO Products VALUES (2, 'Magic Remote', 'LG', 49.99, 20, 5, '2025-08-10', 'RemoteController');

-- CIModule
INSERT INTO Products VALUES (3, 'Ziggo CI+', 'Ziggo', 29.99, 15, 3, '2025-08-12', 'CIModule');

-- WallBracket
INSERT INTO Products VALUES (4, 'FlexMount', 'Vogel''s', 89.99, 10, 4, '2025-08-15', 'WallBracket');

-- Television
INSERT INTO Televisions VALUES (1, 70.0, 120.0, '4K', 'OLED', TRUE, TRUE, TRUE, TRUE);

-- Remote Controller
INSERT INTO RemoteControllers VALUES (2, TRUE, 'AA', 1);

-- CIModule
INSERT INTO CIModules VALUES (3, 'Ziggo', 'MPEG-4', 1);

--WallBracket
INSERT INTO WallBrackets VALUES (4, TRUE, 'Screws', 30.0, 50.0, 1);


-- Get Full Television Info with Accessories
SELECT
    p.name AS tv_name,
    p.brand,
    t.schermkwaliteit,
    prc.name AS remote_name,
    rc.smart,
    rc.batteryType,
    pci.name AS ci_name,
    ci.provider,
    ci.encoding,
    pwb.name AS bracket_name,
    wb.adjustable,
    wb.bevestigingsmethode
FROM Televisions t
         JOIN Products p ON t.id = p.id
         LEFT JOIN RemoteControllers rc ON rc.televisionId = t.id
         LEFT JOIN Products prc ON rc.id = prc.id
         LEFT JOIN CIModules ci ON ci.televisionId = t.id
         LEFT JOIN Products pci ON ci.id = pci.id
         LEFT JOIN WallBrackets wb ON wb.televisionId = t.id
         LEFT JOIN Products pwb ON wb.id = pwb.id;


--Gebruik select statements om data op te halen.
-- Get All Users
SELECT * FROM Users;

-- Get all Products
SELECT * FROM Products;

-- Get All Remote Controllers
SELECT * FROM RemoteControllers