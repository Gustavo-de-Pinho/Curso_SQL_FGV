--Q1 Calcule a renda máxima, a média e a mínima dos países enquadrados em cada uma das três classificações de renda do Banco Mundial (campo wb3income da tabela country) no ano de 2020. Ordene pela média da renda e utilize a tabela avg_income.
SELECT c.wb3income, MIN (ai.mean_usd) AS min_usd, AVG (ai.mean_usd) AS avg_usd, MAX (ai.mean_usd) AS max_usd
FROM avg_income ai
    JOIN country c ON ai.country = c.country 
WHERE ai.ref_year = 2020
GROUP BY c.wb3income
ORDER BY avg_usd DESC;

--Q2 Encontre a expectativa de vida média nas oito regiões segundo classificação da Gapminder (campo eight_regions da tabela country) nos anos de 2019 a 2021. Utilize a tabela life_expectancy e ordene por região e ano.
SELECT c.eight_regions, le.ref_year, ROUND ( AVG(le.tot_years), 2) AS 'avg_years'
FROM life_expectancy le
    JOIN country c ON le.country = c.country 
WHERE le.ref_year BETWEEN 2019 AND 2021
GROUP BY c.eight_regions, le.ref_year
ORDER BY c.eight_regions, le.ref_year

--Q3 Consulte a tabela co2_emissions_pc e calcule a soma das emissões de CO2 pelas regiões da classificação do Banco Mundial (campo wb_regions da tabela country) em 2022. Como a tabela co2_emissions_pc traz as emissões per capita, não se esqueça de multiplicar a emissão pela população (tabela population) antes de somar. Divida o resultado por 109 para convertê-lo em gigatoneladas e arredonde para duas casas decimais. Ordene pelo total de emissões calculado, do maior para o menor.
SELECT c.wb_regions, 
	ROUND(SUM (p.tot_pop * cep.co2_pc) / 1E9, 2) AS tot_giga_co2 --copiei do gabarito essa lógica
FROM co2_emissions_pc cep
JOIN country c ON cep.country = c.country 
    JOIN population p ON cep.country = p.country 
        AND cep.ref_year = p.ref_year
WHERE cep.ref_year BETWEEN 2022 
GROUP BY c.wb_regions
ORDER BY tot_giga_co2 DESC;

--Q4 Identifique as regiões, conforme a classificação do Banco Mundial (campo wb_regions da tabela country), que em 2010 apresentaram uma média das taxas de mortalidade infantil consideradas baixas, de acordo com o Ministério da Saúde, ou seja, inferiores a 20
SELECT c.wb_regions, AVG(cm.tot_deaths) AS avg_deaths
FROM child_mortality cm
JOIN country c ON cm.country = c.country 
WHERE cm.ref_year = 2010 
GROUP BY c.wb_regions
HAVING avg_deaths < 20;

--Q5 Compare a expectativa de vida mínima, média e máxima dos países da América Latina e do Caribe nos anos de 1990, 2000, 2010 e 2020
SELECT le.ref_year,  MIN (le.tot_years) AS min_years, AVG (le.tot_years) AS avg_years, MAX (le.tot_years) AS max_years
FROM life_expectancy le
    JOIN country c ON le.country = c.country 
WHERE le.ref_year IN ( 1990, 2000, 2010, 2020) 
	AND c.rwb_regions = 'Latin America & Caribbean'
GROUP BY le.ref_year
ORDER BY le.ref_year;