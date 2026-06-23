CREATE TABLE IF NOT EXISTS Salesman(
    Salesman_id TEXT PRIMARY KEY,
    name TEXT,
    city TEXT,
    Commission REAL
);

INSERT INTO Salesman (Salesman_id, name, city, Commission) VALUES
    ('5001', 'INDIAN FAT GUY RAHUL', 'DHAKA', 0.15),
    ('5002', 'PEPSHI MEPSHI DEPSHI KEPSHI', 'CHITTAGONG', 0.13),
    ('5005', 'MAC DONALDOR', 'RAJSHAHI', 0.11),
    ('5006', 'LAMBORGHOMBOR', 'KHULNA', 0.14),
    ('5007', 'FARRARRIRI', 'SYLHET', 0.13),
    ('5003', 'PENALDO MALDO', 'BARISHAL', 0.12);

CREATE TABLE IF NOT EXISTS Customer (
    customer_id TEXT PRIMARY KEY,
    cust_name TEXT,
    city TEXT,
    grade INTEGER,
    Salesman_id TEXT,
    FOREIGN KEY (Salesman_id) REFERENCES Salesman(Salesman_id)
);

INSERT INTO Customer(customer_id, cust_name, city, grade, Salesman_id) VALUES
    ('3002', 'Md. Abul Hasan', 'Dhaka', 100, '5001'),
    ('3007', 'Fatema Begum', 'Dhaka', 200, '5001'),
    ('3005', 'KONTA KINTA', 'Chittagong', 200, '5002'),
    ('3008', 'SELINA AKHTER', 'Rajshahi', 300, '5002'),
    ('3004', 'SASI AMMA', 'KHULNA', 200, '5006'),
    ('3009', 'BILLUS RAHMAN', 'SYLHET', 100, '5003'),
    ('3003', 'JAHANGIR KHAN', 'BARISHAL', 200, '5007'),
    ('3001', 'SHANAZ PARVEEN', 'RAJSHAHI', NULL, '5005');

-- Create Orders table with Bangladeshi context (purch_amt in Taka - BDT)
CREATE TABLE IF NOT EXISTS Orders(
  ord_no TEXT PRIMARY KEY,
  purch_amt REAL,  
  ord_date TEXT,
  customer_id TEXT,
  Salesman_id TEXT,
  FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
  FOREIGN KEY (Salesman_id) REFERENCES Salesman(Salesman_id)
);

INSERT INTO Orders(ord_no, purch_amt, ord_date, customer_id, Salesman_id)
VALUES
  ('70001',150.5,'2012-10-05','3005','5002'),  -- Removed quotes around numbers
  ('70009',270.65,'2012-09-10','3001','5001'),
  ('70002',65.26,'2012-10-05','3002','5003'),
  ('70004',110.5,'2012-08-17','3009','5007'),
  ('70007',948.5,'2012-09-10','3005','5005'),
  ('70005',2400.6,'2012-07-27','3007','5006');
  

SELECT Customer.cust_name AS "Customer", Customer.grade AS "Grade"
FROM Orders 
JOIN Salesman ON Orders.Salesman_id = Salesman.Salesman_id
JOIN Customer ON Orders.Customer_id = Customer.customer_id
WHERE Customer.grade IS NOT NULL;

SELECT Customer.cust_name AS "Customer",
Customer.city AS "City",
Salesman.name as "Salesman",
Salesman.Commission
FROM Customer
JOIN Salesman ON Customer.Salesman_id = Salesman.Salesman_id
WHERE Salesman.Commission BETWEEN 0.12 AND 0.14;