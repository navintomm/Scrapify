-- 1. List all scrap items with user details
SELECT u.name, s.category, s.weight, s.status
FROM scrap_items s
JOIN users u ON s.user_id = u.user_id;

-- 2. Find items that are pending approval
SELECT * FROM scrap_items WHERE status = 'pending';

-- 3. Show all pickups scheduled for an agent
SELECT p.pickup_id, s.category, p.pickup_date
FROM pickups p
JOIN scrap_items s ON p.item_id = s.item_id
WHERE agent_id = 2;

-- 4. Total scrap weight collected
SELECT SUM(weight) AS total_weight FROM scrap_items;

-- 5. Users with wallet balance > 0
SELECT u.name, w.balance
FROM wallet w
JOIN users u ON w.user_id = u.user_id
WHERE w.balance > 0;

-- 6. Count items in each scrap category
SELECT category, COUNT(*) AS item_count
FROM scrap_items
GROUP BY category;

-- 7. Items not yet picked
SELECT * FROM scrap_items
WHERE status IN ('pending', 'approved');

-- 8. Total earnings of each user
SELECT u.name, w.balance
FROM wallet w
JOIN users u ON w.user_id = u.user_id;

-- 9. Number of pickups handled by each agent
SELECT agent_id, COUNT(*) AS pickups_done
FROM pickups
GROUP BY agent_id;

-- 10. Scrap items priced above ₹100
SELECT * FROM scrap_items
WHERE price_offered > 100;
