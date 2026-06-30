
DELIMITER //
CREATE PROCEDURE BookRide(
IN uid INT,IN did INT,IN pickup VARCHAR(200),IN dropoff VARCHAR(200),IN dist DECIMAL(5,2))
BEGIN
DECLARE fare_amount DECIMAL(10,2);
SET fare_amount=dist*15;
INSERT INTO Rides(user_id,driver_id,pickup_location,drop_location,distance,fare,ride_status)
VALUES(uid,did,pickup,dropoff,dist,fare_amount,'Booked');
END //
DELIMITER ;
