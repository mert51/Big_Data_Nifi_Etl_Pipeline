USE big25;
SET hive.auto.convert.join=false;

-- 1. Food ve Appliances harcamaları
SELECT e.ename, x.type,
       ROUND(SUM(x.payment), 2) AS total_spent
FROM expense x
JOIN emp e ON x.empno = e.empno
WHERE x.type IN ('Food', 'Appliances')
GROUP BY e.ename, x.type
ORDER BY total_spent DESC;

-- 2. En çok alışveriş yapan departman
SELECT d.dname,
       COUNT(*) AS purchase_records,
       SUM(x.`count`) AS total_quantity,
       ROUND(SUM(x.payment), 2) AS total_spent
FROM expense x
JOIN emp e ON x.empno = e.empno
JOIN dept d ON e.deptno = d.deptno
GROUP BY d.dname
ORDER BY purchase_records DESC;

-- 3. En çok harcayan kişi
SELECT e.ename,
       ROUND(SUM(x.payment), 2) AS total_spent
FROM expense x
JOIN emp e ON x.empno = e.empno
GROUP BY e.ename
ORDER BY total_spent DESC
LIMIT 1;
