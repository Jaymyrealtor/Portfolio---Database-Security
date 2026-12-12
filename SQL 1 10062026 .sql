-- 1) Display the count of the number of rows in the Country table.
select count(*) as countrycount from country
-- 195

-- 2) Delete a specified record in the Continent table and prove that it is deleted. (before and after)
select * from Continent where Continent.ContinentID = 7

delete from Continent where Continent.ContinentID = 7

select * from Continent where Continent.ContinentID = 7
-- (0 rows affected)

-- 3) Two table implied join qualified with a key value.
Select country.Name, CountryContinent.ContinentID
from country, CountryContinent
where country.CountryID = CountryContinent.CountryID
and CountryContinent.ContinentID = 1
-- Afghanistan, 1

-- 4) Three table implied join qualified with a key value.
Select country.Name, Continent.Name
from country, CountryContinent, Continent
where country.CountryID = CountryContinent.CountryID
and CountryContinent.ContinentID = Continent.ContinentID
and country.CountryID = 1
-- Afghanistan / Asia

-- 5) Use twelve SQL functions (such as SUM).
select sum(Population) from country
select avg(Population) from country
select max(Population) from country
select min(Population) from country
select count(*) from country
select len(Name) from country where country.CountryID = 1
select upper(Name) from country where country.CountryID = 1
select lower(Name) from country where country.CountryID = 1
select substring(Name, 1, 3) from country where country.CountryID = 1
select left(Name, 3) from country where country.CountryID = 1
select right(Name, 3) from country where country.CountryID = 1
select getdate()
-- 300000, 300000, 300000, 300000, 197, 11......

-- 6) Write an SQL statement that utilizes 'like' in the where clause.
select * from country
where country.Name like 'U%'
-- Uganda, Ukraine, United Arab Emirates, United Kingdom, United States,

-- 7) Demonstrate the use of the rowcount feature to return 4 rows...
set rowcount 4
select * from country

set rowcount 0
select * from country

select top 4 * from country
-- Afghanistan, Albania, Algeria, Andorra

-- 8) Create a SQL routine to insert values into the Person table.
insert into Person (PersonID, LName, FName, MName)
values (206, 'Stokes', 'Mrs.', '')
-- (1 row affected)

-- 9) Create a SQL routine to update one middle name in the Person table.
update Person
set Person.MName = 'American'
where Person.PersonID = 205
-- (1 row affected)

-- 10) Create SQL to truncate and populate a new table with at least 4 rows... Use Safety table.
truncate table SafetyIndex

insert into SafetyIndex (SafetyID, [Desc]) values (1, 'Low Risk - Safe')
insert into SafetyIndex (SafetyID, [Desc]) values (2, 'Moderate Risk - Caution')
insert into SafetyIndex (SafetyID, [Desc]) values (3, 'High Risk - Danger')
insert into SafetyIndex (SafetyID, [Desc]) values (4, 'Extreme Risk - Avoid')
select * from SafetyIndex
-- Low Risk - Safe, Moderate Risk - Caution, High Risk - Danger,

-- 11) Create a SQL statement that inserts 2 Countries for a Person of your choice and 3 Countries for another Person of your choice.

-- First Person Choice: Dr. Gogolin (PersonID 50) gets 2 countries
insert into PersonCountry (PersonID, CountryID) values (50, 1)
insert into PersonCountry (PersonID, CountryID) values (50, 3)

-- Second Person Choice: Mr. Stokes (PersonID 60) gets 3 countries
insert into PersonCountry (PersonID, CountryID) values (60, 2)
insert into PersonCountry (PersonID, CountryID) values (60, 4)
insert into PersonCountry (PersonID, CountryID) values (60, 5)
-- (1 row affected)
-- (1 row affected)
-- (1 row affected)
-- (1 row affected)
-- (1 row affected)

-- 12) create a query that uses group by with the countries and conotinent table
Select continent.Name, count(country.Name)
from country, CountryContinent, Continent
where country.CountryID = CountryContinent.CountryID
and CountryContinent.ContinentID = Continent.ContinentID
group by continent.Name
-- Africa 54, Asia 50, Europe 44, North America 24, South America 12

-- 13) create a sql statement that utilizes the substring command
select substring(Name, 3, 5)
from Continent
-- ia, rica, tarct, rth A, uth A, rope

-- 14) Demonstrate the use of distinct, ascending, descending in a query.
select distinct Name
from Continent
order by Name asc

select distinct Name
from Continent
order by Name desc
-- Africa, Antarctica, Asia, Europe, North America, South America

-- 15) Demonstrate @@version
select @@version
-- Microsoft SQL Server 2025

-- 16) How many languages in the language table (number, not list of records).
select count(*) as languagecount from Language
-- 183

-- 17 not on prompt

-- 18) Which Continent had the most Countries.
select continent.Name, count(country.CountryID) as TotalCountries
from country, CountryContinent, Continent
where country.CountryID = CountryContinent.CountryID
and continent.ContinentID = CountryContinent.ContinentID
group by continent.Name
order by TotalCountries desc
-- Africa 54, Asia 50, Europe 44, North America 24, South America 12

-- 19) Which Person member had the longest Last Name.
select Person.FName, Person.LName, len(Person.LName) as NameLength
from Person
order by NameLength desc
-- Carolyn, Richardson, 10

-- 20) Write a script that creates the data to create a new Country
insert into Language (LanguageID, Language) values (99, 'American')
insert into Language (LanguageID, Language) values (100, 'human')

insert into country (CountryID, Name, Population) values (196, 'New America', 500000)
insert into CountryContinent (CountryID, ContinentID) values (196, 1)
insert into CountryLanguage (CountryID, LanguageID) values (196, 99)

insert into country (CountryID, Name, Population) values (197, 'Coleabo', 300000)
insert into CountryContinent (CountryID, ContinentID) values (197, 1)
insert into CountryLanguage (CountryID, LanguageID) values (197, 100)

select country.Name, Continent.Name, Language.Language
from country, CountryContinent, Continent, CountryLanguage, Language
where country.CountryID = CountryContinent.CountryID
and CountryContinent.ContinentID = Continent.ContinentID
and country.CountryID = CountryLanguage.CountryID
and CountryLanguage.LanguageID = Language.LanguageID
and country.CountryID in (196, 197)
-- 7 rows affected 