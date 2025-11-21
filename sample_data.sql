INSERT INTO users VALUES
(1, 'Rahul', 'Kochi', '9876543210'),
(2, 'Neha', 'Trivandrum', '9898989898');

INSERT INTO scrap_items VALUES
(101, 1, 'Newspaper', 10.5, 150, 'pending'),
(102, 2, 'Plastic', 5.0, 80, 'approved'),
(103, 1, 'E-waste', 2.3, 300, 'picked');

INSERT INTO pickup_agents VALUES
(1, 'Arun', '9999999999', 'Kochi'),
(2, 'Suresh', '8888888888', 'Trivandrum');

INSERT INTO pickups VALUES
(1, 102, 2, '2025-02-01', NULL, 'scheduled'),
(2, 103, 1, '2025-01-20', '2025-01-21', 'completed');

INSERT INTO wallet VALUES
(1, 1, 300),
(2, 2, 150);
