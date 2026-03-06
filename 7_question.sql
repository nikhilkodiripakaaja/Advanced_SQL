-- Assume you're given the tables containing completed trade orders and user details in a Robinhood trading system.

-- Write a query to retrieve the top three cities that have the highest number of completed trade orders listed in descending order. 
-- Output the city name and the corresponding number of completed trade orders.


-- SELECT * FROM trades;

select users.city,count(status) as total_orders from users,trades
where trades.user_id=users.user_id and trades.status='Completed'
group by city order by total_orders desc limit 3;

