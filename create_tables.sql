
-- Create Database
CREATE DATABASE RideBookingDB;
USE RideBookingDB;
CREATE TABLE Users(
 user_id INT PRIMARY KEY AUTO_INCREMENT,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(100) UNIQUE NOT NULL,
 phone VARCHAR(15) UNIQUE NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Drivers(
 driver_id INT PRIMARY KEY AUTO_INCREMENT,
 name VARCHAR(100) NOT NULL,
 phone VARCHAR(15) UNIQUE,
 license_number VARCHAR(50) UNIQUE,
 status ENUM('Available','Busy') DEFAULT 'Available'
);
CREATE TABLE Vehicles(
 vehicle_id INT PRIMARY KEY AUTO_INCREMENT,
 driver_id INT,
 vehicle_number VARCHAR(20) UNIQUE,
 vehicle_type VARCHAR(30),
 FOREIGN KEY(driver_id) REFERENCES Drivers(driver_id)
);
CREATE TABLE Rides(
 ride_id INT PRIMARY KEY AUTO_INCREMENT,
 user_id INT,
 driver_id INT,
 pickup_location VARCHAR(200),
 drop_location VARCHAR(200),
 distance DECIMAL(5,2),
 fare DECIMAL(10,2),
 ride_status ENUM('Booked','In Progress','Completed','Cancelled'),
 ride_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(user_id) REFERENCES Users(user_id),
 FOREIGN KEY(driver_id) REFERENCES Drivers(driver_id)
);
CREATE TABLE Payments(
 payment_id INT PRIMARY KEY AUTO_INCREMENT,
 ride_id INT,
 amount DECIMAL(10,2),
 payment_method ENUM('Cash','UPI','Card'),
 payment_status ENUM('Pending','Paid'),
 FOREIGN KEY(ride_id) REFERENCES Rides(ride_id)
);
CREATE TABLE Ratings(
 rating_id INT PRIMARY KEY AUTO_INCREMENT,
 ride_id INT,
 user_rating INT CHECK(user_rating BETWEEN 1 AND 5),
 review TEXT,
 FOREIGN KEY(ride_id) REFERENCES Rides(ride_id)
);
