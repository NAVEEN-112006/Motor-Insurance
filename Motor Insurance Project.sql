CREATE DATABASE Motor_Insurance;
USE Motor_Insurance;


-- USERS TABLE
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(30) NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

--  REGION TABLE
CREATE TABLE region (
    region_id INT AUTO_INCREMENT PRIMARY KEY,
    region_name VARCHAR(50) NOT NULL UNIQUE,
    status VARCHAR(20) DEFAULT 'ACTIVE'
);

-- BROKER TABLE
CREATE TABLE broker (
    broker_id INT AUTO_INCREMENT PRIMARY KEY,
    broker_name VARCHAR(100) NOT NULL,
    region_id INT NOT NULL,
    prepaid_balance DECIMAL(12,2) DEFAULT 0,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    FOREIGN KEY(region_id) REFERENCES region(region_id)
);

-- CUSTOMER TABLE
CREATE TABLE customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    gender VARCHAR(10) CHECK(gender IN ('Male','Female')),
    dob DATE NOT NULL,
    phone BIGINT UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE,
    created_date DATE DEFAULT CURRENT_TIMESTAMP
);

-- ADDRESS TABLE
CREATE TABLE address (
    address_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    door_no VARCHAR(20),
    street VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    pincode INT,
    FOREIGN KEY(customer_id) REFERENCES customer(customer_id)
);

-- VEHICLE TYPE TABLE
CREATE TABLE vehicle_type (
    vehicle_type_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_type_name VARCHAR(50) UNIQUE NOT NULL
);

-- VEHICLE TABLE
CREATE TABLE vehicle (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    vehicle_type_id INT NOT NULL,
    vehicle_number VARCHAR(20) UNIQUE NOT NULL,
    company_name VARCHAR(50) NOT NULL,
    model_name VARCHAR(50),
    manufacture_year INT CHECK(manufacture_year >= 2000),
    engine_number VARCHAR(50) UNIQUE,
    chassis_number VARCHAR(50) UNIQUE,
    FOREIGN KEY(customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY(vehicle_type_id) REFERENCES vehicle_type(vehicle_type_id)
);

-- QUOTE TABLE
CREATE TABLE quote_details (
    quote_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    quote_date DATE DEFAULT CURRENT_TIMESTAMP,
    quote_status VARCHAR(20) DEFAULT 'PENDING',
    FOREIGN KEY(customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY(vehicle_id) REFERENCES vehicle(vehicle_id)
);

-- POLICY TYPE TABLE
CREATE TABLE policy_type (
    policy_type_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_name VARCHAR(50) UNIQUE NOT NULL,
    coverage_amount DECIMAL(12,2) CHECK(coverage_amount > 0)
);

-- POLICY TABLE
CREATE TABLE policy (
    policy_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_number VARCHAR(30) UNIQUE NOT NULL,
    customer_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    broker_id INT,
    policy_type_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    policy_status VARCHAR(20) DEFAULT 'ACTIVE',
    FOREIGN KEY(customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY(vehicle_id) REFERENCES vehicle(vehicle_id),
    FOREIGN KEY(broker_id) REFERENCES broker(broker_id),
    FOREIGN KEY(policy_type_id) REFERENCES policy_type(policy_type_id)
);

-- PREMIUM TABLE
CREATE TABLE premium (
    premium_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    base_amount DECIMAL(12,2) CHECK(base_amount > 0),
    tax_amount DECIMAL(12,2) DEFAULT 0,
    total_amount DECIMAL(12,2) CHECK(total_amount > 0),
    due_date DATE,
    FOREIGN KEY(policy_id) REFERENCES policy(policy_id)
);

-- PAYMENT TABLE
CREATE TABLE payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    payment_date DATE,
    payment_mode VARCHAR(30),
    currency VARCHAR(10) DEFAULT 'INR',
    amount DECIMAL(12,2) CHECK(amount > 0),
    payment_status VARCHAR(20) DEFAULT 'SUCCESS',
    FOREIGN KEY(policy_id) REFERENCES policy(policy_id)
);

-- CLAIM DETIALS
CREATE TABLE claim_details (
    claim_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    claim_date DATE,
    claim_amount DECIMAL(12,2) CHECK(claim_amount > 0),
    claim_status VARCHAR(20) DEFAULT 'PENDING',
    remarks VARCHAR(200),
    FOREIGN KEY(policy_id) REFERENCES policy(policy_id)
);

-- RENEWAL TABLE
CREATE TABLE renewal (
    renewal_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    renewal_date DATE,
    renewal_amount DECIMAL(12,2) CHECK(renewal_amount > 0),
    status VARCHAR(20) DEFAULT 'PENDING',
    FOREIGN KEY(policy_id) REFERENCES policy(policy_id)
);

-- REPORT DETIALS TABLE
CREATE TABLE report_details (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    report_name VARCHAR(100),
    generated_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    report_type VARCHAR(50),
    FOREIGN KEY(user_id) REFERENCES users(user_id)
);

				-- INSERT DATA

INSERT INTO users(username,password,role,status) VALUES
('admin1','admin123','ADMIN','ACTIVE'),
('manager1','manager123','MANAGER','ACTIVE'),
('brokeruser1','broker123','BROKER','ACTIVE'),
('staff1','staff123','STAFF','ACTIVE'),
('staff2','staff123','STAFF','ACTIVE'),
('claims1','claim123','CLAIM_OFFICER','ACTIVE'),
('renewal1','renew123','RENEWAL_OFFICER','ACTIVE'),
('finance1','finance123','FINANCE','ACTIVE'),
('support1','support123','SUPPORT','ACTIVE'),
('viewer1','viewer123','VIEWER','ACTIVE'),
('admin2','admin123','ADMIN','ACTIVE'),
('manager2','manager123','MANAGER','ACTIVE'),
('brokeruser2','broker123','BROKER','ACTIVE'),
('staff3','staff123','STAFF','ACTIVE'),
('staff4','staff123','STAFF','ACTIVE'),
('claims2','claim123','CLAIM_OFFICER','ACTIVE'),
('renewal2','renew123','RENEWAL_OFFICER','ACTIVE'),
('finance2','finance123','FINANCE','ACTIVE'),
('support2','support123','SUPPORT','ACTIVE'),
('viewer2','viewer123','VIEWER','ACTIVE');

INSERT INTO region(region_name,status) VALUES
('Chennai','ACTIVE'),
('Coimbatore','ACTIVE'),
('Madurai','ACTIVE'),
('Salem','ACTIVE'),
('Trichy','ACTIVE'),
('Tirunelveli','ACTIVE'),
('Erode','ACTIVE'),
('Vellore','ACTIVE'),
('Thanjavur','ACTIVE'),
('Kanchipuram','ACTIVE'),
('Dindigul','ACTIVE'),
('Karur','ACTIVE'),
('Nagapattinam','ACTIVE'),
('Cuddalore','ACTIVE'),
('Villupuram','ACTIVE'),
('Namakkal','ACTIVE'),
('Krishnagiri','ACTIVE'),
('Dharmapuri','ACTIVE'),
('Ariyalur','ACTIVE'),
('Perambalur','ACTIVE');

INSERT INTO broker(broker_name,region_id,prepaid_balance,status) VALUES
('ABC Insurance',1,50000,'ACTIVE'),
('Star Brokers',2,30000,'ACTIVE'),
('Secure Policy',3,45000,'ACTIVE'),
('SafeLife Brokers',4,25000,'ACTIVE'),
('Prime Insurance',5,35000,'ACTIVE'),
('Trust Brokers',6,40000,'ACTIVE'),
('Elite Insurance',7,28000,'ACTIVE'),
('Royal Brokers',8,50000,'ACTIVE'),
('Max Insurance',9,42000,'ACTIVE'),
('City Brokers',10,32000,'ACTIVE'),
('Unity Insurance',11,38000,'ACTIVE'),
('Golden Brokers',12,27000,'ACTIVE'),
('Shield Insurance',13,33000,'ACTIVE'),
('Reliable Brokers',14,29000,'ACTIVE'),
('National Insurance',15,47000,'ACTIVE'),
('Sunrise Brokers',16,31000,'ACTIVE'),
('Horizon Insurance',17,36000,'ACTIVE'),
('Pioneer Brokers',18,26000,'ACTIVE'),
('Apex Insurance',19,44000,'ACTIVE'),
('Vertex Brokers',20,39000,'ACTIVE');

INSERT INTO customer(first_name,last_name,gender,dob,phone,email) VALUES
('Pooja','R','Female','2002-05-10',9876543210,'pooja@gmail.com'),
('Arun','K','Male','1998-02-14',9876543211,'arun@gmail.com'),
('Karthik','S','Male','1997-08-25',9876543212,'karthik@gmail.com'),
('Divya','M','Female','2001-12-18',9876543213,'divya@gmail.com'),
('Priya','R','Female','1999-06-15',9876543214,'priya@gmail.com'),
('Vijay','P','Male','1995-03-20',9876543215,'vijay@gmail.com'),
('Suresh','K','Male','1994-07-11',9876543216,'suresh@gmail.com'),
('Meena','L','Female','2000-09-09',9876543217,'meena@gmail.com'),
('Rahul','T','Male','1998-11-01',9876543218,'rahul@gmail.com'),
('Keerthi','N','Female','2003-01-30',9876543219,'keerthi@gmail.com'),
('Anitha','V','Female','1999-04-12',9876543220,'anitha@gmail.com'),
('Bala','Murugan','Male','1996-10-05',9876543221,'bala@gmail.com'),
('Deepa','S','Female','2000-02-27',9876543222,'deepa@gmail.com'),
('Gokul','R','Male','1997-06-19',9876543223,'gokul@gmail.com'),
('Harini','P','Female','2001-08-08',9876543224,'harini@gmail.com'),
('Iniyan','M','Male','1995-12-30',9876543225,'iniyan@gmail.com'),
('Janani','K','Female','1998-03-22',9876543226,'janani@gmail.com'),
('Kishore','S','Male','1994-09-14',9876543227,'kishore@gmail.com'),
('Lavanya','R','Female','2002-11-11',9876543228,'lavanya@gmail.com'),
('Manoj','T','Male','1996-01-25',9876543229,'manoj@gmail.com');

INSERT INTO address(customer_id,door_no,street,city,state,pincode) VALUES
(1,'12A','Anna Nagar','Chennai','Tamil Nadu',600040),
(2,'45','Gandhi Street','Coimbatore','Tamil Nadu',641001),
(3,'18','Nehru Road','Madurai','Tamil Nadu',625001),
(4,'20','Market Street','Salem','Tamil Nadu',636001),
(5,'9','Temple Road','Trichy','Tamil Nadu',620001),
(6,'56','Lake View','Erode','Tamil Nadu',638001),
(7,'78','Main Road','Vellore','Tamil Nadu',632001),
(8,'11','North Street','Thanjavur','Tamil Nadu',613001),
(9,'15','South Road','Chennai','Tamil Nadu',600020),
(10,'101','MG Road','Kanchipuram','Tamil Nadu',631501),
(11,'22','Bharathi Street','Dindigul','Tamil Nadu',624001),
(12,'33','Kamaraj Road','Karur','Tamil Nadu',639001),
(13,'44','Periyar Street','Nagapattinam','Tamil Nadu',611001),
(14,'55','Anna Salai','Cuddalore','Tamil Nadu',607001),
(15,'66','Bazaar Street','Villupuram','Tamil Nadu',605602),
(16,'77','Station Road','Namakkal','Tamil Nadu',637001),
(17,'88','Hill Street','Krishnagiri','Tamil Nadu',635001),
(18,'99','Fort Road','Dharmapuri','Tamil Nadu',636701),
(19,'10','River Street','Ariyalur','Tamil Nadu',621704),
(20,'21','Canal Road','Perambalur','Tamil Nadu',621212);

INSERT INTO vehicle_type(vehicle_type_name) VALUES
('Bike'),
('Car'),
('SUV'),
('Truck'),
('Bus'),
('Van'),
('Auto'),
('Electric Bike'),
('Electric Car'),
('Mini Truck'),
('Tractor'),
('Trailer'),
('Electric Scooter'),
('Cab'),
('Tempo'),
('Jeep'),
('Electric Van'),
('Electric Auto'),
('Ambulance'),
('Electric Truck');

INSERT INTO vehicle(customer_id,vehicle_type_id,vehicle_number,
company_name,model_name,manufacture_year,engine_number,chassis_number)
VALUES
(1,2,'TN01AB1234','Hyundai','i20',2022,'ENG001','CH001'),
(2,1,'TN02CD2345','Honda','Shine',2021,'ENG002','CH002'),
(3,3,'TN03EF3456','Mahindra','XUV700',2023,'ENG003','CH003'),
(4,2,'TN04GH4567','Maruti','Swift',2020,'ENG004','CH004'),
(5,2,'TN05IJ5678','Tata','Punch',2022,'ENG005','CH005'),
(6,1,'TN06KL6789','TVS','Apache',2021,'ENG006','CH006'),
(7,6,'TN07MN7890','Maruti','Eeco',2020,'ENG007','CH007'),
(8,5,'TN08OP8901','Ashok Leyland','Bus',2021,'ENG008','CH008'),
(9,9,'TN09QR9012','Tata','Nexon EV',2023,'ENG009','CH009'),
(10,4,'TN10ST0123','Tata','Truck',2022,'ENG010','CH010'),
(11,7,'TN11UV1122','Bajaj','RE Auto',2021,'ENG011','CH011'),
(12,8,'TN12WX2233','Royal Enfield','Electric Bike',2023,'ENG012','CH012'),
(13,10,'TN13YZ3344','Ashok Leyland','Mini Truck',2022,'ENG013','CH013'),
(14,11,'TN14AB4455','Mahindra','Tractor',2021,'ENG014','CH014'),
(15,12,'TN15CD5566','Eicher','Trailer',2020,'ENG015','CH015'),
(16,13,'TN16EF6677','Ather','Electric Scooter',2023,'ENG016','CH016'),
(17,14,'TN17GH7788','Toyota','Innova Cab',2022,'ENG017','CH017'),
(18,15,'TN18IJ8899','Tata','Tempo',2021,'ENG018','CH018'),
(19,16,'TN19KL9900','Mahindra','Thar',2023,'ENG019','CH019'),
(20,20,'TN20MN0011','Tata','Electric Truck',2023,'ENG020','CH020');

INSERT INTO quote_details(customer_id,vehicle_id,quote_status) VALUES
(1,1,'APPROVED'),
(2,2,'PENDING'),
(3,3,'APPROVED'),
(4,4,'REJECTED'),
(5,5,'PENDING'),
(6,6,'APPROVED'),
(7,7,'APPROVED'),
(8,8,'PENDING'),
(9,9,'APPROVED'),
(10,10,'PENDING'),
(11,11,'APPROVED'),
(12,12,'PENDING'),
(13,13,'REJECTED'),
(14,14,'APPROVED'),
(15,15,'PENDING'),
(16,16,'APPROVED'),
(17,17,'PENDING'),
(18,18,'REJECTED'),
(19,19,'APPROVED'),
(20,20,'PENDING');

INSERT INTO policy_type(policy_name,coverage_amount) VALUES
('Third Party',100000),
('Comprehensive',300000),
('Premium',500000),
('Gold',700000),
('Silver',200000),
('Platinum',1000000),
('Basic Bike',50000),
('Basic Car',150000),
('Commercial',800000),
('Corporate',1200000),
('Standard',250000),
('Deluxe',400000),
('Family Plan',600000),
('Business Plan',900000),
('Economy',80000),
('Executive',550000),
('Fleet Cover',1100000),
('Personal Cover',350000),
('Zero Depreciation',750000),
('Add-on Cover',450000);

INSERT INTO policy(policy_number,customer_id,vehicle_id,broker_id,
policy_type_id,start_date,end_date,policy_status)
VALUES
('POL1001',1,1,1,2,'2026-01-01','2027-01-01','ACTIVE'),
('POL1002',2,2,2,1,'2026-01-10','2027-01-10','ACTIVE'),
('POL1003',3,3,3,3,'2026-02-01','2027-02-01','ACTIVE'),
('POL1004',4,4,4,4,'2026-02-15','2027-02-15','ACTIVE'),
('POL1005',5,5,5,5,'2026-03-01','2027-03-01','ACTIVE'),
('POL1006',6,6,6,7,'2026-03-10','2027-03-10','ACTIVE'),
('POL1007',7,7,7,8,'2026-04-01','2027-04-01','ACTIVE'),
('POL1008',8,8,8,9,'2026-04-20','2027-04-20','ACTIVE'),
('POL1009',9,9,9,6,'2026-05-01','2027-05-01','ACTIVE'),
('POL1010',10,10,10,10,'2026-05-15','2027-05-15','ACTIVE'),
('POL1011',11,11,11,11,'2026-06-01','2027-06-01','ACTIVE'),
('POL1012',12,12,12,12,'2026-06-10','2027-06-10','ACTIVE'),
('POL1013',13,13,13,13,'2026-07-01','2027-07-01','ACTIVE'),
('POL1014',14,14,14,14,'2026-07-15','2027-07-15','ACTIVE'),
('POL1015',15,15,15,15,'2026-08-01','2027-08-01','ACTIVE'),
('POL1016',16,16,16,16,'2026-08-10','2027-08-10','ACTIVE'),
('POL1017',17,17,17,17,'2026-09-01','2027-09-01','ACTIVE'),
('POL1018',18,18,18,18,'2026-09-20','2027-09-20','ACTIVE'),
('POL1019',19,19,19,19,'2026-10-01','2027-10-01','ACTIVE'),
('POL1020',20,20,20,20,'2026-10-15','2027-10-15','ACTIVE');

INSERT INTO premium(policy_id,base_amount,tax_amount,total_amount,due_date)
VALUES
(1,10000,1800,11800,'2026-01-05'),
(2,8000,1440,9440,'2026-01-15'),
(3,15000,2700,17700,'2026-02-05'),
(4,12000,2160,14160,'2026-02-20'),
(5,9000,1620,10620,'2026-03-05'),
(6,6000,1080,7080,'2026-03-15'),
(7,7000,1260,8260,'2026-04-05'),
(8,20000,3600,23600,'2026-04-25'),
(9,18000,3240,21240,'2026-05-05'),
(10,25000,4500,29500,'2026-05-20'),
(11,11000,1980,12980,'2026-06-05'),
(12,13000,2340,15340,'2026-06-15'),
(13,9500,1710,11210,'2026-07-05'),
(14,16000,2880,18880,'2026-07-20'),
(15,10500,1890,12390,'2026-08-05'),
(16,14000,2520,16520,'2026-08-15'),
(17,7500,1350,8850,'2026-09-05'),
(18,19000,3420,22420,'2026-09-25'),
(19,22000,3960,25960,'2026-10-05'),
(20,26000,4680,30680,'2026-10-20');

INSERT INTO payment(policy_id,payment_date,payment_mode,amount,payment_status)
VALUES
(1,'2026-01-03','UPI',11800,'SUCCESS'),
(2,'2026-01-12','CARD',9440,'SUCCESS'),
(3,'2026-02-03','NET BANKING',17700,'SUCCESS'),
(4,'2026-02-18','UPI',14160,'SUCCESS'),
(5,'2026-03-03','CARD',10620,'SUCCESS'),
(6,'2026-03-12','UPI',7080,'SUCCESS'),
(7,'2026-04-03','CASH',8260,'SUCCESS'),
(8,'2026-04-23','CARD',23600,'SUCCESS'),
(9,'2026-05-03','UPI',21240,'SUCCESS'),
(10,'2026-05-18','NET BANKING',29500,'SUCCESS'),
(11,'2026-06-03','UPI',12980,'SUCCESS'),
(12,'2026-06-13','CARD',15340,'SUCCESS'),
(13,'2026-07-03','CASH',11210,'SUCCESS'),
(14,'2026-07-18','UPI',18880,'SUCCESS'),
(15,'2026-08-03','CARD',12390,'SUCCESS'),
(16,'2026-08-13','NET BANKING',16520,'SUCCESS'),
(17,'2026-09-03','UPI',8850,'SUCCESS'),
(18,'2026-09-23','CARD',22420,'SUCCESS'),
(19,'2026-10-03','UPI',25960,'SUCCESS'),
(20,'2026-10-18','NET BANKING',30680,'SUCCESS');

INSERT INTO claim_details(policy_id,claim_date,claim_amount,claim_status,remarks)
VALUES
(1,'2026-06-01',50000,'APPROVED','Accident Claim'),
(2,'2026-06-02',10000,'PENDING','Minor Damage'),
(3,'2026-06-03',70000,'APPROVED','Engine Damage'),
(4,'2026-06-04',12000,'REJECTED','Document Missing'),
(5,'2026-06-05',25000,'PENDING','Glass Damage'),
(6,'2026-06-06',15000,'APPROVED','Bike Accident'),
(7,'2026-06-07',30000,'APPROVED','Flood Damage'),
(8,'2026-06-08',90000,'PENDING','Bus Accident'),
(9,'2026-06-09',45000,'APPROVED','Battery Damage'),
(10,'2026-06-10',80000,'PENDING','Truck Accident'),
(11,'2026-06-11',20000,'APPROVED','Auto Collision'),
(12,'2026-06-12',35000,'PENDING','Fire Damage'),
(13,'2026-06-13',18000,'REJECTED','Insufficient Proof'),
(14,'2026-06-14',60000,'APPROVED','Tractor Rollover'),
(15,'2026-06-15',22000,'PENDING','Trailer Damage'),
(16,'2026-06-16',8000,'APPROVED','Scooter Fall'),
(17,'2026-06-17',40000,'PENDING','Cab Collision'),
(18,'2026-06-18',13000,'REJECTED','Late Filing'),
(19,'2026-06-19',55000,'APPROVED','Jeep Accident'),
(20,'2026-06-20',95000,'PENDING','Electric Truck Fire');

INSERT INTO renewal(policy_id,renewal_date,renewal_amount,status)
VALUES
(1,'2027-01-01',12000,'PENDING'),
(2,'2027-01-10',9500,'PENDING'),
(3,'2027-02-01',18000,'PENDING'),
(4,'2027-02-15',14500,'PENDING'),
(5,'2027-03-01',11000,'PENDING'),
(6,'2027-03-10',7500,'PENDING'),
(7,'2027-04-01',8500,'PENDING'),
(8,'2027-04-20',24000,'PENDING'),
(9,'2027-05-01',21500,'PENDING'),
(10,'2027-05-15',30000,'PENDING'),
(11,'2027-06-01',13200,'PENDING'),
(12,'2027-06-10',15600,'PENDING'),
(13,'2027-07-01',11400,'PENDING'),
(14,'2027-07-15',19200,'PENDING'),
(15,'2027-08-01',12600,'PENDING'),
(16,'2027-08-10',16800,'PENDING'),
(17,'2027-09-01',9000,'PENDING'),
(18,'2027-09-20',22800,'PENDING'),
(19,'2027-10-01',26400,'PENDING'),
(20,'2027-10-15',31200,'PENDING');

INSERT INTO report_details(user_id,report_name,report_type)
VALUES
(1,'Customer Report','PDF'),
(2,'Policy Report','PDF'),
(3,'Premium Report','EXCEL'),
(4,'Claim Report','PDF'),
(5,'Payment Report','EXCEL'),
(6,'Broker Report','PDF'),
(7,'Renewal Report','EXCEL'),
(8,'Vehicle Report','PDF'),
(9,'Region Report','PDF'),
(10,'Annual Report','EXCEL'),
(11,'Customer Report','PDF'),
(12,'Policy Report','PDF'),
(13,'Premium Report','EXCEL'),
(14,'Claim Report','PDF'),
(15,'Payment Report','EXCEL'),
(16,'Broker Report','PDF'),
(17,'Renewal Report','EXCEL'),
(18,'Vehicle Report','PDF'),
(19,'Region Report','PDF'),
(20,'Annual Report','EXCEL');


                        -- SQL QUERIES

--  WHERE
 
SELECT * FROM customer WHERE gender = 'Female';

--  ORDER BY

SELECT policy_id, total_amount FROM premium ORDER BY total_amount DESC;

--  LIKE 

SELECT customer_id, first_name, email
FROM customer
WHERE first_name LIKE 'K%';

--  BETWEEN 

SELECT policy_id, total_amount
FROM premium
WHERE total_amount BETWEEN 10000 AND 20000;

--  IN / NOT IN 

SELECT policy_id, policy_number, policy_status
FROM policy
WHERE broker_id IN (1,2,3);

SELECT policy_id, policy_number, broker_id
FROM policy
WHERE broker_id NOT IN (1,2,3);

--  DISTINCT 

SELECT DISTINCT company_name FROM vehicle;

--  LIMIT 

SELECT customer_id, first_name FROM customer LIMIT 5;

--  MAX / MIN 

SELECT MAX(total_amount) AS highest_premium, MIN(total_amount) AS lowest_premium
FROM premium;

--  INNER JOIN 
                 -- table: customer, policy, premium
SELECT c.first_name, p.policy_number, pr.total_amount
FROM customer c
INNER JOIN policy p ON c.customer_id = p.customer_id
INNER JOIN premium pr ON p.policy_id = pr.policy_id;

--  LEFT JOIN 
                 -- table: customer, policy
SELECT c.customer_id, c.first_name, p.policy_number, p.policy_status
FROM customer c
LEFT JOIN policy p ON c.customer_id = p.customer_id;

--  RIGHT JOIN 
                -- table: policy, broker
SELECT b.broker_name, p.policy_number, p.policy_status
FROM policy p
RIGHT JOIN broker b ON p.broker_id = b.broker_id;

--  CROSS JOIN 
			-- shows every possible vehicle_type + policy_type combination
SELECT vt.vehicle_type_name, pt.policy_name
FROM vehicle_type vt
CROSS JOIN policy_type pt
LIMIT 20;

--  SELF JOIN 
                 -- table: customer
                 -- match customers who share the same city (via address) with each other
SELECT a1.city, c1.first_name AS customer_1, c2.first_name AS customer_2
FROM address a1
JOIN address a2 ON a1.city = a2.city AND a1.address_id < a2.address_id
JOIN customer c1 ON a1.customer_id = c1.customer_id
JOIN customer c2 ON a2.customer_id = c2.customer_id;

--  GROUP BY 

SELECT broker_id, COUNT(policy_id) AS total_policies
FROM policy
GROUP BY broker_id;

--  HAVING 
                
SELECT claim_status, SUM(claim_amount) AS total_claim_amount
FROM claim_details
GROUP BY claim_status
HAVING SUM(claim_amount) > 50000;

--  SINGLE-ROW SUBQUERY 
			
SELECT policy_id, total_amount
FROM premium
WHERE total_amount = (SELECT MAX(total_amount) FROM premium);

--  IN SUBQUERY 

SELECT policy_number, policy_status
FROM policy
WHERE policy_id IN (SELECT policy_id FROM claim_details WHERE claim_status = 'APPROVED');

--  (Regular) SUBQUERY in WHERE 
                    -- table: customer, policy, premium
SELECT c.first_name, p.policy_number, pr.total_amount
FROM customer c
JOIN policy p ON c.customer_id = p.customer_id
JOIN premium pr ON p.policy_id = pr.policy_id
WHERE pr.total_amount > (SELECT AVG(total_amount) FROM premium)
ORDER BY pr.total_amount DESC;

--  CASE 

SELECT policy_id, total_amount,
    CASE
        WHEN total_amount >= 20000 THEN 'HIGH PREMIUM'
        WHEN total_amount >= 10000 THEN 'MEDIUM PREMIUM'
        ELSE 'LOW PREMIUM'
    END AS premium_category
FROM premium;

--  UPDATE 

UPDATE customer
SET email = 'pooja_new@gmail.com'
WHERE customer_id = 1;

--  DELETE 

DELETE FROM quote_details
WHERE quote_status = 'REJECTED';

--  ALTER 

ALTER TABLE customer ADD COLUMN alt_phone BIGINT NULL;

--  RENAME 

CREATE TABLE demo_table (
    demo_id INT AUTO_INCREMENT PRIMARY KEY,
    demo_name VARCHAR(50)
);
INSERT INTO demo_table(demo_name) VALUES ('Sample1'),('Sample2'),('Sample3');

RENAME TABLE demo_table TO demo_table_renamed;
ALTER TABLE demo_table_renamed CHANGE COLUMN demo_name  sample_name VARCHAR(50);

SELECT * FROM demo_table_renamed;

--  TRUNCATE 

TRUNCATE TABLE demo_table_renamed;
SELECT * FROM demo_table_renamed;   -- empty now

--  DROP 

DROP TABLE demo_table_renamed;

--  VIEW 

CREATE VIEW customer_policy_view AS
SELECT c.customer_id, c.first_name, p.policy_number, p.policy_status
FROM customer c
JOIN policy p ON c.customer_id = p.customer_id;

SELECT * FROM customer_policy_view;
--  INDEX 

CREATE INDEX idx_policy_number ON policy(policy_number);
CREATE INDEX idx_customer_id ON policy(customer_id);

SELECT policy_id, policy_number, customer_id, policy_status
FROM policy
WHERE policy_number = 'POL1005';

--  FUNCTION 

DELIMITER //
CREATE FUNCTION get_gst(amount DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN amount * 0.18;
END //
DELIMITER ;

SELECT policy_id, total_amount, get_gst(total_amount) AS gst_amount
FROM premium;

--  STORED PROCEDURE (no parameter) 
                       -- table: customer, policy, premium
DELIMITER //
CREATE PROCEDURE get_customer_policy()
BEGIN
    SELECT c.first_name, p.policy_number, pr.total_amount
    FROM customer c
    JOIN policy p ON c.customer_id = p.customer_id
    JOIN premium pr ON p.policy_id = pr.policy_id;
END //
DELIMITER ;

CALL get_customer_policy();

--  STORED PROCEDURE WITH PARAMETER 
                      -- table: customer, policy, premium
DELIMITER //
CREATE PROCEDURE get_policy_by_customer(IN cust_id INT)
BEGIN
    SELECT c.first_name, p.policy_number, pr.total_amount
    FROM customer c
    JOIN policy p ON c.customer_id = p.customer_id
    JOIN premium pr ON p.policy_id = pr.policy_id
    WHERE c.customer_id = cust_id;
END //
DELIMITER ;

CALL get_policy_by_customer(5);

--  TRIGGER 
                     -- table: payment
DELIMITER //
CREATE TRIGGER before_payment_insert
BEFORE INSERT ON payment
FOR EACH ROW
BEGIN
    SET NEW.payment_date = CURDATE();
END //
DELIMITER ;

                           --  DATA VALIDATION TRIGGER 
                           -- blocks invalid data before it gets inserted (claim_amount must be > 0)
DELIMITER //
CREATE TRIGGER before_claim_insert
BEFORE INSERT ON claim_details
FOR EACH ROW
BEGIN
    IF NEW.claim_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Claim amount must be greater than zero';
    END IF;
END //
DELIMITER ;

--  TRANSACTION + COMMIT 

START TRANSACTION;
UPDATE premium SET total_amount = total_amount + 1000 WHERE policy_id = 1;
INSERT INTO payment (policy_id, payment_date, payment_mode, amount, payment_status)
VALUES (1, CURDATE(), 'UPI', 12800, 'SUCCESS');
COMMIT;

--  TRANSACTION + ROLLBACK 

START TRANSACTION;
UPDATE premium SET total_amount = total_amount + 5000 WHERE policy_id = 2;
INSERT INTO payment (policy_id, payment_date, payment_mode, amount, payment_status)
VALUES (2, CURDATE(), 'UPI', 14440, 'SUCCESS');
ROLLBACK;