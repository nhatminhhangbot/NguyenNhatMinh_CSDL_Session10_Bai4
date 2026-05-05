CREATE DATABASE session10_bai04;
USE session10_bai04;

CREATE TABLE Pharmacy_Inventory (
	Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
	Drug_Name VARCHAR(255),
	Batch_Number VARCHAR(50),
	Expiry_Date DATE,
	Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES
('Paracetamol', 'LOT-A2', '2025-12-20', 1200),
('Panadol Extra', 'LOT-B2', '2026-01-01', 800),
('Amoxicillin', 'LOT-C2', '2025-08-15', 1000),
('Ibuprofen', 'LOT-D1', '2024-02-28', 250),
('Aspirin', 'LOT-E1', '2024-10-10', 600);

CREATE INDEX idx_drug_expiry ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN SELECT * FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol' AND Expiry_Date <= '2026-12-31';

EXPLAIN SELECT * FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%Para%';

SELECT * FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Para%' AND Expiry_Date <= '2026-12-31';