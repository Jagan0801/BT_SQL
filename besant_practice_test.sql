use vehicle_service_management_system;

create table customers(
customer_id int  primary key,
customer_name varchar(50),
phone_number bigint,
email varchar(50),
city varchar(30)
);

create table vehicles(
vehicle_id int primary key,
customer_id int,
vehicle_number varchar(50),
brand varchar(40),
model varchar(50),
vehicle_type varchar(50),
foreign key(customer_id) references customers(customer_id)
);

create table mechanics(
mechanic_id int primary key,
mechanic_name varchar(50),
specialization varchar(50),
experience int,
phone_number bigint
);

create table service_records (
service_id int primary key,
vehicle_id int,
mechanic_id int,
service_date date,
service_type varchar(50),
problem_description varchar(50),
service_cost decimal(10,2),
STATUS VARCHAR(50),
FOREIGN KEY(vehicle_id) REFERENCES vehicles(vehicle_id),
FOREIGN KEY(mechanic_id) REFERENCES mechanics(mechanic_id)
);


SELECT * FROM customers;
SELECT * FROM vehicles;
SELECT * FROM mechanics;
SELECT * FROM service_records;

INSERT INTO customers
(customer_id, customer_name, phone_number, email, city)
VALUES
(1, 'Adithya', 9876543210, 'adithya@gmail.com', 'Chennai'),
(2, 'Naveen Kumar', 9876543211, 'naveen@gmail.com', 'Thanjavur'),
(3, 'Harish', 9876543212, 'harish@gmail.com', 'Trichy'),
(4, 'Madhan', 9876543213, 'madhan@gmail.com', 'Coimbatore'),
(5, 'Gokul', 9876543214, 'gokul@gmail.com', 'Madurai'),
(6, 'Santhosh', 9876543215, 'santhosh@gmail.com', 'Salem'),
(7, 'Ashwin', 9876543216, 'ashwin@gmail.com', 'Chennai'),
(8, 'Praveen', 9876543217, 'praveen@gmail.com', 'Erode'),
(9, 'Dharun', 9876543218, 'dharun@gmail.com', 'Trichy'),
(10, 'Vignesh', 9876543219, 'vignesh@gmail.com', 'Thanjavur');

INSERT INTO vehicles  (vehicle_id, customer_id, vehicle_number, brand, model, vehicle_type) VALUES
(1, 1, 'TN49AB1234', 'Hyundai', 'Creta', 'SUV'),
(2, 2, 'TN45CD5678', 'Honda', 'City', 'Sedan'),
(3, 3, 'TN50EF9012', 'Maruti', 'Swift', 'Hatchback'),
(4, 4, 'TN48GH3456', 'Tata', 'Nexon', 'SUV'),
(5, 1, 'TN51IJ7890', 'Kia', 'Seltos', 'SUV'),
(6, 2, 'TN49KL2345', 'Toyota', 'Innova', 'MUV'),
(7, 3, 'TN45MN6789', 'Yamaha', 'R15', 'Bike'),
(8, 4, 'TN50OP1234', 'Honda', 'Activa', 'Scooter');

INSERT INTO mechanics (mechanic_id, mechanic_name, specialization, experience, phone_number) values (1, 'Arun', 'Engine Repair', 5, 9876543210),
(2, 'Karthik', 'Brake Repair', 3, 9876543211),
(3, 'Vijay', 'Electrical Repair', 7, 9876543212),
(4, 'Suresh', 'Transmission', 6, 9876543213),
(5, 'Prakash', 'AC Repair', 4, 9876543214),
(6, 'Ramesh', 'Engine Repair', 8, 9876543215),
(7, 'Manoj', 'Wheel Alignment', 2, 9876543216),
(8, 'Dinesh', 'Electrical Repair', 5, 9876543217),
(9, 'Surya', 'Brake Repair', 9, 9876543218),
(10, 'Bala', 'AC Repair', 3, 9876543219);

INSERT INTO service_records
(service_id, vehicle_id, mechanic_id, service_date,
service_type, problem_description, service_cost, status)
VALUES
(1, 1, 2, '2026-11-20', 'Engine Service', 'Engine Noise', 4500.00, 'Completed'),
(2, 1, 1, '2026-11-21', 'Brake Service', 'Brake Failure', 2500.00, 'Completed'),
(3, 2, 3, '2026-11-22', 'Electrical Service', 'Battery Issue', 1800.00, 'Completed'),
(4, 3, 2, '2026-11-23', 'Transmission Service', 'Gear Problem', 6000.00, 'In Progress'),
(5, 4, 4, '2026-11-24', 'AC Service', 'AC Not Cooling', 2200.00, 'Completed'),
(6, 5, 7, '2026-11-25', 'Engine Service', 'Oil Leakage', 3500.00, 'Pending'),
(7, 6, 8, '2026-11-26', 'Wheel Alignment', 'Tyre Alignment', 1200.00, 'Completed'),
(8, 7, 6, '2026-11-27', 'Electrical Service', 'Wiring Issue', 2800.00, 'In Progress'),
(9, 1, 9, '2026-11-28', 'Brake Service', 'Brake Noise', 1500.00, 'Pending'),
(10, 3, 10, '2026-11-29', 'AC Service', 'AC Gas Leakage', 3000.00, 'Completed');

-- Display customer names along with their vehicle numbers.
select c.customer_name,v.vehicle_number from customers c join vehicles v on c.customer_id = v.customer_id; 

-- Display vehicle number, brand, model and customer name.
select c.customer_name,v.vehicle_number,v.brand,v.model from customers c join vehicles v on c.customer_id = v.customer_id;  

-- Display all service records with vehicle numbers.
select sr.*,v.vehicle_number from service_records sr join vehicles v on sr.vehicle_id = v.vehicle_id;

-- Display mechanic names along with their service records.
select m.mechanic_name,sr.* from mechanics m join service_records sr on m.mechanic_id = sr.mechanic_id;

-- Display customer name, vehicle number and service cost.
select c.customer_name,v.vehicle_number,sr.service_cost from customers c join vehicles v on c.customer_id = v.customer_id
join service_records sr on v.vehicle_id = sr.vehicle_id;

-- Display customer name, vehicle number, mechanic name and service type.
select c.customer_name,v.vehicle_number,m.mechanic_name,sr.service_type 
from customers c join vehicles v on  c.customer_id = v.customer_id 
join service_records sr on v.vehicle_id = sr.vehicle_id 
join mechanics m on sr.mechanic_id = m.mechanic_id; 

-- Display customer name, vehicle brand, service date and service cost.
select c.customer_name,v.brand,sr.service_date,sr.service_cost from customers c join vehicles v on c.customer_id = v.vehicle_id 
join service_records sr on v.vehicle_id = sr.vehicle_id;

-- Display mechanic name, customer name and vehicle number.
select m.mechanic_name,c.customer_name,v.vehicle_number from mechanics m join service_records sr on m.mechanic_id = sr.mechanic_id
join vehicles v on sr.vehicle_id = v.vehicle_id
join customers c on v.customer_id = c.customer_id;
 
-- Display all service details including customer, vehicle and mechanic information.
select sr.*,c.customer_name,c.phone_number,v.vehicle_number,v.brand,v.model,m.mechanic_name,m.specialization 
from service_records sr join vehicles v on sr.vehicle_id = v.vehicle_id join customers c on v.customer_id = c.customer_id 
join mechanics m on sr.mechanic_id = m.mechanic_id;

-- Display customers who have received engine repair service.
select distinct c.customer_id,c.customer_name from customers c join vehicles v on c.customer_id = v.customer_id 
join service_records sr on v.vehicle_id = sr.vehicle_id where service_type = 'Engine Service';

-- Display all customers including customers who don't own any vehicle.
select c.customer_id,c.customer_name,v.vehicle_id from customers c left join vehicles v on c.customer_id = v.customer_id; 

-- Display all vehicles including vehicles that have never been serviced.
select v.vehicle_id,v.vehicle_number,v.brand,v.model,sr.service_id,sr.service_type,sr.service_cost 
from vehicles v left join service_records sr on v.vehicle_id = sr.vehicle_id;

-- Find mechanics who have not handled any service.
select m.mechanic_id,m.mechanic_name from mechanics m left join service_records sr on m.mechanic_id = sr.mechanic_id 
where sr.service_id is null;

-- Display customers who have never given their vehicles for service.
select c.customer_id,c.customer_name from customers c left join vehicles v on c.customer_id = v.customer_id 
left join service_records sr on v.vehicle_id = sr.vehicle_id where sr.service_id is null;

-- Find the total number of vehicles owned by each customer.
select c.customer_id,c.customer_name,count(vehicle_number) as total_vehicle from customers c join vehicles v on c.customer_id = v.customer_id group by c.customer_id,c.customer_name ;

-- Find the total service records handled by each mechanic.
select m.mechanic_id,m.mechanic_name,count(sr.service_id) as total_service_records  from mechanics m join service_records sr 
on m.mechanic_id = sr.mechanic_id group by m.mechanic_id,m.mechanic_name;

-- Calculate the total service cost spent by each customer.
select c.customer_id,c.customer_name,sum(sr.service_cost) as total_spend from service_records sr join vehicles v on 
sr.vehicle_id = v.vehicle_id join customers c on  v.customer_id =c.customer_id group by c.customer_id,c.customer_name;

-- Find the mechanic who handled the highest number of services.
select m.mechanic_id,m.mechanic_name,count(sr.service_id) as no_of_services from  mechanics m join service_records sr 
on m.mechanic_id = sr.mechanic_id group by m.mechanic_id,m.mechanic_name order by no_of_services desc limit 1;

-- Find customers who have spent more than ₹5,000 on servicing.
select c.customer_id ,c.customer_name,sum(sr.service_cost) as total_spend from service_records sr join vehicles v on 
sr.vehicle_id = v.vehicle_id join customers c on v.customer_id = c.customer_id group by c.customer_id ,c.customer_name 
having total_spend > 5000  ;

-- Find the most frequently performed service type.
select service_type,count(*) as total_services from service_records group by service_type order by total_services desc limit 1;