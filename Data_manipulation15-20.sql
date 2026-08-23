-- Q15. Which transactions have been flagged as potentially suspicious?

SELECT
    t.transaction_id,
    c.customer_id,
    c.customer_name,
    t.transaction_date,
    t.amount,
    t.merchant_category,
    t.payment_method,
    t.location,
    t.transaction_status

FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_id

WHERE t.transaction_status = 'Flagged'

ORDER BY t.amount DESC;

-- Q16. Which customers have transactions significantly higher than their own average transaction amount?

WITH customer_transactions AS (
    SELECT
        c.customer_id,
        c.customer_name,
        t.transaction_id,
        t.transaction_date,
        t.amount,

        AVG(t.amount) OVER (
            PARTITION BY c.customer_id
        ) AS average_transaction_amount

    FROM customers c
    JOIN accounts a
        ON c.customer_id = a.customer_id
    JOIN transactions t
        ON a.account_id = t.account_id

    WHERE t.transaction_status = 'Completed'
)
SELECT
    customer_id,
    customer_name,
    transaction_id,
    transaction_date,
    amount,
    ROUND(average_transaction_amount, 2)
        AS average_transaction_amount,

    ROUND(
        amount - average_transaction_amount,
        2
    ) AS difference_from_average

FROM customer_transactions

WHERE amount > average_transaction_amount * 2

ORDER BY amount DESC;

-- Q17. What is the total outstanding loan amount for each customer?

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(l.loan_id) AS number_of_loans,
    SUM(l.loan_amount) AS total_loan_amount,
    SUM(l.outstanding_amount) AS total_outstanding_amount

FROM customers c

JOIN loans l
    ON c.customer_id = l.customer_id

GROUP BY
    c.customer_id,
    c.customer_name

ORDER BY total_outstanding_amount DESC;

-- Q18. Which customers have total outstanding loans greater than their annual income?

SELECT
    c.customer_id,
    c.customer_name,
    c.annual_income,
    SUM(l.outstanding_amount) AS total_outstanding_loan,

    ROUND(
        SUM(l.outstanding_amount) / c.annual_income * 100,
        2
    ) AS debt_to_income_percentage

FROM customers c

JOIN loans l
    ON c.customer_id = l.customer_id

GROUP BY
    c.customer_id,
    c.customer_name,
    c.annual_income

HAVING SUM(l.outstanding_amount) > c.annual_income

ORDER BY debt_to_income_percentage DESC;

-- Q19. What is the next transaction amount for each customer?

SELECT
    c.customer_id,
    c.customer_name,
    t.transaction_id,
    t.transaction_date,
    t.amount,

    LEAD(t.amount) OVER (
        PARTITION BY c.customer_id
        ORDER BY t.transaction_date
    ) AS next_transaction_amount

FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_id

WHERE t.transaction_status = 'Completed'

ORDER BY
    c.customer_id,
    t.transaction_date;

-- Q20. What is the running total of transaction amounts for each account?

SELECT
    account_id,
    transaction_id,
    transaction_date,
    transaction_type,
    amount,

    SUM(
        CASE
            WHEN transaction_type = 'Credit'
            THEN amount
            ELSE -amount
        END
    ) OVER (
        PARTITION BY account_id
        ORDER BY transaction_date, transaction_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_balance_change

FROM transactions

WHERE transaction_status = 'Completed'

ORDER BY
    account_id,
    transaction_date,
    transaction_id;