-- Drop existing tables if they exist
DROP TABLE IF EXISTS Part_Retailers;
DROP TABLE IF EXISTS Motorcycle_Parts;
DROP TABLE IF EXISTS Retailers;
DROP TABLE IF EXISTS Parts;
DROP TABLE IF EXISTS Motorcycles;

-- Create Motorcycles Table
CREATE TABLE IF NOT EXISTS Motorcycles (
    Motorcycle_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Model TEXT NOT NULL,
    Make TEXT NOT NULL,
    Year INTEGER NOT NULL
);

-- Create Parts Table
CREATE TABLE IF NOT EXISTS Parts (
    Part_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL,
    Type TEXT NOT NULL,
    Attribute TEXT
);

-- Create Retailers Table
CREATE TABLE IF NOT EXISTS Retailers (
    Retailer_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL,
    Website_URL TEXT NOT NULL
);

-- Create Motorcycle_Parts Table
CREATE TABLE IF NOT EXISTS Motorcycle_Parts (
    Motorcycle_ID INTEGER,
    Part_ID INTEGER,
    Compatible_Year_Range TEXT,
    FOREIGN KEY (Motorcycle_ID) REFERENCES Motorcycles(Motorcycle_ID),
    FOREIGN KEY (Part_ID) REFERENCES Parts(Part_ID),
    PRIMARY KEY (Motorcycle_ID, Part_ID)
);

-- Create Part_Retailers Table
CREATE TABLE IF NOT EXISTS Part_Retailers (
    Part_ID INTEGER,
    Retailer_ID INTEGER,
    Price DECIMAL(10, 2),
    FOREIGN KEY (Part_ID) REFERENCES Parts(Part_ID),
    FOREIGN KEY (Retailer_ID) REFERENCES Retailers(Retailer_ID),
    PRIMARY KEY (Part_ID, Retailer_ID)
);

-- Insert data into Motorcycles
INSERT INTO Motorcycles (Model, Make, Year) VALUES 
('YZF-R1', 'Yamaha', 2023),
('GSX-R1000', 'Suzuki', 2022);

-- Insert data into Parts
INSERT INTO Parts (Name, Type, Attribute) VALUES 
('VOQOM Brake Pad for Yamaha', 'Brake Pads', 'Compatible with YZF-R1 (2022-2023)'),
('Two Brothers Slip-On Exhaust', 'Exhaust System', 'Compatible with YZF-R1 (2015-2023)'),
('BATTLAX RACING STREET RS10', 'Tires', 'Compatible with YZF-R1 (2020-2023)'),
('Yoshimura Titanium Full Exhaust', 'Exhaust System', 'Compatible with GSX-R1000 2022'),
('Akrapovic Evolution GP Full System Titanium', 'Exhaust System', 'Compatible with GSX-R1000 2022');

-- Insert data into Retailers
INSERT INTO Retailers (Name, Website_URL) VALUES 
('Bayside performance', 'https://www.baysideperformance.ca/'),
('Yoshimura', 'https://www.yoshimura-rd.com/'),
('Bridgestone', 'https://www.bridgestone.com/'),
('Motostarz', 'https://motostarz.ca/'),
('Amazon', 'https://www.amazon.ca/');

-- Insert data into Motorcycle_Parts
INSERT INTO Motorcycle_Parts (Motorcycle_ID, Part_ID, Compatible_Year_Range) VALUES 
(1, 1, '2022-2023'),
(1, 2, '2015-2023'),
(1, 3, '2020-2023'),
(2, 4, '2022'),
(2, 5, '2022');

-- Insert data into Part_Retailers
INSERT INTO Part_Retailers (Part_ID, Retailer_ID, Price) VALUES 
(1, 5, 129.99),
(2, 4, 599.99),
(3, 3, 249.99),
(4, 2, 550.00),
(5, 1, 620.00);

-- Update Motorcycle_Parts (Example of possible update queries if necessary)
-- UPDATE Motorcycle_Parts SET Motorcycle_ID = (SELECT Motorcycle_ID FROM Motorcycles WHERE Model = 'YZF-R1') WHERE Motorcycle_ID = 1;
-- UPDATE Motorcycle_Parts SET Motorcycle_ID = (SELECT Motorcycle_ID FROM Motorcycles WHERE Model = 'GSX-R1000') WHERE Motorcycle_ID = 2;