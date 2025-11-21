CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(100),
    phone VARCHAR(15)
);

CREATE TABLE scrap_items (
    item_id INT PRIMARY KEY,
    user_id INT,
    category VARCHAR(50),
    weight DECIMAL(5,2),
    price_offered DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE pickup_agents (
    agent_id INT PRIMARY KEY,
    name VARCHAR(50),
    phone VARCHAR(15),
    area VARCHAR(50)
);

CREATE TABLE pickups (
    pickup_id INT PRIMARY KEY,
    item_id INT,
    agent_id INT,
    pickup_date DATE,
    delivery_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (item_id) REFERENCES scrap_items(item_id),
    FOREIGN KEY (agent_id) REFERENCES pickup_agents(agent_id)
);

CREATE TABLE wallet (
    wallet_id INT PRIMARY KEY,
    user_id INT,
    balance DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
