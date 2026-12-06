--Lab 8
--Cas Stremkowski

--Q1: List of names of consumers having requests for all types of products
SELECT NAME
FROM Tb_Consumer C
WHERE NOT EXISTS ((SELECT prod_id
FROM Tb_Product)
EXCEPT
(SELECT DISTINCT prod_id
FROM Tb_Requests
WHERE C.Con_ID=Con_ID));

--Q2: List of names of consumers not having requests for all types of products
SELECT NAME
FROM Tb_Consumer C
WHERE EXISTS ((SELECT prod_id
FROM Tb_Product)
EXCEPT
(SELECT DISTINCT prod_id
FROM Tb_Requests R
WHERE R.Con_ID = C.Con_ID));

--Q3: List of names of consumers having purchased all types of products
SELECT NAME
FROM Tb_Consumer C
WHERE NOT EXISTS ((SELECT prod_id
FROM Tb_Product)
EXCEPT
(SELECT DISTINCT Prod_ID
FROM Tb_Transactions
WHERE C.Con_ID=Con_ID));

--Q4: List of names of consumers having purchases from all supplier cities
SELECT NAME
FROM Tb_Consumer C
WHERE NOT EXISTS (
SELECT DISTINCT City
FROM Tb_Supplier S
WHERE NOT EXISTS (
SELECT 1
FROM Tb_Transactions T, Tb_Supplier S2
WHERE T.Supp_ID = S2.Supp_ID
AND T.Con_ID = C.Con_ID
AND S2.City = S.City));

--Q5: List of cheapest product(s) offered by each supplier and corresponding price
SELECT DISTINCT 
S.Name,
P.Name,
O.Price AS 'Best Price'
FROM Tb_Product P, Tb_Supplier S, TB_Offers O
WHERE P.Prod_ID = O.Prod_ID
AND S.Supp_ID = O.Supp_ID
AND O.Price = (SELECT MIN(O2.Price)
FROM TB_Offers O2
WHERE O2.Supp_ID = O.Supp_ID);

--Q6: List the name of consumer and the supplier city where he/she spent the most (I had trouble with this one in getting the price value to
--convert. My apologies.)
SELECT DISTINCT C.Name, S.City
FROM Tb_Consumer C, Tb_Supplier S, Tb_Transactions T
WHERE C.Con_ID = T.Con_ID
AND T.Supp_ID = S.Supp_ID AND(
SELECT SUM(T2.Price)
FROM Tb_Transactions T2, Tb_Supplier S2
WHERE T2.Con_ID = C.Con_ID
AND T2.Supp_ID = S2.Supp_ID
AND S2.City = S.City)=(SELECT MAX('Amount Spent')
FROM (SELECT S3.City AS CityName, SUM(T3.Price) AS 'Amount Spent'
FROM Tb_Transactions T3, Tb_Supplier S3
WHERE T3.Con_ID = C.Con_ID
AND T3.Supp_ID = S3.Supp_ID
GROUP BY S3.City) AS City);