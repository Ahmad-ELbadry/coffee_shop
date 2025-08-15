-- select the row database and take a look at it 
SELECT * 
	FROM dirty_cafe_sales
#order by 2,1
where Item = ''
;
-- create a new table to freely alter
create table cafe_sales
	like dirty_cafe_sales
;
-- insert the row data in the new table
insert cafe_sales
	select *
	from dirty_cafe_sales
;
-- make sure everything is working fine by looking at the new table	
select *
	from cafe_sales;
-- by looking at the data i find a missing data in more then one column 
-- reviewing it and see what can by fixed and what not 
-- deleting the unfixable data for more accurate analysis 
delete 
	from cafe_sales
	where Item = ''
;
-- looking at the missing data in 'total spent' column 
-- 'total spent' = pricr * quantity and i didn't have missing in those columns so it's fixable 
-- to look at all the missing at ones i looked for it togther
-- by the way u need to use the `` above the Tap key not '' or "" for column names with space 
select *
	from cafe_sales
	where `Total Spent` = '' or `Total Spent` = 'ERROR' or `Total Spent` ='UNKNOWN'
;
-- update the column with the new information
update cafe_sales
set `Total Spent` = `Price Per Unit`*Quantity
where `Total Spent` = '' or `Total Spent` = 'ERROR' or `Total Spent` ='UNKNOWN'
;
-- the same as before looking for all the missing at ones
select *
	from cafe_sales
	where `Payment Method` = '' or `Payment Method` = 'ERROR' or `Payment Method` ='UNKNOWN'
;
-- changing it all to null for eazy finding and changing if needed
update cafe_sales
set `Payment Method` = null
where `Payment Method` = '' or `Payment Method` = 'ERROR' or `Payment Method` ='UNKNOWN'
;
update cafe_sales
set Location = null
where Location = '' or Location = 'ERROR' or Location ='UNKNOWN'
;
update cafe_sales
set `Transaction Date` = null
where `Transaction Date` = '' or `Transaction Date` = 'ERROR' or `Transaction Date` ='UNKNOWN'
;
-- looking for any duplicates and didn't find any 
-- but i left it for anyone want to see the chain of thought or copying the code for another cleaning project so this one will help him or her
with gg as(
select *,row_number() over(
partition by `Transaction ID` order by `Transaction ID`) as row_num
from cafe_sales)
select *
from gg
where row_num =1
;
-- final look at nulls to see what have to by deleted and what i can work around
select *
	from cafe_sales
	where Item is null and `Payment Method` is null and Location is null
;
delete 
	from cafe_sales
	where Item is null
;
-- and thats it ^_^








