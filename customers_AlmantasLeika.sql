-- Northwind customers lentelė

-- 1. Suskaičiuokite, kiek yra viso klientų lentelėje customers.

/*SELECT COUNT(CustomerID)
FROM customers;*/

-- 2. Išrinkite unikalių šalių (Country) skaičių lentelėje customers.

/*SELECT DISTINCT Country
FROM customers;*/

-- 3. Išrinkite, kiek klientų yra kiekvienoje šalyje.

/*SELECT 
	Country,
	COUNT(CustomerID) NoCustomers
FROM customers
GROUP BY Country;*/

-- 4. Išrinkite, kiek klientų yra kiekvienoje šalyje, surikiuokite nuo daugiausia klientų turinčių iki mažiausiai, o tada – pagal šalį.

/*SELECT 
	Country,
	COUNT(CustomerID) NoCustomers
FROM customers
GROUP BY Country
ORDER BY 
	NoCustomers DESC,
	Country;*/

-- 5. TOP 5 šalys pagal klientų skaičių.

/*SELECT 
	Country,
	COUNT(CustomerID) NoCustomers
FROM customers
GROUP BY Country
ORDER BY 
	NoCustomers DESC
LIMIT 5;*/

-- 6. Šalys, kuriose > 5 klientų. Pateikite šalį ir klientų skaičių.

/*SELECT 
	Country,
	COUNT(CustomerID) NoCustomers
FROM customers
GROUP BY Country
HAVING NoCustomers < 5
ORDER BY NoCustomers DESC;*/

-- 7. Išrinkite miestus, kuriuose yra tarp 2 ir 5 klientų.

/*SELECT 
	City,
	COUNT(CustomerID) NoCustomers
FROM customers
GROUP BY City
HAVING NoCustomers BETWEEN 2 AND 5
ORDER BY NoCustomers DESC;*/

-- 8. Išrinkite miestus, kurių pavadinimas prasideda raide "B" ir kiek ten yra klientų.

/*SELECT 
	City,
    COUNT(CustomerID) NoCustomers
FROM customers
GROUP BY City
HAVING City LIKE 'b%';*/

-- 9. Išrinkite kiek klientų turi faksą (ne null ir ne tuščias), suskaičiuoti bendrą kiekį.

/*SELECT COUNT(Fax) NoClientsWFax
FROM customers
WHERE Fax > '';*/

-- 10. Miestai, kur bent 2 klientai turi telefoną, prasidedantį „(1)“

/*SELECT
	City,
    COUNT(*) NoCustomers
FROM customers
WHERE Phone LIKE '(1)%'
GROUP BY City
HAVING NoCustomers >= 2
ORDER BY NoCustomers DESC;*/

-- 11. Šalys, kuriose dirba klientai, kurių CompanyName turi žodį „Market“, ir jų skaičius

/*SELECT
	Country,
    COUNT(CustomerID) NoCustomers
FROM customers
WHERE CompanyName LIKE '%Market%'
GROUP BY COUNTRY
ORDER BY NoCustomers;*/