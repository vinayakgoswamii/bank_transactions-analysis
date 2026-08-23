-- ============================================
-- CUSTOMERS
-- ============================================

INSERT INTO customers VALUES
(1, 'Rahul Sharma', 'Male',
 DATE '1998-05-12', 'Delhi', 'Delhi',
 'Savings', DATE '2020-06-15', 742, 850000);

INSERT INTO customers VALUES
(2, 'Priya Verma', 'Female',
 DATE '1995-08-21', 'Mumbai', 'Maharashtra',
 'Savings', DATE '2019-03-10', 785, 1200000);

INSERT INTO customers VALUES
(3, 'Amit Singh', 'Male',
 DATE '1992-11-03', 'Bangalore', 'Karnataka',
 'Current', DATE '2018-01-20', 698, 1500000);

INSERT INTO customers VALUES
(4, 'Sneha Gupta', 'Female',
 DATE '2000-02-17', 'Pune', 'Maharashtra',
 'Savings', DATE '2022-07-05', 812, 650000);

INSERT INTO customers VALUES
(5, 'Arjun Mehta', 'Male',
 DATE '1989-09-28', 'Jaipur', 'Rajasthan',
 'Savings', DATE '2017-11-12', 675, 950000);

COMMIT;

------------------------

INSERT INTO accounts VALUES
(101, 1, 'ACC10001', 'Savings',
 'DEL01', 125000, 'Active', DATE '2020-06-15');

INSERT INTO accounts VALUES
(102, 2, 'ACC10002', 'Savings',
 'MUM01', 250000, 'Active', DATE '2019-03-10');

INSERT INTO accounts VALUES
(103, 3, 'ACC10003', 'Current',
 'BLR01', 480000, 'Active', DATE '2018-01-20');

INSERT INTO accounts VALUES
(104, 4, 'ACC10004', 'Savings',
 'PUN01', 95000, 'Active', DATE '2022-07-05');

INSERT INTO accounts VALUES
(105, 5, 'ACC10005', 'Savings',
 'JAI01', 175000, 'Active', DATE '2017-11-12');

COMMIT;

--------------------------

INSERT INTO branches VALUES
('DEL01', 'Delhi Central Branch', 'Delhi', 'Delhi', 'Rajiv Kapoor');

INSERT INTO branches VALUES
('MUM01', 'Mumbai Main Branch', 'Mumbai', 'Maharashtra', 'Anjali Shah');

INSERT INTO branches VALUES
('BLR01', 'Bangalore Tech Branch', 'Bangalore', 'Karnataka', 'Vikram Rao');

INSERT INTO branches VALUES
('PUN01', 'Pune City Branch', 'Pune', 'Maharashtra', 'Neha Joshi');

INSERT INTO branches VALUES
('JAI01', 'Jaipur Central Branch', 'Jaipur', 'Rajasthan', 'Manish Jain');

COMMIT;

---------------------------

INSERT INTO transactions VALUES
(1001, 101, DATE '2026-01-05',
 'Debit', 2500, 'Groceries',
 'UPI', 'Completed', 'Delhi');

INSERT INTO transactions VALUES
(1002, 101, DATE '2026-01-08',
 'Credit', 50000, 'Salary',
 'Bank Transfer', 'Completed', 'Delhi');

INSERT INTO transactions VALUES
(1003, 102, DATE '2026-01-10',
 'Debit', 8500, 'Shopping',
 'Credit Card', 'Completed', 'Mumbai');

INSERT INTO transactions VALUES
(1004, 103, DATE '2026-01-12',
 'Debit', 15000, 'Travel',
 'Debit Card', 'Completed', 'Bangalore');

INSERT INTO transactions VALUES
(1005, 104, DATE '2026-01-15',
 'Credit', 45000, 'Salary',
 'Bank Transfer', 'Completed', 'Pune');

INSERT INTO transactions VALUES
(1006, 105, DATE '2026-01-18',
 'Debit', 32000, 'Electronics',
 'Credit Card', 'Completed', 'Jaipur');

INSERT INTO transactions VALUES
(1007, 101, DATE '2026-01-20',
 'Debit', 75000, 'Jewellery',
 'UPI', 'Flagged', 'Delhi');

INSERT INTO transactions VALUES
(1008, 102, DATE '2026-01-22',
 'Credit', 100000, 'Investment',
 'Bank Transfer', 'Completed', 'Mumbai');

COMMIT;

--------------------------------
