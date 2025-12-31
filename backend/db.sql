 
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS foods (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    total_amount DECIMAL(10, 2) NOT NULL,
    address TEXT,
    phone VARCHAR(20),
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    food_id INT,
    quantity INT,
    price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (food_id) REFERENCES foods(id)
);

-- Insert some dummy data
INSERT INTO categories (name) VALUES 
('Burger'),
('Pizza'),
('Sushi'),
('Salad'),
('Main Course'),
('Dessert'),
('Drinks'),
('Mexican');


INSERT INTO foods (name, description, price, category_id) VALUES 
('Cheeseburger', 'Juicy beef patty with cheese', 5.99, 1),
('Pepperoni Pizza', 'Classic pepperoni pizza', 8.99, 2),
('California Roll', 'Crab, avocado, and cucumber', 6.50, 3),
('Veggie Pizza', 'Healthy vegetable pizza', 8.50, 2),
('Caesar Salad', 'Fresh lettuce and croutons', 6.00, 4),
('Grilled Chicken', 'Tender grilled chicken breast', 12.99, 5),
('Chocolate Cake', 'Rich chocolate layer cake', 4.50, 6),
('Orange Juice', 'Freshly squeezed', 3.00, 7),
('Tacos', 'Beef tacos with salsa', 7.50, 8),
('Ice Cream', 'Vanilla bean', 3.50, 6);
