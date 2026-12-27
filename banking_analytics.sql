-- Public portfolio demonstration: all records below are newly created fictional examples.
-- Temporary tables; no real customer records, credentials, or original assignment data.

CREATE TEMPORARY TABLE customers (
  customer_id INTEGER PRIMARY KEY,
  customer_tier VARCHAR(20) NOT NULL,
  account_status VARCHAR(20) NOT NULL
);

CREATE TEMPORARY TABLE transfers (
  transfer_id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  transfer_status VARCHAR(20) NOT NULL,
  amount DECIMAL(12, 2) NOT NULL
);

CREATE TEMPORARY TABLE bill_payments (
  payment_id INTEGER PRIMARY KEY,
  vendor VARCHAR(30) NOT NULL,
  payment_status VARCHAR(20) NOT NULL,
  amount DECIMAL(12, 2) NOT NULL
);

CREATE TEMPORARY TABLE admin_actions (
  action_id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  action_type VARCHAR(20) NOT NULL
);

INSERT INTO customers VALUES
  (1, 'Retail', 'Review'), (2, 'Retail', 'Active'),
  (3, 'Business', 'Active'), (4, 'Business', 'Review'),
  (5, 'Retail', 'Active');

INSERT INTO transfers VALUES
  (1, 1, 'FAILED', 120), (2, 1, 'FAILED', 80),
  (3, 2, 'SUCCESS', 50), (4, 3, 'SUCCESS', 500),
  (5, 3, 'SUCCESS', 250), (6, 4, 'FAILED', 400);

INSERT INTO bill_payments VALUES
  (1, 'Vendor A', 'SUCCESS', 35), (2, 'Vendor A', 'SUCCESS', 40),
  (3, 'Vendor B', 'SUCCESS', 55), (4, 'Vendor B', 'FAILED', 60),
  (5, 'Vendor B', 'SUCCESS', 70), (6, 'Vendor C', 'FAILED', 15);

INSERT INTO admin_actions VALUES
  (1, 1, 'UPDATE'), (2, 1, 'UPDATE'), (3, 2, 'UPDATE'),
  (4, 4, 'UPDATE'), (5, 4, 'VIEW');

-- 1. Transfer failure rates by customer tier.
-- No denominator inflation: each row is one transfer, grouped by the linked customer tier.
SELECT c.customer_tier,
       COUNT(*) AS transfer_attempts,
       SUM(CASE WHEN t.transfer_status = 'FAILED' THEN 1 ELSE 0 END) AS failures,
       ROUND(100.0 * SUM(CASE WHEN t.transfer_status = 'FAILED' THEN 1 ELSE 0 END)
             / NULLIF(COUNT(*), 0), 2) AS failure_rate_pct,
       SUM(CASE WHEN t.transfer_status = 'FAILED' THEN t.amount ELSE 0 END) AS failed_amount
FROM transfers AS t
JOIN customers AS c ON c.customer_id = t.customer_id
GROUP BY c.customer_tier
ORDER BY failure_rate_pct DESC, c.customer_tier;

-- 2. Vendor success rate against an illustrative 95% SLA.
-- Failed payment amount is not the same as realized revenue loss.
WITH vendor_summary AS (
  SELECT vendor, COUNT(*) AS attempts,
         SUM(CASE WHEN payment_status = 'SUCCESS' THEN 1 ELSE 0 END) AS successes,
         SUM(CASE WHEN payment_status = 'FAILED' THEN amount ELSE 0 END) AS failed_amount
  FROM bill_payments
  GROUP BY vendor
)
SELECT vendor, attempts, successes,
       ROUND(100.0 * successes / NULLIF(attempts, 0), 2) AS success_rate_pct,
       CASE WHEN 100.0 * successes / NULLIF(attempts, 0) >= 95
            THEN 'Meets target' ELSE 'Review' END AS sla_status,
       failed_amount
FROM vendor_summary
ORDER BY success_rate_pct, vendor;

-- 3. Manual administrative adjustments per account, including accounts with zero adjustments.
SELECT c.customer_id, c.account_status,
       (SELECT COUNT(*)
        FROM admin_actions AS a
        WHERE a.customer_id = c.customer_id AND a.action_type = 'UPDATE') AS manual_adjustments
FROM customers AS c
ORDER BY manual_adjustments DESC, c.customer_id;
