WITH Sayilar AS (
    SELECT 2 AS n
    UNION ALL
    SELECT n + 1 FROM Sayilar WHERE n < 1000
),
SayilarKopya AS (
    SELECT n FROM Sayilar
),
Asallar AS (
    SELECT n FROM Sayilar
    WHERE NOT EXISTS (
        SELECT 1 FROM SayilarKopya
        WHERE SayilarKopya.n BETWEEN 2 AND SQRT(Sayilar.n)
        AND Sayilar.n % SayilarKopya.n = 0
    )
)
SELECT STRING_AGG(n, '&') WITHIN GROUP (ORDER BY n)
FROM Asallar
OPTION (MAXRECURSION 1000);
