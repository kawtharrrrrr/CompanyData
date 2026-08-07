--find best Manufacturer to deal with 
SELECT * 
FROM `kawthar64.Company.CompanyData` ;

--Show Manufacturer sales,profit and order count
SELECT 
distinct(`Manufacturer`),
sum(`sales`) as `total of sales`,
sum(`profit`) as `total of profit`,
count(`order qty`) as `count of order`
FROM 
`kawthar64.Company.CompanyData` 
group by `Manufacturer` ;

--show Manufacturer performance in general
with
`ManufacturerSummary` as (
  select
  `Manufacturer` ,
  sum(`sales`) as `total revenue`,
  sum(`profit`) as `total of profit`,
  count(`order qty`) as `total of order`
FROM `kawthar64.Company.CompanyData` 
group by `Manufacturer` 
),
  `companybenchmark` as (
  select
  avg(`total of profit`) as `avg company profit`
  from `ManufacturerSummary`
)
  select 
  m.`Manufacturer`,
  `total revenue`,
  `total of profit`,
  `total of order`,
  `avg company profit`,
  case 
  when `total of profit` > `avg company profit`
  then "excellent"
  else "low than avg"
  end as `the performance`
  from `ManufacturerSummary` m
  cross join `companybenchmark` c
  order by `total of profit` desc;

--show best Manufacturer for each product catugry

--product catugry = Audio
with
`ManufacturerSummary` as (
  select
  `Manufacturer` ,
  `Product Category`,
  sum(`sales`) as `total revenue`,
  sum(`profit`) as `total of profit`,
  count(`order qty`) as `total of order`
FROM `kawthar64.Company.CompanyData` 
  where `Product Category` like "Audio"
group by `Manufacturer`,
`Product Category`
),
  `companybenchmark` as (
  select
  avg(`total of profit`) as `avg company profit`
  from `ManufacturerSummary`
)
  select 
  m.`Manufacturer`,
 `Product Category`,
  `total revenue`,
  `total of profit`,
  `total of order`,
  `avg company profit`,
  case 
  when `total of profit` > `avg company profit`
  then "excellent"
  else "low than avg"
  end as `the performance`
  from `ManufacturerSummary` m
  cross join `companybenchmark` c
  where `Product Category` like "Audio"
  order by `total of profit` desc;
  --Contoso, Ltd and Wide World Importers have excellent performance
   
--product catugry = Cameras and camcorders
with
`ManufacturerSummary` as (
  select
  `Manufacturer` ,
  `Product Category`,
  sum(`sales`) as `total revenue`,
  sum(`profit`) as `total of profit`,
  count(`order qty`) as `total of order`
FROM `kawthar64.Company.CompanyData` 
  where `Product Category` like "Cameras and camcorders "
group by `Manufacturer`,
`Product Category`
),
  `companybenchmark` as (
  select
  avg(`total of profit`) as `avg company profit`
  from `ManufacturerSummary`
)
  select 
  m.`Manufacturer`,
 `Product Category`,
  `total revenue`,
  `total of profit`,
  `total of order`,
  `avg company profit`,
  case 
  when `total of profit` > `avg company profit`
  then "excellent"
  else "low than avg"
  end as `the performance`
  from `ManufacturerSummary` m
  cross join `companybenchmark` c
  where `Product Category` like "Cameras and camcorders "
  order by `total of profit` desc;
  --Fabrikam, Inc is the best option 

--product catugry = Cell phones
with
`ManufacturerSummary` as (
  select
  `Manufacturer` ,
  `Product Category`,
  sum(`sales`) as `total revenue`,
  sum(`profit`) as `total of profit`,
  count(`order qty`) as `total of order`
FROM `kawthar64.Company.CompanyData` 
  where `Product Category` like "Cell phones"
group by `Manufacturer`,
`Product Category`
),
  `companybenchmark` as (
  select
  avg(`total of profit`) as `avg company profit`
  from `ManufacturerSummary`
)
  select 
  m.`Manufacturer`,
 `Product Category`,
  `total revenue`,
  `total of profit`,
  `total of order`,
  `avg company profit`,
  case 
  when `total of profit` > `avg company profit`
  then "excellent"
  else "low than avg"
  end as `the performance`
  from `ManufacturerSummary` m
  cross join `companybenchmark` c
  where `Product Category` like "Cell phones"
  order by `total of profit` desc;
--The Phone Company is the best option

--product catugry = Computers
with
`ManufacturerSummary` as (
  select
  `Manufacturer` ,
  `Product Category`,
  sum(`sales`) as `total revenue`,
  sum(`profit`) as `total of profit`,
  count(`order qty`) as `total of order`
FROM `kawthar64.Company.CompanyData` 
  where `Product Category` like "Computers"
group by `Manufacturer`,
`Product Category`
),
  `companybenchmark` as (
  select
  avg(`total of profit`) as `avg company profit`
  from `ManufacturerSummary`
)
  select 
  m.`Manufacturer`,
 `Product Category`,
  `total revenue`,
  `total of profit`,
  `total of order`,
  `avg company profit`,
  case 
  when `total of profit` > `avg company profit`
  then "excellent"
  else "low than avg"
  end as `the performance`
  from `ManufacturerSummary` m
  cross join `companybenchmark` c
  where `Product Category` like "Computers"
  order by `total of profit` desc;
--Proseware, Inc - Adventure Works - Wide World Importers have excellent performance


--product catugry = Music, Movies and Audio Books
with
`ManufacturerSummary` as (
  select
  `Manufacturer` ,
  `Product Category`,
  sum(`sales`) as `total revenue`,
  sum(`profit`) as `total of profit`,
  count(`order qty`) as `total of order`
FROM `kawthar64.Company.CompanyData` 
  where `Product Category` like "Music, Movies and Audio Books"
group by `Manufacturer`,
`Product Category`
),
  `companybenchmark` as (
  select
  avg(`total of profit`) as `avg company profit`
  from `ManufacturerSummary`
)
  select 
  m.`Manufacturer`,
 `Product Category`,
  `total revenue`,
  `total of profit`,
  `total of order`,
  `avg company profit`,
  case 
  when `total of profit` > `avg company profit`
  then "excellent"
  else "low than avg"
  end as `the performance`
  from `ManufacturerSummary` m
  cross join `companybenchmark` c
  where `Product Category` like "Music, Movies and Audio Books"
  order by `total of profit` desc;
--Contoso, Ltd has excellent performance

--product catugry = TV and Video
with
`ManufacturerSummary` as (
  select
  `Manufacturer` ,
  `Product Category`,
  sum(`sales`) as `total revenue`,
  sum(`profit`) as `total of profit`,
  count(`order qty`) as `total of order`
FROM `kawthar64.Company.CompanyData` 
  where `Product Category` like "TV and Video"
group by `Manufacturer`,
`Product Category`
),
  `companybenchmark` as (
  select
  avg(`total of profit`) as `avg company profit`
  from `ManufacturerSummary`
)
  select 
  m.`Manufacturer`,
 `Product Category`,
  `total revenue`,
  `total of profit`,
  `total of order`,
  `avg company profit`,
  case 
  when `total of profit` > `avg company profit`
  then "excellent"
  else "low than avg"
  end as `the performance`
  from `ManufacturerSummary` m
  cross join `companybenchmark` c
  where `Product Category` like "TV and Video"
  order by `total of profit` desc;
--Contoso, Ltd has excellent performance












