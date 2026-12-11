-- ============================================================


-- 1. JOIN: kon member koto donation dilo
SELECT m.name, d.amount, d.purpose, d.donation_date
FROM donation d
JOIN member m ON m.member_id = d.member_id
ORDER BY d.donation_date;

-- 2. GROUP BY: purpose onujayi total donation
SELECT purpose, SUM(amount) AS total
FROM donation
GROUP BY purpose
ORDER BY total DESC;

-- 3. Month-wise donation collection
SELECT TO_CHAR(donation_date, 'YYYY-MM') AS month, SUM(amount) AS total
FROM donation
GROUP BY month
ORDER BY month;

-- 4. Overall balance (donation - expense)
SELECT
    (SELECT COALESCE(SUM(amount), 0) FROM donation) AS total_donation,
    (SELECT COALESCE(SUM(amount), 0) FROM expense)  AS total_expense,
    (SELECT COALESCE(SUM(amount), 0) FROM donation)
  - (SELECT COALESCE(SUM(amount), 0) FROM expense)  AS balance;

-- 5. VIEW: event-wise donation, expense ar net
SELECT * FROM event_summary;

-- 6. Kon member kon event organize korse (LEFT JOIN)
SELECT e.event_name, e.event_date, m.name AS organizer
FROM event e
LEFT JOIN member m ON m.member_id = e.organizer_id;

-- 7. Eid Jamaat e kon imam/muazzin duty te chilo
SELECT m.name, m.role, s.prayer_name, s.prayer_time
FROM schedule s
JOIN member m ON m.member_id = s.member_id
JOIN event  e ON e.event_id  = s.event_id
WHERE e.event_name = 'Eid Jamaat';

-- 8. Subquery: je member gor-average er cheye beshi donation dise
SELECT m.name, SUM(d.amount) AS total
FROM donation d
JOIN member m ON m.member_id = d.member_id
GROUP BY m.name
HAVING SUM(d.amount) > (SELECT AVG(amount) FROM donation);

-- 9. Expense category onujayi total khoroch
SELECT category, SUM(amount) AS total
FROM expense
GROUP BY category
ORDER BY total DESC;
