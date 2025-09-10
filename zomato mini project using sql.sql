# 1. Create Database
create database zomato;
use zomato;

# 2. Create Tables

## Users Table
create table users (
    user_id int auto_increment primary key,
    name varchar(50),
    email varchar(100) unique,
    phone varchar(15),
    address varchar(100)
);

## Restaurants Table
create table restaurants (
    restaurant_id int auto_increment primary key,
    name varchar(100),
    location varchar(100),
    cuisine varchar(50),
    rating decimal(3,2)
);

## Menu Table
create table menu (
    item_id int auto_increment primary key,
    restaurant_id int,
    item_name varchar(100),
    price decimal(6,2),
    foreign key (restaurant_id) references restaurants(restaurant_id)
);

## Orders Table
create table orders (
    order_id int auto_increment primary key,
    user_id int,
    restaurant_id int,
    order_date timestamp default current_timestamp,
    status varchar(20),
    foreign key (user_id) references users(user_id),
    foreign key (restaurant_id) references restaurants(restaurant_id)
);

## Order Items Table
create table order_items (
    order_item_id int auto_increment primary key,
    order_id int,
    item_id int,
    quantity int,
    foreign key (order_id) references orders(order_id),
    foreign key (item_id) references menu(item_id)
);

## delivery partner table
create table delivery_partner(partner_id int primary key auto_increment,
name varchar(100),
phone varchar(100),
vehicle varchar(50));

alter table orders
add partner_id INT,
add foreign key (partner_id) references delivery_partner(partner_id);

UPDATE orders SET partner_id = 1 WHERE order_id = 1; -- Suresh handled Ramya’s order
UPDATE orders SET partner_id = 2 WHERE order_id = 2; -- Anitha handled Visky’s order
UPDATE orders SET partner_id = 3 WHERE order_id = 3; -- Manoj handled cancelled order
UPDATE orders SET partner_id = 4 WHERE order_id = 4; -- Deepa handled Tamizh’s order
UPDATE orders SET partner_id = 5 WHERE order_id = 5; -- Arun handled Ramya’s 2nd order

## Reviews Table
create table reviews (
    review_id int auto_increment primary key,
    order_id int,
    rating int check(rating between 1 and 5),
    comments text,
    foreign key (order_id) references orders(order_id)
);

# 3. Insert Sample Data

## Users
insert into users (name, email, phone, address) values
('Ramya', 'ramya@gmail.com', '9876543210', 'Chennai'),
('Visky', 'visky@gmail.com', '9876501234', 'Bangalore'),
('Maha', 'maha@gmail.com', '9876512345', 'Chennai'),
('Tamizh', 'tamizh@gmail.com', '9876523456', 'Hyderabad');

## Restaurants
insert into restaurants (name, location, cuisine, rating) values
('Meghana Foods', 'Bangalore', 'Indian', 4.5),
('Burger King', 'Chennai', 'Fast Food', 4.0),
('Barbeque Nation', 'Hyderabad', 'BBQ', 4.3),
('A2B', 'Chennai', 'South Indian', 3.9);

## Menu
insert into menu (restaurant_id, item_name, price) values
(1, 'Chicken Biryani', 250),
(1, 'Veg Biryani', 180),
(2, 'Whopper Burger', 150),
(2, 'French Fries', 80),
(3, 'Grilled Paneer', 350),
(3, 'Chicken Tikka', 400),
(4, 'Idli Sambar', 60),
(4, 'Dosa', 70);

## Orders
insert into orders (user_id, restaurant_id, status) values
(1, 1, 'Delivered'),
(2, 2, 'Delivered'),
(3, 3, 'Cancelled'),
(4, 4, 'Delivered'),
(1, 2, 'Delivered');

## Order Items
insert into order_items (order_id, item_id, quantity) values
(1, 1, 2),   -- Ramya ordered 2 Chicken Biryani
(2, 3, 1),   -- Visky ordered 1 Whopper
(2, 4, 2),   -- Visky also ordered Fries
(3, 5, 1),   -- Maha ordered Paneer (but cancelled)
(4, 7, 3),   -- Tamizh ordered 3 Idli Sambar
(5, 3, 1);   -- Ramya again ordered Whopper

## delivery partner
insert delivery_partner (name, phone, vehicle) value
('Suresh Kumar', '9876543100', 'Bike'),
('Anitha R', '9988776655', 'Scooter'),
('Manoj P', '9090909012', 'Car'),
('Deepa K', '7776665554', 'Bicycle'),
('Arun Prasad', '8887776663', 'Bike');

## Reviews
insert into reviews (order_id, rating, comments) values
(1, 5, 'Delicious food!'),
(2, 4, 'Good but a little slow'),
(4, 3, 'Average taste'),
(5, 5, 'Loved the burger!');


show tables;

DESC users;
DESC restaurants;
DESC menu;
DESC orders;
DESC order_items;
DESC delivery_partner;
DESC reviews;

select * from users;
select * from restaurants;
select * from menu;
select * from orders;
select * from order_items;
select * from delivery_partner;
select * from reviews;

## Top 5 restaurants by rating (unique)
select distinct r.name, r.location, r.rating
from restaurants r
order by r.rating desc
limit 5;

## How many orders each user placed
select u.name, COUNT(o.order_id) AS total_orders
from users u
join orders o ON u.user_id = o.user_id
group by u.user_id
order by total_orders desc;

## Total revenue per restaurant
select r.name as restaurant, sum(m.price * oi.quantity) AS revenue
from order_items oi
join menu m on oi.item_id = m.item_id
join restaurants r on m.restaurant_id = r.restaurant_id
join orders o on oi.order_id = o.order_id
where o.status = 'Delivered'
group by r.name
order by revenue desc;

## Most popular food items
select m.item_name, count(oi.order_item_id) as times_ordered
from order_items oi
join menu m on oi.item_id = m.item_id
group by m.item_name
order by times_ordered desc;

## order handle by each delivery partner
select dp.name, COUNT(o.order_id) as delivered_orders
from delivery_partner dp
left join orders o on dp.partner_id = o.partner_id and o.status = 'Delivered'
group by dp.name
order by delivered_orders desc;
## Delivery Partner Performance (rank by deliveries)

select dp.name AS partner,
    COUNT(o.order_id) AS delivered_orders,
    DENSE_RANK() OVER (order by COUNT(o.order_id) DESC) AS partner_rank
from delivery_partner dp
left join orders o ON dp.partner_id = o.partner_id and o.status = 'Delivered'
group by dp.name;
