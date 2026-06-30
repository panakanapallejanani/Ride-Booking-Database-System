
SELECT * FROM Users;
SELECT * FROM Drivers;
SELECT * FROM Vehicles;
SELECT * FROM Rides;
SELECT * FROM Payments;
SELECT * FROM Ratings;
SELECT u.name,d.name,r.fare
FROM Rides r
JOIN Users u ON r.user_id=u.user_id
JOIN Drivers d ON r.driver_id=d.driver_id;
SELECT driver_id,SUM(fare) AS TotalEarnings FROM Rides GROUP BY driver_id;
SELECT AVG(user_rating) AS AverageRating FROM Ratings;
SELECT * FROM Rides WHERE ride_status='Completed';
