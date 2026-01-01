-- users table
create table users (
    user_id int primary key,
    name varchar(100),
    email varchar(100) unique,
    phone varchar(20),
    role varchar(20)
);


create table vehicles (
    vehicle_id int primary key,
    name varchar(100),
    type varchar(20),
    model varchar(20),
    registration_number varchar(50) unique,
    rental_price int,
    status varchar(20)
);

-- bookings table
create table bookings (
    booking_id int primary key,
    user_id int,
    vehicle_id int,
    start_date date,
    end_date date,
    status varchar(20),
    total_cost int,
    foreign key (user_id) references users(user_id),
    foreign key (vehicle_id) references vehicles(vehicle_id)
);


-- users data
insert into users values
(1, 'alice', 'alice@example.com', '1234567890', 'customer'),
(2, 'bob', 'bob@example.com', '0987654321', 'admin'),
(3, 'charlie', 'charlie@example.com', '1122334455', 'customer');

-- vehicles data
insert into vehicles values
(1, 'toyota corolla', 'car', '2022', 'abc-123', 50, 'available'),
(2, 'honda civic', 'car', '2021', 'def-456', 60, 'rented'),
(3, 'yamaha r15', 'bike', '2023', 'ghi-789', 30, 'available'),
(4, 'ford f-150', 'truck', '2020', 'jkl-012', 100, 'maintenance');

-- bookings data
insert into bookings values
(1, 1, 2, '2023-10-01', '2023-10-05', 'completed', 240),
(2, 1, 2, '2023-11-01', '2023-11-03', 'completed', 120),
(3, 3, 2, '2023-12-01', '2023-12-02', 'confirmed', 60),
(4, 1, 1, '2023-12-10', '2023-12-12', 'pending', 100);



select
    b.booking_id,
    u.name as customer_name,
    v.name as vehicle_name,
    b.start_date,
    b.end_date,
    b.status
from bookings b
inner join users u
    on b.user_id = u.user_id
inner join vehicles v
    on b.vehicle_id = v.vehicle_id;


-- query 2: not exists
select
    v.vehicle_id,
    v.name,
    v.type,
    v.model,
    v.registration_number,
    v.rental_price,
    v.status
from vehicles v
where not exists (
    select 1
    from bookings b
    where b.vehicle_id = v.vehicle_id
);


-- query 3: where
select
    vehicle_id,
    name,
    type,
    model,
    registration_number,
    rental_price,
    status
from vehicles
where status = 'available'
  and type = 'car';


-- query 4: group by and having
select
    v.name as vehicle_name,
    count(b.booking_id) as total_bookings
from bookings b
inner join vehicles v
    on b.vehicle_id = v.vehicle_id
group by v.name
having count(b.booking_id) > 2;