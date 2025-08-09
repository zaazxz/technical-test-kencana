WITH RECURSIVE dates AS (
    SELECT DATE('2021-11-01') AS tanggal
    UNION ALL
    SELECT DATE_ADD(tanggal, INTERVAL 1 DAY)
    FROM dates
    WHERE tanggal < '2021-11-30'
)
SELECT 
    m.merchant_name,
    o.outlet_name,
    d.tanggal,
    COALESCE(SUM(t.bill_total), 0) AS omzet
FROM dates d
CROSS JOIN merchants m
JOIN users u ON u.id = m.user_id
JOIN outlets o ON o.merchant_id = m.id
LEFT JOIN transactions t 
    ON t.merchant_id = m.id
    AND t.outlet_id = o.id
    AND DATE(t.created_at) = d.tanggal
WHERE u.name = 'Admin 1'
GROUP BY m.merchant_name, o.outlet_name, d.tanggal
ORDER BY d.tanggal;