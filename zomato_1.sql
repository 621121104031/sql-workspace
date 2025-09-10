# 1. Create Database
create database zomato_1;
use zomato_1;

# 2. Create Tables

-- Users
create table users (
    user_id int auto_increment primary key,
    name varchar(50),
    email varchar(100) UNIQUE,
    phone varchar(15),
    address varchar(100)
);

-- Restaurants
create table restaurants (
    restaurant_id int auto_increment primary key,
    name varchar(100),
    location varchar(100),
    cuisine varchar(50),
    rating decimal(3,2)
);

-- Menu (with Veg/Non-Veg)
create table menu (
    item_id int auto_increment primary key,
    restaurant_id int,
    item_name varchar(100),
    price decimal(6,2),
    food_type enum('Veg','Non-Veg') not null default 'Veg',
	foreign key(restaurant_id) REFERENCES restaurants(restaurant_id)
);

-- Delivery Partner
create table delivery_partner (
    partner_id int auto_increment primary key,
    name varchar(100),
    phone varchar(100),
    vehicle varchar(50)
);

-- Orders (with order_type)
create table orders (
    order_id int auto_increment primary key,
    user_id int,
    restaurant_id int,
    partner_id int,
    order_date timestamp default current_timestamp,
    status varchar(20),
    order_type enum('Veg','Non-Veg','Mixed') default 'Veg',
    foreign key (user_id) references users(user_id),
	foreign key(restaurant_id) references restaurants(restaurant_id),
    FOREIGN KEY (partner_id) references delivery_partner(partner_id)
);

-- Order Items
create table order_items (
    order_item_id int auto_increment primary key ,
    order_id int,
    item_id int,
    quantity int,
    foreign key (order_id) references orders(order_id),
    foreign key (item_id) references menu(item_id)
);

-- Reviews
create table reviews (
    review_id int auto_increment primary key,
    order_id int,
    rating int check(rating BETWEEN 1 AND 5),
    comments text,
    foreign key (order_id) references orders(order_id)
);

# 3. Insert Sample Data

-- Users
insert into users (name, email, phone, address) values
('Ramya', 'ramya@gmail.com', '9876543210', 'Chennai'),
('Visky', 'visky@gmail.com', '9876501234', 'Bangalore'),
('Maha', 'maha@gmail.com', '9876512345', 'Chennai'),
('Tamizh', 'tamizh@gmail.com', '9876523456', 'Hyderabad');

-- Restaurants
insert into restaurants (name, location, cuisine, rating) values
('Meghana Foods', 'Bangalore', 'Indian', 4.5),
('Burger King', 'Chennai', 'Fast Food', 4.0),
('Barbeque Nation', 'Hyderabad', 'BBQ', 4.3),
('A2B', 'Chennai', 'South Indian', 3.9);

-- Menu with Veg/Non-Veg
insert into menu (restaurant_id, item_name, price, food_type) values
(1, 'Chicken Biryani', 250, 'Non-Veg'),
(1, 'Veg Biryani', 180, 'Veg'),
(2, 'Whopper Burger', 150, 'Non-Veg'),
(2, 'French Fries', 80, 'Veg'),
(3, 'Grilled Paneer', 350, 'Veg'),
(3, 'Chicken Tikka', 400, 'Non-Veg'),
(4, 'Idli Sambar', 60, 'Veg'),
(4, 'Dosa', 70, 'Veg');

-- Delivery Partners
insert into delivery_partner (name, phone, vehicle) values
('Suresh Kumar', '9876543100', 'Bike'),
('Anitha R', '9988776655', 'Scooter'),
('Manoj P', '9090909012', 'Car'),
('Deepa K', '7776665554', 'Bicycle'),
('Arun Prasad', '8887776663', 'Bike');

-- Orders
insert into orders (user_id, restaurant_id, partner_id, status) values
(1, 1, 1, 'Delivered'),
(2, 2, 2, 'Delivered'),
(3, 3, 3, 'Cancelled'),
(4, 4, 4, 'Delivered'),
(1, 2, 5, 'Delivered');

-- Order Items
insert into order_items (order_id, item_id, quantity) values
(1, 1, 2),   -- Ramya: 2 Chicken Biryani
(2, 3, 1),   -- Visky: 1 Whopper
(2, 4, 2),   -- Visky: 2 Fries
(3, 5, 1),   -- Maha: Paneer (Cancelled)
(4, 7, 3),   -- Tamizh: 3 Idli
(5, 3, 1);   -- Ramya: Whopper

-- Reviews
insert into reviews (order_id, rating, comments) values
(1, 5, 'Delicious food!'),
(2, 4, 'Good but a little slow'),
(4, 3, 'Average taste'),
(5, 5, 'Loved the burger!');

# 4. Indexes for Performance
create index idx_orders_user on orders(user_id);
create index idx_orders_restaurant on orders(restaurant_id);
create index idx_orders_partner on orders(partner_id);
create index idx_menu_restaurant on menu(restaurant_id);
create index idx_order_items_order on order_items(order_id);
create index idx_reviews_order on reviews(order_id);

# 6.Queries

-- Top 5 Restaurants
select distinct r.name, r.location, r.rating
from restaurants r
ORDER BY r.rating DESC
LIMIT 5;

-- Orders per User
SELECT u.name, COUNT(o.order_id) AS total_orders
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id
ORDER BY total_orders DESC;

-- Revenue per Restaurant
SELECT r.name AS restaurant, SUM(m.price * oi.quantity) AS revenue
FROM order_items oi
JOIN menu m ON oi.item_id = m.item_id
JOIN restaurants r ON m.restaurant_id = r.restaurant_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY r.name
ORDER BY revenue DESC;

-- Popular Food Items
SELECT m.item_name, COUNT(oi.order_item_id) AS times_ordered
FROM order_items oi
JOIN menu m ON oi.item_id = m.item_id
GROUP BY m.item_name
ORDER BY times_ordered DESC;

-- Delivery Partner Performance
SELECT dp.name AS partner,
       COUNT(o.order_id) AS delivered_orders,
       DENSE_RANK() OVER (ORDER BY COUNT(o.order_id) DESC) AS partner_rank
FROM delivery_partner dp
LEFT JOIN orders o ON dp.partner_id = o.partner_id AND o.status = 'Delivered'
GROUP BY dp.name;

-- Order-wise Veg/Non-Veg/Mixed
SELECT o.order_id, u.name AS customer, r.name AS restaurant, o.order_type, o.status
FROM orders o
JOIN users u ON o.user_id = u.user_id
JOIN restaurants r ON o.restaurant_id = r.restaurant_id;
