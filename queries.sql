CREATE TABLE Users (
  user_id SERIAL PRIMARY KEY,
  name VARCHAR(50),
  email VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255),
  phone VARCHAR(15),
  role VARCHAR(10) NOT NULL DEFAULT 'Customer' CHECK (role IN ('Admin', 'Customer'))
);

CREATE TABLE Vehicles (
  vehicle_id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  type VARCHAR(10) NOT NULL,
  model VARCHAR(15),
  registration_number VARCHAR(10) NOT NULL UNIQUE,
  rental_price INT NOT NULL CHECK (rental_price > 0),
  status VARCHAR(15) NOT NULL DEFAULT 'available' CHECK (status IN ('available', 'rented', 'maintenance'))
);

CREATE TABLE Bookings (
  booking_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES Users(user_id) ON DELETE CASCADE,
  vehicle_id INTEGER NOT NULL REFERENCES Vehicles(vehicle_id) ON DELETE CASCADE,
  start_date DATE,
  end_date DATE,
  status VARCHAR(10) NOT NULL CHECK (status IN ('pending','confirmed','completed','cancelled')),
  total_cost INT NOT NULL CHECK (total_cost > 0),
  CONSTRAINT valid_date_range CHECK (end_date > start_date)
);


INSERT INTO Users (user_id, name, email, phone, role) VALUES
(1, 'Alice', 'alice@example.com', '1234567890', 'Customer'),
(2, 'Bob', 'bob@example.com', '0987654321', 'Admin'),
(3, 'Charlie', 'charlie@example.com', '1122334455', 'Customer');


INSERT INTO Vehicles (vehicle_id, name, type, model, registration_number, rental_price, status) VALUES
(1, 'Toyota Corolla', 'car',   '2022', 'ABC-123', 50,  'available'),
(2, 'Honda Civic',    'car',   '2021', 'DEF-456', 60,  'rented'),
(3, 'Yamaha R15',     'bike',  '2023', 'GHI-789', 30,  'available'),
(4, 'Ford F-150',     'truck', '2020', 'JKL-012', 100, 'maintenance');


INSERT INTO Bookings (booking_id, user_id, vehicle_id, start_date, end_date, status, total_cost) VALUES
(1, 1, 2, '2023-10-01', '2023-10-05', 'completed', 240),
(2, 1, 2, '2023-11-01', '2023-11-03', 'completed', 120),
(3, 3, 2, '2023-12-01', '2023-12-02', 'confirmed',  60),
(4, 1, 1, '2023-12-10', '2023-12-12', 'pending',   100);

SELECT b.booking_id, u.name as customer_name, v.name as vehicle_name, b.start_date, b.end_date, b.status FROM Bookings as b
JOIN Users as u on u.user_id = b.user_id
JOIN Vehicles as v on v.vehicle_id = b.vehicle_id;

SELECT * FROM Vehicles as v
WHERE NOT EXISTS (SELECT status FROM Bookings as b WHERE v.vehicle_id = b.vehicle_id)
ORDER BY vehicle_id ASC;

SELECT * FROM Vehicles as v
WHERE( v.type = 'car' AND v.status = 'available');

SELECT v.name as vehicle_name, COUNT(b.vehicle_id) as total_bookings FROM Bookings as b 
JOIN Vehicles as v on v.vehicle_id = b.vehicle_id
GROUP BY v.name
HAVING COUNT(b.vehicle_id) > 2;