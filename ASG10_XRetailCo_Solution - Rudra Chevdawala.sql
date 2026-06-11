USE XretailCo;

# IR#1 Count of Transactions and Customers by Store and Region
SELECT
    r.regionname AS Region,
    s.storeid    AS Store,
    COUNT(DISTINCT t.tid)        AS Transaction_Count,
    COUNT(DISTINCT t.customerid) AS Customer_Count
FROM region r, store s, salestransaction t
WHERE r.regionid = s.regionid
  AND s.storeid = t.storeid
GROUP BY r.regionname, s.storeid
ORDER BY r.regionname, s.storeid;


# IR#2a Products Supplied by Each Vendor
SELECT
    v.vendorname  AS Vendor_Name,
    p.productname AS Product_Name
FROM vendor v, product p
WHERE v.vendorid = p.vendorid
ORDER BY v.vendorname;

# IR#2b Index Creation and Basic Performance Discussion
EXPLAIN
SELECT
    v.vendorname,
    p.productname
FROM vendor v, product p
WHERE v.vendorid = p.vendorid
ORDER BY v.vendorname;

/*
Observation: 
After creating The index on vendorname, the EXPLAIN output shows that MySQL
is using the index when sorting by vendor name. This means the index is being
picked up by the query.

Conclusion: 
As a result since the data is small, there isn’t a big performance difference right now,
but the index helps the query run more efficiently and will be useful as the
table gets larger.
*/


# IR#3 Individual Transactions Per Store
-- Store S1
SELECT
    t.tid        AS Transaction_ID,
    t.customerid AS Customer_ID,
    s.productid  AS Product_ID,
    p.productname AS Product_Name,
    t.tdate      AS Transaction_Date,
    s.noofitems  AS Items_Sold
FROM salestransaction t, soldvia s, product p
WHERE t.tid = s.tid
  AND s.productid = p.productid
  AND t.storeid = 'S1';

-- Store S2
SELECT
    t.tid,
    t.customerid,
    s.productid,
    p.productname,
    t.tdate,
    s.noofitems
FROM salestransaction t, soldvia s, product p
WHERE t.tid = s.tid
  AND s.productid = p.productid
  AND t.storeid = 'S2';

-- Store S3
SELECT
    t.tid,
    t.customerid,
    s.productid,
    p.productname,
    t.tdate,
    s.noofitems
FROM salestransaction t, soldvia s, product p
WHERE t.tid = s.tid
  AND s.productid = p.productid
  AND t.storeid = 'S3';


# IR#4 Consolidated Results for S1, S2, and S3
SELECT
    t.storeid    AS Store,
    t.tid        AS Transaction_ID,
    t.customerid AS Customer_ID,
    p.productname AS Product_Name,
    t.tdate      AS Transaction_Date,
    s.noofitems  AS Items_Sold
FROM salestransaction t, soldvia s, product p
WHERE t.tid = s.tid
  AND s.productid = p.productid
  AND t.storeid IN ('S1', 'S2', 'S3')
ORDER BY t.storeid, t.tid;


# IR#5a Stores With Sales Activity
SELECT storeid, storezip
FROM store st
WHERE EXISTS
      (SELECT *
       FROM salestransaction t
       WHERE t.storeid = st.storeid);

# IR#5b Create a View for Stores With Sales Activity
CREATE OR REPLACE VIEW Stores_With_Sales AS
SELECT
    st.storeid,
    st.storezip,
    r.regionname AS Region
FROM store st, region r
WHERE st.regionid = r.regionid
  AND EXISTS
      (SELECT *
       FROM salestransaction t
       WHERE t.storeid = st.storeid);


# IR#6 Total Quantity of Products Sold by category
SELECT
    c.categoryname AS Category,
    SUM(s.noofitems) AS Total_Quantity_Sold
FROM category c, product p, soldvia s
WHERE c.categoryid = p.categoryid
  AND p.productid = s.productid
GROUP BY c.categoryname;


# IR#7 Categories Where Total Quantity Sold > 5 
SELECT
    c.categoryname AS Category,
    SUM(s.noofitems) AS Total_Quantity_Sold
FROM category c, product p, soldvia s
WHERE c.categoryid = p.categoryid
  AND p.productid = s.productid
GROUP BY c.categoryname
HAVING SUM(s.noofitems) > 5;