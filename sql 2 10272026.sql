/*1.	 Display the count of the number of rows in a table.*/
SELECT COUNT(*) AS rows 
FROM person
/*2.	Delete a specified record in a table and prove that it is deleted.*/
SELECT * FROM person WHERE PersonID = 77
DELETE FROM Person WHERE PersonID = 77
SELECT * FROM person WHERE PersonID = 77
/*3.	Two table join that creates a view.*/
CREATE VIEW viewtwotable AS
SELECT P.PersonID, P.FName, P.LName, PC.CountryID, PC.VisitNbr
FROM Person AS P
INNER JOIN PersonCountry AS PC ON P.PersonID = PC.PersonID
/*4.	Three table join qualified with a key value from one view and one other table.*/
SELECT V.FName, V.LName, V.VisitNbr, C.Name AS CountryName
FROM viewtwotable AS V
INNER JOIN Country AS C ON V.CountryID = C.CountryID
WHERE C.CountryID = 10
/*5.	Use five SQL functions (such as SUM). */
SELECT SUM(Population) AS totalpopulation FROM Country
SELECT AVG(Population) AS averagecountrypopulation FROM Country
SELECT MAX(Population) AS maxpopoulation FROM Country
SELECT MIN(Safety) As minsafteyscore FROM Country
SELECT COUNT(CountryID) AS totalcountries FROM Country
/*6.	Create a SQLstored procecdure to insert values into a row using variables passed in on execution.*/
/**/
/*7.	Write the SQL to create a table, key, and index. This must not be generated SQL.  Example after #12.*/
CREATE TABLE bananas5
(
ContinentID int NOT NULL,
ContinentName varchar(50) NOT NULL,
RegionCode varchar(10) NULL,
CONSTRAINT bananas1 PRIMARY KEY CLUSTERED (ContinentID ASC)
ON [PRIMARY]
) ON [PRIMARY]
/*8.	Create a query that uses Group By*/
SELECT Safety AS safetylevel, COUNT(*) AS NumberOfCountries
FROM Country
GROUP BY Safety
/*9.	Demonstrate the use of distinct, ascending, descending in a query. The result set must have at least 7 rows.*/
SELECT DISTINCT Location, Name
FROM Country
ORDER BY Location ASC, Name DESC
/*10.	Create a query that demonstrates an inner join (includes join in statement)*/
SELECT C.Name AS CountryName, CL.LanguageID, CL.OfficialLanguage
FROM Country AS C
INNER JOIN CountryLanguage AS CL ON C.CountryID = CL.CountryID
/*11.	Create a query that demonstrates a left outer join  (includes join in statement)*/
SELECT P.FName, P.LName, PC.CountryID, PC.VisitNbr
FROM Person AS P
LEFT OUTER JOIN PersonCountry AS PC ON P.PersonID = PC.PersonID
/*12.	Create a query that demonstrates a right outer join  (includes join in statement)*/
SELECT CL.CountryID, L.LanguageID, L.Language AS LanguageName
FROM CountryLanguage AS CL
RIGHT OUTER JOIN Language AS L ON CL.LanguageID = L.LanguageID