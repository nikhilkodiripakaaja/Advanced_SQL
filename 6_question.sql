-- Write a query to identify the top 2 Power Users who sent the highest number of messages on Microsoft Teams in August 2022.
-- Display the IDs of these 2 users along with the total number of messages they sent. 
-- Output the results in descending order based on the count of the messages.

-- Assumption:

-- No two users have sent the same number of messages in August 2022.


-- SELECT * FROM messages;

SELECT sender_id, count(*) as cnt FROM messages
WHERE sent_date between '08/01/2022' and '08/31/2022'
group by sender_id order by cnt desc limit 2;