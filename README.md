# Vehicle Rental System Database

This project contains the SQL schema and queries for a simple Vehicle Rental System. The database is designed to manage users (customers and administrators), a fleet of vehicles, and the booking transactions between them.

## Database Schema Overview

The database consists of three primary tables:

*   **`Users`**: Stores user information, including a unique email, password, contact details, and their role (`Admin` or `Customer`).
*   **`Vehicles`**: Manages the inventory of vehicles, tracking the name, type (e.g., car, bike, truck), model year, unique registration number, rental price, and current availability status (`available`, `rented`, or `maintenance`).
*   **`Bookings`**: Records rental transactions, linking a `user_id` to a `vehicle_id`. It tracks the start and end dates of the rental, the status of the booking (`pending`, `confirmed`, `completed`, `cancelled`), and the total cost. It includes a constraint to ensure the end date is strictly after the start date.

## SQL Queries and Solutions

The `queries.sql` file includes several specific data retrieval operations. Below is a breakdown of each query and its purpose.

### 1. Retrieve Detailed Booking Information

This query fetches a comprehensive list of all bookings, replacing the numeric IDs with human-readable names for both the customer and the vehicle by joining the three tables.

```sql
SELECT b.booking_id, u.name as customer_name, v.name as vehicle_name, b.start_date, b.end_date, b.status 
FROM Bookings as b
JOIN Users as u on u.user_id = b.user_id
JOIN Vehicles as v on v.vehicle_id = b.vehicle_id;
```

### 2. Identify Unbooked Vehicles

This query finds all vehicles in the inventory that have never been associated with any booking. This is useful for identifying underutilized assets. It uses a `NOT EXISTS` clause for efficiency.

```sql
SELECT * FROM Vehicles as v
WHERE NOT EXISTS (
    SELECT status FROM Bookings as b WHERE v.vehicle_id = b.vehicle_id
)
ORDER BY vehicle_id ASC;
```

### 3. List All Available Cars

This query filters the vehicle inventory to show only vehicles that are specifically of type 'car' and are currently 'available' for rent.

```sql
SELECT * FROM Vehicles as v
WHERE (v.type = 'car' AND v.status = 'available');
```

### 4. Find Frequently Booked Vehicles

This query identifies the most popular vehicles by counting how many times each vehicle has been booked and then filtering for those that have been booked more than twice.

```sql
SELECT v.name as vehicle_name, COUNT(b.vehicle_id) as total_bookings 
FROM Bookings as b 
JOIN Vehicles as v on v.vehicle_id = b.vehicle_id
GROUP BY v.name
HAVING COUNT(b.vehicle_id) > 2;
```
