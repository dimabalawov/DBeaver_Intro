-- 1.
select *
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.Time_of_Day = 'Afternoon';

-- 2. 
select 
    cs.Weekday,
    cs.coffee_name
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.Time_of_Day in ('Afternoon', 'Morning');

-- 3.
select 
    count(*) as total_rows
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.Time_of_Day = 'Night';

-- 4.
select 
    round(sum(cs.money), 2) as total_sum
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.Time_of_Day in ('Afternoon', 'Night')
  and cs.coffee_name = 'Cortado'
  and extract(month from date(cs.Date)) = 5;


-- 5.
select 
    round(sum(cs.money), 2) as total_sum
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.Time_of_Day = 'Morning'
  and cs.Weekday in ('Fri','Sat','Sun')
  and extract(month from date(cs.Date)) = 12
  and cs.coffee_name = 'Hot Chocolate';
