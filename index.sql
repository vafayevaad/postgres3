CREATE DATABASE shopping_db;

CREATE TABLE Customers (
    id SERIAL PRIMARY KEY,       
    ism VARCHAR(50) NOT NULL,    
    telefon VARCHAR(20)          
);

CREATE TABLE Products (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(100) NOT NULL,
    narxi DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Orders (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    product_id INT,
    miqdor INT NOT NULL,
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES Customers(id) ON DELETE CASCADE,
    CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES Products(id) ON DELETE CASCADE
);

INSERT INTO Customers (ism, telefon) VALUES
('Ali Valiyev', '+998901234567'),
('Olim Toshov', '+998912345678'),
('Zilola Karimova', '+998933456789'),
('Sardor Rahimov', '+998944567890'),
('Madina Umarova', '+998955678901');


INSERT INTO Products (nomi, narxi) VALUES
('iPhone 15', 1200.00),
('MacBook Air', 1500.00),
('AirPods Pro', 250.00),
('Samsung TV', 800.00),
('Powerbank', 40.00),
('Apple Watch', 400.00);

INSERT INTO Orders (customer_id, product_id, miqdor) VALUES
(1, 1, 1), 
(1, 3, 2), 
(2, 2, 1), 
(3, 4, 1), 
(4, 5, 5);

SELECT c.ism AS mijoz_ismi, o.id AS buyurtma_id, o.miqdor
FROM Customers c
INNER JOIN Orders o ON c.id = o.customer_id;

SELECT o.id AS buyurtma_id, c.ism AS mijoz_ismi, p.nomi AS mahsulot_nomi, o.miqdor
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.id
INNER JOIN Products p ON o.product_id = p.id;

SELECT p.id, p.nomi, p.narxi
FROM Products p
LEFT JOIN Orders o ON p.id = o.product_id
WHERE o.id IS NULL;

SELECT c.ism AS mijoz_ismi, o.id AS buyurtma_id, o.miqdor
FROM Customers c
FULL JOIN Orders o ON c.id = o.customer_id;

CREATE TABLE Students (
    id SERIAL PRIMARY KEY,
    ism VARCHAR(50) NOT NULL
);

CREATE TABLE Courses (
    id SERIAL PRIMARY KEY,
    nomi VARCHAR(100) NOT NULL
);

CREATE TABLE Enrollments (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id), -- Ikkala kalit birgalikda asosiy kalit bo'ladi
    CONSTRAINT fk_student FOREIGN KEY (student_id) REFERENCES Students(id) ON DELETE CASCADE,
    CONSTRAINT fk_course FOREIGN KEY (course_id) REFERENCES Courses(id) ON DELETE CASCADE
);

INSERT INTO Students (ism) VALUES
('Asilbek'),
('Jasur'),
('Shahlo'),
('Kamola');

INSERT INTO Courses (nomi) VALUES
('Ma''lumotlar bazasi (SQL)'),
('Python Dasturlash'),
('Frontend (React)'),
('Kiberxavfsizlik');

INSERT INTO Enrollments (student_id, course_id) VALUES
(1, 1), 
(1, 2), 
(2, 2), 
(3, 1), 
(3, 3);

SELECT s.ism AS talaba_ismi, c.nomi AS kurs_nomi
FROM Students s
INNER JOIN Enrollments e ON s.id = e.student_id
INNER JOIN Courses c ON e.course_id = c.id;

SELECT s.ism AS talaba_ismi, c.nomi AS kurs_nomi
FROM Students s
FULL JOIN Enrollments e ON s.id = e.student_id
FULL JOIN Courses c ON e.course_id = c.id
WHERE e.student_id IS NULL OR e.course_id IS NULL;