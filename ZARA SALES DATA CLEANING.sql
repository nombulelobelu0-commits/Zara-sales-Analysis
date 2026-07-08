select *
from zara;

-- firstly we cannot edit the data from the original table so we create a second table called 
-- zara2(copy to click board and then create statement)


CREATE TABLE `zara2` (
  `Product ID` int DEFAULT NULL,
  `Product Position` text,
  `Promotion` text,
  `Product Category` text,
  `Seasonal` text,
  `Sales Volume` int DEFAULT NULL,
  `brand` text,
  `url` text,
  `sku` text,
  `name` text,
  `description` text,
  `price` double DEFAULT NULL,
  `currency` text,
  `scraped_at` text,
  `terms` text,
  `section` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- now when we select zara2 the rows are empty so the second step is to Insert * from zara to zara 2
select * 
From zara2;

-- the insert process is below

INSERT INTO zara2 (`Product ID`, `Product Position`, `Promotion`, `Product Category`, `Seasonal`, `Sales Volume`, `brand`, `url`, `sku`, `name`, `description`, `price`, `currency`, `scraped_at`, `terms`, `section`)
SELECT `Product ID`, `Product Position`, `Promotion`, `Product Category`, `Seasonal`, `Sales Volume`, `brand`, `url`, `sku`, `name`, `description`, `price`, `currency`, `scraped_at`, `terms`, `section` 
FROM portfoliozara.zara;

select * 
From zara2;

-- now our zara2 table is filled

-- step2. now we have a second table that we can use to clean the data
--  removing columns that are not usefull

ALTER TABLE zara2 
DROP COLUMN `url`, 
DROP COLUMN `sku`, 
DROP COLUMN `description`;

select * 
From zara2;

-- step 3. removing duplicates
-- check for duplicates using a CTE

WITH duplicate_cte AS (
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY `Product ID`, `Product Position`, `Promotion`, `Product Category`, `Seasonal`, `Sales Volume`, `brand`, `name`, `price`, `currency`, `scraped_at`, `terms`, `section`
           ) AS row_num
    FROM portfoliozara.zara2
)
SELECT * 
FROM duplicate_cte 
WHERE row_num > 1;

-- step 5.Standardize Data
-- checking for hidden duplicates/typos

select * 
From zara2;

SELECT DISTINCT `Product Category` 
FROM portfoliozara.zara2;

SELECT DISTINCT `Product Position` 
FROM portfoliozara.zara2;

SELECT DISTINCT `Promotion` 
FROM portfoliozara.zara2;

SELECT DISTINCT `Seasonal` 
FROM portfoliozara.zara2;

SELECT DISTINCT `terms` 
FROM portfoliozara.zara2;

SELECT DISTINCT `section` 
FROM portfoliozara.zara2;

select *
from zara2;


-- add a new text column named price range
-- where we can separate our prices from cheap,medium and expensive

ALTER TABLE portfoliozara.zara2
ADD COLUMN `priceRange` VARCHAR(50);

UPDATE portfoliozara.zara2
SET `priceRange` = CASE 
    WHEN `price` < 100 THEN 'cheap'
    WHEN `price` > 200 THEN 'expensive'
    ELSE 'medium' 
END;


select *
from zara2;

-- adding another column
ALTER TABLE portfoliozara.zara2
ADD COLUMN `salesCatergory` VARCHAR(50); 

UPDATE portfoliozara.zara2
SET `salesCatergory` = CASE
when `Sales Volume`>2000 then "High sales"
when `Sales Volume`>1000 then "medium sales"
else "low sales"
End;

select *
from zara2;







-- after analyzing the zara sales data ive realised that theres no futher cleaning that must be done
-- DATA CLEANING DONE.




