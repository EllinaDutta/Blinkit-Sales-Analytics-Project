SELECT * FROM blinkit.blinkit_data;

UPDATE blinkit_data
SET Item_Fat_Content = 
    CASE 
        WHEN Item_Fat_Content IN ('LF', 'low fat') THEN 'Low Fat'
        WHEN Item_Fat_Content = 'reg' THEN 'Regular'
        ELSE Item_Fat_Content
    END;

SELECT 
    CAST(SUM(Total_Sales) / 100000 AS DECIMAL (10 , 2 )) AS Total_Sales_in_Millions
FROM
    blinkit_data;	


SELECT 
    CAST(AVG(Total_Sales) AS SIGNED) AS Avg_Sales
FROM
    blinkit_data;
    
SELECT 
    COUNT(*)
FROM
    blinkit_data;
    
    SELECT 
    CAST(AVG(Rating) AS DECIMAL (10 , 1 )) AS Avg_Rating
    FROM
    blinkit_data;

SELECT 
    Item_Fat_Content,
    CAST(SUM(Total_Sales) AS DECIMAL (10 , 2 )) AS Total_Sales,
    CAST(AVG(Total_Sales) AS SIGNED) AS Avg_Sales,
    CAST(AVG(Rating) AS DECIMAL (10 , 1 )) AS Avg_Rating,
    Count(*) as No_of_Items
FROM
    blinkit_data
GROUP BY Item_Fat_Content;


SELECT 
    Item_Type,
    CAST(SUM(Total_Sales) AS DECIMAL (10 , 2 )) AS Total_Sales
FROM
    blinkit_data
GROUP BY Item_Type;


SELECT 
    Outlet_Location_Type,
    IFNULL(ROUND(SUM(CASE WHEN Item_Fat_Content = 'Low Fat' THEN Total_Sales END), 2), 0) AS Low_Fat,
    IFNULL(ROUND(SUM(CASE WHEN Item_Fat_Content = 'Regular' THEN Total_Sales END),2), 0) AS Regular
FROM blinkit_data
GROUP BY Outlet_Location_Type
ORDER BY Outlet_Location_Type;


SELECT Outlet_Establishment_Year, CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM blinkit_data
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year;


SELECT 
    Outlet_Size, 
    CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM blinkit_data
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;



SELECT Outlet_Location_Type, CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM blinkit_data
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC;


SELECT Outlet_Type, 
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Avg_Sales,
		COUNT(*) AS No_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating,
		CAST(AVG(Item_Visibility) AS DECIMAL(10,2)) AS Item_Visibility
FROM blinkit_data
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC;
