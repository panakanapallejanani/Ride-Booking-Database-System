
INSERT INTO Users(name,email,phone) VALUES
('Janani','janani@gmail.com','9876543210'),
('Ravi','ravi@gmail.com','9876543211'),
('Anu','anu@gmail.com','9876543212');
INSERT INTO Drivers(name,phone,license_number,status) VALUES
('Arun','9999999991','DL001','Available'),
('Kiran','9999999992','DL002','Available');
INSERT INTO Vehicles(driver_id,vehicle_number,vehicle_type) VALUES
(1,'AP39AB1234','Sedan'),
(2,'AP39CD5678','SUV');
INSERT INTO Rides(user_id,driver_id,pickup_location,drop_location,distance,fare,ride_status) VALUES
(1,1,'Railway Station','College',10,250,'Completed'),
(2,2,'Bus Stand','Airport',20,450,'Completed');
INSERT INTO Payments(ride_id,amount,payment_method,payment_status) VALUES
(1,250,'UPI','Paid'),
(2,450,'Card','Paid');
INSERT INTO Ratings(ride_id,user_rating,review) VALUES
(1,5,'Excellent'),
(2,4,'Good');
