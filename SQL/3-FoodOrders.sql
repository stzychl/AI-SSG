






--> a)
SELECT * FROM FoodOrders
WHERE Restaurant!='Burger King' AND (Amount BETWEEN 500 AND 1500)
AND Status='Delivered' AND Rating>=4.5;

--> b)
SELECT CustomerName, Restaurant, Amount+DeliveryFee as Total_Payable
FROM FoodOrders ORDER BY Amount+DeliveryFee DESC
LIMIT 3;

--> c)
SELECT SUM(Amount+DeliveryFee) as Total_Revenue, AVG(Amount) as Avg_Amount, 
MAX(Amount) as Max_Amount, COUNT(*) AS Delivered_Orders
FROM FoodOrders
WHERE Restaurant IN ('Pizza Hub','Spice Kitchen');

--> d)
SELECT * FROM FoodOrders
WHERE (Restaurant LIKE 'P%' OR Restaurant LIKE '%Kitchen') 
AND Rating IS NOT NULL AND DeliveryFee>30 
ORDER BY Rating DESC
ORDER BY Amount ASC;

--> e)
UPDATE FoodOrders SET DeliveryFee=0
WHERE Amount>1000 AND Rating>4.5;


--> f)
DELETE * FROM FoodOrders
WHERE Status='Cancelled' AND Rating IS NULL 
AND Amount<1000;