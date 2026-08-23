-- Q11. Who are the top 3 highest-spending customers?

WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(t.amount) AS total_spending
    FROM customers c
    JOIN accounts a
        ON c.customer_id = a.customer_id
    JOIN transactions t
        ON a.account_id = t.account_id
    WHERE t.transaction_type = 'Debit'
      AND t.transaction_status = 'Completed'
    GROUP BY
        c.customer_id,
        c.customer_name
),
ranked_customers AS (
    SELECT
        customer_id,
        customer_name,
        total_spending,
        RANK() OVER (
            ORDER BY total_spending DESC
        ) AS spending_rank
    FROM customer_spending
)
SELECT
    customer_id,
    customer_name,
    total_spending,
    spending_rank
FROM ranked_customers
WHERE spending_rank <= 3
ORDER BY spending_rank;

-- Q12. What percentage of total customer spending is contributed by each customer?

WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(t.amount) AS total_spending
    FROM customers c
    JOIN accounts a
        ON c.customer_id = a.customer_id
    JOIN transactions t
        ON a.account_id = t.account_id
    WHERE t.transaction_type = 'Debit'
      AND t.transaction_status = 'Completed'
    GROUP BY
        c.customer_id,
        c.customer_name
)
SELECT
    customer_id,
    customer_name,
    total_spending,

    ROUND(
        total_spending /
        SUM(total_spending) OVER () * 100,
        2
    ) AS percentage_of_total_spending

FROM customer_spending
ORDER BY total_spending DESC;

-- Q13. What was the previous transaction amount for each customer?

SELECT
    c.customer_id,
    c.customer_name,
    t.transaction_id,
    t.transaction_date,
    t.amount,

    LAG(t.amount) OVER (
        PARTITION BY c.customer_id
        ORDER BY t.transaction_date
    ) AS previous_transaction_amount

FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_id

WHERE t.transaction_status = 'Completed'

ORDER BY
    c.customer_id,
    t.transaction_date;

-- Q14. How much did each transaction amount change compared with the customer's previous transaction?

SELECT
    c.customer_id,
    c.customer_name,
    t.transaction_id,
    t.transaction_date,
    t.amount,

    LAG(t.amount) OVER (
        PARTITION BY c.customer_id
        ORDER BY t.transaction_date
    ) AS previous_amount,

    t.amount -
    LAG(t.amount) OVER (
        PARTITION BY c.customer_id
        ORDER BY t.transaction_date
    ) AS amount_difference

FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_id

WHERE t.transaction_status = 'Completed'

ORDER BY
    c.customer_id,
    t.transaction_date;

