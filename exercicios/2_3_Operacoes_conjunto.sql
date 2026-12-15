--Q1 Em uma única consulta, traga os dados de tempo na escola de homens e mulheres nos BRICS (Brazil, Russia, India, China e South Africa) no ano de 2000. Use as tabelas men_years_at_school e woman_years_at_school.

SELECT myas.country, 'male' as gender, myas.mean_years 
FROM men_years_at_school myas
WHERE myas.ref_year = 2000
AND myas.country IN ('Brazil', 'Russia', 'India', 'China', 'South Africa')
UNION
SELECT wyas.country, 'female' as gender, wyas.mean_years 
FROM women_years_at_school wyas
WHERE wyas.ref_year = 2000
AND wyas.country IN ('Brazil', 'Russia', 'India', 'China', 'South Africa');

--Q2 Indique quais são os países presentes na tabela child_mortality que NÃO estão na tabela fertility.

SELECT DISTINCT cm.country 
FROM child_mortality cm
EXCEPT
SELECT DISTINCT f.country 
FROM fertility f;

-- Q3 Indique se há algum país na tabela population que NÃO existe na tabela country.

SELECT DISTINCT p.country 
FROM population p 
EXCEPT 
SELECT DISTINCT c.country 
FROM country c

-- Q4 Utilizando as tabelas co2_emissions_pc e men_years_at_school, verifique se há diferenças na combinação de país e ano para o Brasil a partir de 2000 (inclusive).

SELECT cep.country, cep.ref_year
FROM co2_emissions_pc cep
WHERE cep.country = 'Brazil'
	AND cep.ref_year> 2000	
EXCEPT
SELECT myas.country, myas.ref_year
FROM men_years_at_school myas
WHERE myas.country = 'Brazil'
	AND myas.ref_year> 2000;

-- Q5 Em relação a questão anterior, verifique agora se há semelhanças.

SELECT cep.country, cep.ref_year
FROM co2_emissions_pc cep
WHERE cep.country = 'Brazil'
	AND cep.ref_year> 2000	
INTERSECT
SELECT myas.country, myas.ref_year
FROM men_years_at_school myas
WHERE myas.country = 'Brazil'
	AND myas.ref_year> 2000;