use world;
show tables;
describe city;
 select * from city;
 select name , population, district  from city ;
 select name ,population,  population+10, district  from city ;
 select name , population, district, countrycode  from city ;
-- what is database 
-- what is file system and how it is diff from dbms
-- type of dbms and name of each and one 
-- dbms and rdbms 
-- where clause 

-- where clause we will filter the data 
select * from city where district = "Zuid-Holland";
select * from city where countrycode="ARG"; -- filter city 
select * from city where population >600000;
select * from city where countrycode <> "ARG"; -- filter city 
select * from country where continent = "north america";
select * from country where continent in ("north america" , "Europe","asia");
--  in operator is used to filter the data in specific set of values 
-- indepyear
select name , continent , indepyear from country where indepyear in (1901,1960); -- only 1901 and 1960
select name , continent , indepyear from country where indepyear between 1901 and 1960; -- 1901 to 1960
select name , continent , indepyear from country where indepyear not between 1901 and 1960;
-- between range of values 
-- in specific value mai search krna 
-- get the code , countryname, region  where the region is not middlist ?
-- get the name , indepyear and population with the expected 10% incrmeent in population ?
-- get all the columns of the country where the life expectancy is from 38.3 or 66.4?
-- get the name continent , population and gnb columns where the population is not from 5000 to 200000?
select code ,name, region from country where region <> "midlist";
select name ,indepyear , population from country where population * 1.10;
select * from country where lifeexpectancy between  38.3 and 66.4 ;
select name, continent,population from country where population not between 5000 and 200000;
-- like => pattern ko search krna 
select name, continent from country  where continent like 'Asia';
-- wildcard characters 
-- % ( we are finding 0 or more charactersn)
select name, continent from country where name like 'A%'; -- first a uske baad kitne bhi 
select name, continent from country where name like '%A';
select name, continent from country where name like '%A%';
select name, continent from country where name like '%AD%';
select name, continent from country where name like 'IR__'; -- one single character 
-- logical operator 
-- string functions videos 
use world;
select name, continent from country where name like '_u_';
select name, continent from country where name like '_u%a_';
 -- get the name,, continent , country region where the continent is not same as europe?
-- get the name,, continent , country region where the second letter of the region is a?
-- get the name,, continent , country region where in the continent the last character is i ?
-- get the name,, continent , country region where the continent should of 5 characters ?
-- get the name,, continent , country region where in the continent the second letter is c and last second is i ?
-- get the name,, continent , country region where two aa should be there seprated with the character ?
select name, continent , region from country where continent <> "europe";
select name, continent , region from country where region like' _a% ';
select name, continent , region from country where region like' %i ';
select name, continent , region from country where continent like '_____';
select name, continent , region from country where continent like '_c%i_';
select name, continent , region from country where continent like "A__%B";

-- operator in sql 
-- and , or 
select * from country where continent = "asia " or  continent= "africa";
select * from country where continent = "asia " and region = "middle east";
select * from  country where continent = "asia " or  indepyear= 1901;















