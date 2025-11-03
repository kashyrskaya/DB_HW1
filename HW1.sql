DROP TABLE IF EXISTS Contract_Car CASCADE;
DROP TABLE IF EXISTS Payment CASCADE;
DROP TABLE IF EXISTS Maintenance CASCADE;
DROP TABLE IF EXISTS Contract CASCADE;
DROP TABLE IF EXISTS Employee CASCADE;
DROP TABLE IF EXISTS Car CASCADE;
DROP TABLE IF EXISTS Manufacturer CASCADE;
DROP TABLE IF EXISTS Branch CASCADE;
DROP TABLE IF EXISTS Customer CASCADE;


CREATE TABLE Customer (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20)
);

CREATE TABLE Branch (
    branch_id SERIAL PRIMARY KEY,
    city VARCHAR(100),
    address VARCHAR(150),
    phone_number VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE Manufacturer (
    manufacturer_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Car (
    car_id SERIAL PRIMARY KEY,
    manufacturer_id INT REFERENCES Manufacturer(manufacturer_id) ON DELETE SET NULL,
    model VARCHAR(100) NOT NULL,
    registration_number VARCHAR(20) UNIQUE NOT NULL,
    category VARCHAR(50),
    status VARCHAR(20) CHECK (status IN ('available', 'rented', 'maintenance')),
    mileage NUMERIC(10,1) DEFAULT 0 CHECK (mileage >= 0),
    branch_id INT REFERENCES Branch(branch_id) ON DELETE SET NULL
);

CREATE TABLE Employee (
    employee_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(50),
    manager_id INT REFERENCES Employee(employee_id) ON DELETE SET NULL,
    branch_id INT REFERENCES Branch(branch_id) ON DELETE SET NULL
);

CREATE TABLE Contract (
    contract_id SERIAL PRIMARY KEY,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL CHECK (total_amount >= 0),
    customer_id INT NOT NULL REFERENCES Customer(customer_id) ON DELETE CASCADE,
    employee_id INT REFERENCES Employee(employee_id) ON DELETE SET NULL
);

CREATE TABLE Payment (
    payment_id SERIAL PRIMARY KEY,
    amount NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    payment_date DATE NOT NULL,
    contract_id INT NOT NULL REFERENCES Contract(contract_id) ON DELETE CASCADE
);

CREATE TABLE Maintenance (
    maintenance_id SERIAL PRIMARY KEY,
    maintenance_date DATE NOT NULL,
    maintenance_type VARCHAR(100),
    car_id INT NOT NULL REFERENCES Car(car_id) ON DELETE CASCADE
);

CREATE TABLE Contract_Car (
    contract_id INT NOT NULL REFERENCES Contract(contract_id) ON DELETE CASCADE,
    car_id INT NOT NULL REFERENCES Car(car_id) ON DELETE CASCADE,
    PRIMARY KEY (contract_id, car_id)
);


