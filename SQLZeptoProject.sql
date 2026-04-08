CREATE TABLE zepto1 (
    Category              VARCHAR(200),
    name                  VARCHAR(250),
    mrp                   NUMERIC(10,2),
    discountPercent       NUMERIC(5,2),
    availableQuantity     INTEGER,
    discountedSellingPrice NUMERIC(10,2),
    weightInGms           INTEGER,
    outOfStock            BOOLEAN,
    quantity              INTEGER
);
SELECT zepto1.Category FROM zepto1;
SELECT "Category" FROM zepto1;


-- Null values:

SELECT * FROM Zepto1
WHERE "name" IS NULL
OR
"Category" IS NULL
OR
mrp IS NULL
OR
"discountPercent" IS NULL
OR
"availableQuantity" IS NULL
OR
"discountedSellingPrice" IS NULL
OR
"weightInGms" IS NULL
OR
"outOfStock" IS NULL
OR
"quantity" IS NULL;

-- Data Cleaning

-- Products with price = 0
SELECT * FROM Zepto1
WHERE mrp = 0 OR "discountedSellingPrice" = 0;

-- Delete Data
DELETE FROM Zepto1
WHERE mrp = 0;

-- Convert Paise to Rupees
UPDATE Zepto1
SET mrp = mrp/100.0,
"discountedSellingPrice" = ("discountedSellingPrice" /100.0);



--Q1. What is the average discount percentage across all products?

SELECT ROUND(AVG("discountedSellingPrice"),2) AS AvgDiscount FROM Zepto1;

SELECT "Category", ROUND(AVG("discountedSellingPrice"),2) AS AvgDiscount FROM Zepto1
GROUP BY "Category"
ORDER BY AvgDiscount DESC ;

SELECT "name", ROUND(AVG("discountedSellingPrice"),2) AS AvgDiscount FROM Zepto1
GROUP BY "name"
ORDER BY AvgDiscount DESC ;

--Q2 Which product has the highest discount percentage?

SELECT "Category", "discountPercent" FROM Zepto1
ORDER BY "discountPercent" DESC LIMIT 10 ;

--Q3. Which product has the lowest discount percentage?

SELECT "Category", "discountPercent" FROM Zepto1
WHERE  "discountPercent"> 0
ORDER BY "discountPercent" ASC LIMIT 10 ;

--Q4. What is the average selling price after discount per category?

SELECT "Category", ROUND(AVG(mrp),2) AS mrpprice,  ROUND(AVG("discountedSellingPrice"),2) AS AVGPRICE FROM Zepto1
GROUP BY "Category"
ORDER BY AVGPRICE DESC;

--Q5. Which category offers the highest average discount?

SELECT "Category",  ROUND(AVG("discountedSellingPrice"),2) AS AVGPRICE FROM Zepto1
GROUP BY "Category"
ORDER BY AVGPRICE DESC;

--Q6. Which product has the largest difference between MRP and selling price?

 SELECT 
    "Category", 
    name, mrp, "discountedSellingPrice",
    mrp - "discountedSellingPrice" AS price_difference  
FROM Zepto1
ORDER BY price_difference DESC
LIMIT 10;

--Q7. What is the total potential revenue (MRP × available quantity)?

SELECT SUM(mrp* "availableQuantity") AS TotalRevenue from zepto1;

--Q8. What is the total discounted revenue (selling price × available quantity)?

SELECT "name", mrp* "availableQuantity" AS TotalPrice, "availableQuantity" * "discountedSellingPrice" AS DiscountedPrice
FROM Zepto1;


SELECT 
    "name",
    mrp * "availableQuantity" AS TotalPrice,
    "availableQuantity" * "discountedSellingPrice" AS DiscountedPrice,
    (mrp * "availableQuantity") - ("availableQuantity" * "discountedSellingPrice") AS Discount
FROM Zepto1;

--Q9. What is the percentage revenue loss due to discounts?

-- Total MRP and Total Price
SELECT 
    SUM(mrp * "availableQuantity") AS TotalMRP,
    SUM("discountedSellingPrice" * "availableQuantity") AS TotalPrice
FROM Zepto1;

-- Total Discount Amount (absolute terms)
SELECT 
    SUM(mrp * "availableQuantity") - SUM("discountedSellingPrice" * "availableQuantity") AS DiscountedPrice
FROM Zepto1;



SELECT 
    SUM(mrp) AS TotalMRP, 
    SUM("discountedSellingPrice") AS TotalPrice,
    ROUND(
        (SUM(mrp) - SUM("discountedSellingPrice")) / SUM(mrp) * 100,
        2
    ) AS DiscountPercentage
FROM Zepto1;

--Q10. Which products contribute most to discounted revenue?


SELECT 
    "name", 
    SUM("mrp" - "discountedSellingPrice") AS TotalDiscount
FROM Zepto1
GROUP BY "name"
ORDER BY TotalDiscount DESC;

--- Inventory & Stock Insights
--Q11. How many products are currently out of stock?

SELECT COUNT(*) AS Out_Of_Stock
	FROM Zepto1
	WHERE "outOfStock" = True 
	ORDER BY Out_Of_Stock DESC;

--Q12. Which category has the most out-of-stock items?

SELECT "name", COUNT(*) AS Out_Of_Stock
FROM Zepto1
WHERE "outOfStock" = True 
GROUP BY "name"
ORDER BY Out_Of_Stock DESC;

--Q13. Which product has the highest available quantity?

SELECT "name", quantity
	FROM Zepto1
	ORDER BY quantity DESC;
	
SELECT 
    "name", 
    SUM("quantity") AS TotalQuantity
FROM Zepto1
GROUP BY "name"
ORDER BY TotalQuantity DESC;

--Q14. Which product has the lowest available quantity (but not zero)?

SELECT 
    "name", 
    SUM("quantity") AS TotalQuantity
FROM Zepto1
WHERE "quantity" > 0
GROUP BY "name"
ORDER BY TotalQuantity ASC;

--Q15. What is the average available quantity per category?

SELECT "Category", AVG("quantity") AS Avg_Quantity
	FROM Zepto1
	GROUP BY "Category"
	ORDER BY Avg_Quantity DESC;
	

--Q16 Which products are at risk of stockouts (low quantity)?

SELECT 
    "name", 
    SUM("quantity") AS TotalQuantity
FROM Zepto1
GROUP BY "name"
ORDER BY TotalQuantity ASC;

--Q17. What is the total inventory weight per Name?

SELECT 
	"name",
	SUM("weightInGms") AS Total_Weight_Grams
FROM Zepto1
GROUP BY "name"
ORDER BY Total_Weight_Grams DESC;

--Q18. Which product contributes the most to inventory weight?

SELECT 
	"name",
	SUM("weightInGms") AS Total_Weight_Grams
FROM Zepto1
GROUP BY "name"
ORDER BY Total_Weight_Grams DESC;

--Q19. Which products have duplicate entries (same name, different weights)?
SELECT 
    "name", SUM("weightInGms")
FROM Zepto1
GROUP BY "name"
HAVING COUNT(DISTINCT "weightInGms") > 1;

--Q20. What is the distribution of stock between categories?

SELECT "Category", SUM("quantity") AS TotalQuantity FROM Zepto1
GROUP BY "Category"
ORDER BY TotalQuantity  DESC;
        --- Percentages--

SELECT 
    "Category", 
    SUM("quantity") AS TotalQuantity,
    ROUND(
        (SUM("quantity") * 100.0 / (SELECT SUM("quantity") FROM Zepto1))
    ,2) AS PercentOfTotal
FROM Zepto1
GROUP BY "Category"
ORDER BY TotalQuantity DESC;


--Q21. Category-Level Insights- What is the average MRP per category?

SELECT "Category", AVG(mrp) AS AvgMrp FROM Zepto1
GROUP BY "Category"
ORDER BY AvgMrp DESC;

--Q22. Prroduct Name-Level Insights- What is the average MRP per Product Name?

SELECT "name", ROUND(AVG(mrp),2) AS AvgMRP FROM Zepto1
	GROUP BY "name"
	ORDER BY AvgMRP DESC;

--Q23. What is the average selling price per category?

SELECT "Category", ROUND(AVG("discountedSellingPrice"),2) AS AvgSellingPrice FROM Zepto1
	GROUP BY "Category"
	ORDER BY AvgSellingPrice DESC;

--Q24. Which category has the highest number of products?

SELECT "Category", COUNT(*) FROM Zepto1
	GROUP BY "Category"
	ORDER BY COUNT(*) DESC;

--Q25. Which category has the lowest number of products?

SELECT "Category", COUNT(*) FROM Zepto1
	GROUP BY "Category"
	ORDER BY COUNT(*) ASC;
	
--Q26. What is the total revenue contribution of each category?

SELECT "Category", SUM("discountedSellingPrice") AS Total_Revenue FROM zepto1
	GROUP BY "Category" 
	ORDER BY Total_Revenue DESC;

--Q27. Which category has the highest discount percentage overall?

SELECT "Category", "discountPercent" FROM Zepto1
	
	ORDER BY "discountPercent" DESC;

--Q28. Which category has the most premium products (MRP > 50,000)?

SELECT "Category", "name", mrp FROM Zepto1
	WHERE mrp > 50000
	ORDER BY mrp DESC;

--Q29. Which category has the most budget products (MRP < 5,000)?

SELECT "Category", "name", mrp FROM Zepto1
	WHERE mrp < 5000
	ORDER BY mrp DESC;

--Q30. What is the weighted average discount per category?

SELECT 
    "Category",
    ROUND(
        SUM("discountPercent" * "quantity") * 1.0 / SUM("quantity"),
    2) AS WeightedAvgDiscount
FROM Zepto1
GROUP BY "Category"
ORDER BY WeightedAvgDiscount DESC;

--Q31. Which category has the highest stock value (selling price × quantity)?

SELECT 
    "Category",
    SUM("discountedSellingPrice" * "quantity") AS StockValue
FROM Zepto1
GROUP BY "Category"
ORDER BY StockValue DESC
LIMIT 1;

--Product-Level Insights-
--Q32. Which product has the highest MRP?

SELECT "name", mrp FROM Zepto1
	ORDER BY mrp DESC
	LIMIT 1;

--Q33. Which product has the lowest MRP?

SELECT "name", mrp 
FROM Zepto1
	WHERE mrp > 0
	ORDER BY mrp ASC
	LIMIT 10;


--Q34. Which product has the highest selling price?

SELECT "name", "discountedSellingPrice" FROM Zepto1
	ORDER BY mrp DESC
	LIMIT 1;


--Q35. Which product has the lowest selling price?

SELECT "name", "discountedSellingPrice" FROM Zepto1
	WHERE "discountedSellingPrice" > 0
	ORDER BY mrp ASC
	LIMIT 1;

--Q36. Which product has the highest discount amount in absolute terms?

SELECT "name", (mrp*"discountPercent" / 100) AS total_discount
FROM Zepto1
ORDER BY total_discount DESC;


--Q37. Which product has the lowest discount amount?

SELECT "name", (mrp*"discountPercent" / 100) AS total_discount
FROM Zepto1
WHERE (mrp*"discountPercent" / 100) > 0
ORDER BY total_discount ASC;


--Q38. Which product has the highest Quantity value?

SELECT "name", "quantity" FROM Zepto1
ORDER BY "quantity" DESC;

--Q39. Which product has the lowest Quantity value?
SELECT "name", "quantity" FROM Zepto1
WHERE "quantity">0
ORDER BY "quantity" ASC;

--Q40. Which product has the highest weight per unit?

SELECT "name", "weightInGms" FROM Zepto1
ORDER BY "weightInGms" DESC;

--Q41. products in stock va out of stock
SELECT "outOfStock", COUNT(*) FROM Zepto1
GROUP BY "outOfStock";

--Q42. Which product has the lowest weight per unit?
SELECT "name", "weightInGms" FROM Zepto1
WHERE "weightInGms" > 0
ORDER BY "weightInGms" ASC;


--Comparative & Trend Analysis
--Q43. Compare average discounts between "Fruits & Vegetables" and "Cooking Essentials".

SELECT  "Category",
AVG(mrp - "discountedSellingPrice") AS AvgDiscount FROM Zepto1
WHERE "Category" IN ('Fruits & Vegetables', 'Cooking Essentials')
GROUP BY "Category";

--Q44. Compare total stock value between categories.
SELECT "Category",
SUM("discountedSellingPrice" * "availableQuantity") AS TotalStockValue
FROM Zepto1
GROUP BY "Category"
ORDER BY TotalStockValue DESC;

--Q45. Compare average MRP between categories.
SELECT "Category", AVG(mrp) AS AvgMRP
FROM Zepto1
GROUP BY "Category"
ORDER BY AvgMRP DESC;

--Q46. Compare average selling price between categories.
SELECT 
    "Category",
    AVG("discountedSellingPrice") AS AvgSellingPrice
FROM Zepto1
GROUP BY "Category"
ORDER BY AvgSellingPrice DESC;

--Q47. Compare total inventory weight between categories.

SELECT "Category", SUM("weightInGms" * "availableQuantity") AS TotalInventoryWeight
FROM Zepto1
GROUP BY "Category"
ORDER BY TotalInventoryWeight DESC;


--Q48. Compare number of products with >20% discount across categories.

SELECT "Category",
COUNT(*) AS ProductsWith20PlusDiscount
FROM Zepto1
WHERE ("discountPercent") > 20
GROUP BY "Category"
ORDER BY ProductsWith20PlusDiscount DESC;


--Q49. Compare number of products with <5% discount across categories.
SELECT "Category",
COUNT(*) AS ProductsWith20PlusDiscount
FROM Zepto1
WHERE ("discountPercent") < 5
GROUP BY "Category"
ORDER BY ProductsWith20PlusDiscount DESC;

--Q50. Compare stock availability between categories.

SELECT "Category",
SUM("availableQuantity") AS TotalStockAvailable
FROM Zepto1
GROUP BY "Category"
ORDER BY TotalStockAvailable DESC;

--Q51. Compare premium vs budget product distribution.
SELECT 
    "Category",
    SUM(CASE WHEN mrp >= 1500 THEN 1 ELSE 0 END) AS PremiumProducts,
    SUM(CASE WHEN mrp < 1500 THEN 1 ELSE 0 END) AS BudgetProducts
FROM Zepto1
GROUP BY "Category"
ORDER BY PremiumProducts DESC;

--Q52. Compare duplicate product entries (same name, different weights).

SELECT 
    "Category",
    "name",
    COUNT(DISTINCT "weightInGms") AS DifferentWeights
FROM Zepto1
GROUP BY "Category", "name"
HAVING COUNT(DISTINCT "weightInGms") > 1
ORDER BY DifferentWeights DESC;

SELECT * FROM Zepto1;
