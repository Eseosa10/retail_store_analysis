--Überblick
SELECT * FROM retail_sales

--Welche Länder generieren den meisten Umsatz?
SELECT country, SUM(revenue) as umsatz
FROM retail_sales
GROUP BY country
ORDER BY umsatz DESC


-- Welche Produkte generieren den meisten Umsatz?

SELECT description, SUM(revenue) as umsatz
FROM retail_sales
group by description
order by umsatz desc

--Welche Produkte wurden am meisten verkauft

SELECT description, sum(quantity) as anzahl
FROM retail_sales
GROUP BY description
ORDER BY anzahl DESC

-- Wer sind die wertvollsten Kunden?

SELECT customerid, SUM(revenue) as umsatz
FROM retail_sales
WHERE customerid IS NOT NULL
GROUP BY customerid
ORDER BY umsatz DESC

-- Entwicklung über Monate

SELECT DATE_TRUNC('month', invoicedate ) as month_start, sum(revenue) as umsatz
FROM retail_sales
GROUP BY DATE_TRUNC('month', invoicedate )
ORDER BY month_start

-- Welche Monate sind am stärksten

SELECT DATE_TRUNC('month', invoicedate ) as month_start, sum(revenue) as umsatz
FROM retail_sales
GROUP BY DATE_TRUNC('month', invoicedate )
ORDER BY umsatz DESC

-- Durchschnittlicher Umsatz pro Kunde
SELECT ROUND(AVG(umsatz),2) 
FROM(
SELECT customerid, SUM(revenue) as umsatz
FROM retail_sales
WHERE customerid IS NOT NULL
GROUP BY customerid)t


-- Prozentualer Anteil des Umsatzes PRO Land (Top 5)

SELECT country,
       ROUND(SUM(revenue),2) AS revenue,
       ROUND(
           100 * SUM(revenue)
           / SUM(SUM(revenue)) OVER (),
           2
       ) AS revenue_share_percent
FROM retail_sales
GROUP BY country
ORDER BY revenue DESC
LIMIT 5;
