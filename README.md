# Vehicle Rental System - Database Design & SQL Queries

## Project Overview

This project represents a simplified Vehicle Rental System database.
The main goal of this project is to demonstrate understanding of
database design concepts, Entity Relationship Diagrams (ERD),
primary and foreign keys, and SQL queries.

The system is designed to manage users, vehicles, and bookings
for a vehicle rental business.

---

## Objectives

- Design a proper database schema using ERD
- Understand relationships between tables
- Write SQL queries using JOIN, EXISTS, WHERE, GROUP BY, and HAVING
- Apply real-world business logic in database design

---

## Database Design

The database consists of three main tables:

### Users Table
The Users table stores information about system users.
Each user can be an Admin or a Customer.
Each email address is unique to avoid duplicate accounts.

**Key fields:**
- user_id (Primary Key)
- name
- email (Unique)
- password
- phone
- role

---

### Vehicles Table
The Vehicles table stores information about rental vehicles.
Each vehicle has a unique registration number and an availability status.

**Key fields:**
- vehicle_id (Primary Key)
- vehicle_name
- vehicle_type (car, bike, truck)
- model
- registration_number (Unique)
- rental_price_per_day
- availability_status

---

### Bookings Table
The Bookings table stores booking details.
It connects users and vehicles using foreign keys.
Each booking belongs to one user and one vehicle.

**Key fields:**
- booking_id (Primary Key)
- user_id (Foreign Key → Users)
- vehicle_id (Foreign Key → Vehicles)
- start_date
- end_date
- booking_status
- total_cost

---

## Entity Relationship Diagram (ERD)

The ERD defines the following relationships:

- One user can make multiple bookings (One-to-Many relationship).
- Each booking is linked to exactly one user and one vehicle.
- One vehicle can be booked multiple times by different users.
- Primary keys and foreign keys are used to maintain data integrity.

---

## SQL Queries

All SQL queries are written in the `queries.sql` file.

The following SQL concepts are used:

- INNER JOIN to retrieve booking details with user and vehicle information
- NOT EXISTS to find vehicles that have never been booked
- WHERE clause to filter available vehicles by type
- GROUP BY and HAVING to count bookings per vehicle

---

## How to Use This Project

1. Create the database and tables based on the ERD.
2. Insert sample data into the tables.
3. Run the queries from the `queries.sql` file to view results.

---
