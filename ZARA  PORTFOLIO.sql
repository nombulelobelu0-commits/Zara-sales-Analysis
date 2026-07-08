CREATE TABLE `zara3` (
  `Product ID` int DEFAULT NULL,
  `Product Position` text,
  `Promotion` text,
  `Product Category` text,
  `Seasonal` text,
  `Sales Volume` int DEFAULT NULL,
  `brand` text,
  `name` text,
  `price` double DEFAULT NULL,
  `currency` text,
  `scraped_at` text,
  `terms` text,
  `section` text,
  `priceRange` varchar(50) DEFAULT NULL,
  `salesCatergory` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert into zara3 (`Product ID`, `Product Position`, `Promotion`, `Product Category`, `Seasonal`, `Sales Volume`, `brand`, `name`, `price`, `currency`, `scraped_at`, `terms`, `section`, `priceRange`, `salesCatergory`)
select `Product ID`, `Product Position`, `Promotion`, `Product Category`, `Seasonal`, `Sales Volume`, `brand`, `name`, `price`, `currency`, `scraped_at`, `terms`, `section`, `priceRange`, `salesCatergory` 
FROM `portfoliozara`.`zara2`;

select * 
from zara3;

-- now we checking sum of sales volume by product position
select `product position`, sum(`sales volume`)
from zara3
group by `product position`
order by 2 desc;

-- sum of sales by volume by Season
select Seasonal, sum(`sales volume`)
from zara3
group by Seasonal
order by 2 desc;

-- section by volume by 
select `Section`, sum(`sales volume`)
from zara3
group by `Section`
order by 2 desc;

-- terms and price range by price
select `terms`,`priceRange`, sum(`price`)
from zara3
group by `terms`,`priceRange`
order by 3 desc ;

-- terms  by sales volume
select `terms`, sum(`Sales Volume`)
from zara3
group by `terms`
order by 2 desc ;

-- price Range by sales volume
select `priceRange`, sum(`Sales Volume`)
from zara3
group by `priceRange`
order by 2 desc ;

-- promotion by sales volume
select `Promotion`, sum(`Sales Volume`)
from zara3
group by `promotion`
order by 2 desc ;

-- Price by Terms
select terms ,Round(sum(price),0)
from zara3
group by terms
order by 2 desc;

-- Revenue by terms
select terms, Round(sum(`sales volume`*price),0)
from zara3
group by terms
order by 2 desc;



-- count of pruduct
select  count( `brand` ) AS grand_total_product  
from zara3;
-- group by `brand`;

-- sum of sales volume
SELECT SUM(`Sales Volume`) AS grand_total_sales
FROM zara3;

-- sum of price
SELECT SUM(`price`) AS grand_total_price
FROM zara3;

-- Revenue made
select sum(`sales volume`*price)
from zara3




select * 
from zara3;



-- now we create views

create view productposition_sales_summary as
select `product position`, sum(`sales volume`)
from zara3
group by `product position`;
-- order by 2 desc;

create view seasonal_sales_summary as
select `Seasonal`, sum(`sales volume`)
from zara3
group by `Seasonal`;
-- order by 2 desc;

create view section_sales_summary as
select `Section`, sum(`sales volume`)
from zara3
group by `Section`;
-- order by 2 desc;

create view terms_sales_summary as
select `terms`,`priceRange`, sum(`price`)
from zara3
group by `terms`,`priceRange`;
-- order by 3 desc ;



create view priceRange_sales_summary as
select `priceRange`, sum(`Sales Volume`)
from zara3
group by `priceRange`;
-- order by 2 desc ;

create view promotion_sales_summary as
select `Promotion`, sum(`Sales Volume`)
from zara3
group by `promotion`;
-- order by 2 desc ;

create view grand_total_product  as
select  count( `brand` ) AS grand_total_product  
from zara3;
-- group by `brand`;

create view grand_total_sales  as
SELECT SUM(`Sales Volume`) AS grand_total_sales
FROM zara3;

create view grand_total_price  as
SELECT SUM(`price`) AS grand_total_price
FROM zara3;

create view Revenue_made  as
select sum(`sales volume`*price) As Revenue
from zara3;

create view terms_price_summary as
select terms, Round(sum(price),0)
from zara3
group by terms;

create view terms_revenue_summary as
select terms, Round(sum(`sales volume`*price),0)
from zara3
group by terms
order by 2 desc;






















