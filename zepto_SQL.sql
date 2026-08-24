drop table if exists zepto;
create table zepto(

sku_id serial primary key,
category varchar(120),
name varchar(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent numeric(5,2),
availableQuantity integer,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

-- Data Exploration
-- COunt Rows

select count(*) from zepto

select * from zepto

-- null values

select * from zepto
where name is null 
OR
category is null or
discountPercent is null or
weightInGms is null or
availableQuantity is null
or
discountedSellingPrice is null or
weightInGms is null or
outOfStock is null or
quantity is null

-- differenet product categories
select distinct category from zepto
order by category

--products in stock vs out of stock
SELECT outOfStock, count(sku_id)
from zepto
GROUP by outOfStock

-- product names present more then one
select name, count(sku_id) as "number of SKU's " from zepto
group by name
HAVING count(sku_id)>1
order by count(sku_id) desc;

-- Data cleaning
--procust price zero
select * from zepto
where mrp=0 or discountedSellingPrice=0

delete from zepto where mrp=0



--convert paisa into rupees
update zepto
set mrp=mrp/100.0,
discountedsellingprice= discountedsellingprice/100.0;

--Business insights

--top 10 products  based on discount
select * from zepto
select name, discountpercent from zepto
order by discountpercent desc limit 10


--products with high mrp but outofstock

select * from zepto

select distinct name, mrp, outofstock from zepto
where outofstock= true and mrp>300
order by mrp desc

--Estimated revenue from each category

select * from zepto

select category,
sum(discountedsellingprice*availablequantity) as Total_Revenue from zepto
GROUP by category
order by Total_Revenue

-- products where mrp is greater then 500 and discount is less then 10%

select distinct name, mrp, discountpercent from zepto
where mrp>500 and discountpercent<10
order by name

-- top 5 categories offering the highest avg disxount percentage
select category, avg(discountpercent) from zepto
group by category
order by avg(discountPercent) DESC limit 5


-- find the price per gram for products above 100g and sort by best VALUE
select * from zepto
select distinct name, weightingms, discountedsellingprice, 
Round(discountedsellingprice / weightingms,2) as price_per_gm from zepto
where weightingms >100
order by  price_per_gm;

-- group the products into categories like low medium bulk

select distinct name, category, weightingms,
case when weightingms< 1000 THEN 'Low'
when weightingms <5000 then 'Medium'
else 'Bulk'
end as weight_category
from zepto

-- total inventory weight per category
select category, sum(weightingms*availablequantity) as total_inventory_weight  from zepto
group by category
order by total_inventory_weight desc


















































