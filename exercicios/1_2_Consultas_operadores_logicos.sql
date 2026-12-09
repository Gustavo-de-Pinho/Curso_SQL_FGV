--Q1 Indique se há linhas com valores nulos no campo gdp_pc na tabela gdp_pc.
SELECT *
FROM gdp_pc gd
WHERE gd.gdp_pc IS NULL;

--Q2 Na tabela child_mortality, indique se há linhas com valores nulos no campo tot_deaths.
SELECT *
FROM child_mortality cm 
WHERE cm.tot_deaths IS NULL;

--Q3 Segundo o Ministério da Saúde, as taxas de mortalidade infantil (TMI) são classificadas em altas (50 ou mais), médias (20-49) e baixas (menos de 20). Utilizando a tabela child_mortality e o campo tot_deaths, encontre todos os países que alcançaram taxas de mortalidade baixas com uma variação de 5%, ou seja, com valor de 20±5%. Indique em que ano o Brasil atingiu essa TMI.
SELECT *
FROM child_mortality cm 
WHERE cm.tot_deaths BETWEEN 15 AND 25;

--Q4 Utilizando a tabela life_expectancy e o campo tot_years, indique qual a expectativa de vida do brasileiro nos anos de 2019 a 2023. Liste os valores, observe o que ocorreu e comente as prováveis causas.
SELECT *
FROM life_expectancy le  
WHERE le.ref_year BETWEEN 2019 AND 2023 AND le.country = 'Brazil';

--Q5 Utilizando a tabela population, selecione os países cuja população ultrapassou 200 milhões de habitantes em 2023. Use notação científica para representar a população na consulta e indique a população de cada país selecionado nos resultados.
SELECT *
FROM population p  
WHERE p.tot_pop > 200000000 
	AND p.ref_year = 2023;

--Q6 Utilizando a tabela co2_emissions_pc, indique as emissões de CO2 no Brasil, na China e nos Estados Unidos, de 2019 a 2021. Compartilhe as suas observações sobre a pesquisa.
SELECT * 
FROM co2_emissions_pc cep
WHERE cep.country IN ('Brazil', 'China', 'USA')
	AND cep.ref_year BETWEEN 2019 AND 2021;

--Q7 Utilizando a tabela country e o operador IN, selecione os países europeus de renda média baixa. Use a classificação Gapminder de 8 regiões geográficas (campo eight_regions com valor europe_east e europe_west), para verificar os países, e a classificação de 4 faixas de renda do Banco Mundial (campo wb4income com o valor Lower middle income), para verificar a renda. 
SELECT *
FROM country c 
WHERE c.eight_regions IN ('europe_east', 'europe_west')
	AND c.wb4income = 'Lower middle income';

--Q8 Utilizando a tabela country, selecione os países do continente asiático segundo a classificação de oito regiões (coluna eight_regions). Além da coluna country, traga as colunas eight_regions e wb_regions para comparação.
SELECT c.country, c.eight_regions, c.wb_regions 
FROM country c 
WHERE c.eight_regions LIKE '%asia%';

--Q9 Pesquise os países das Américas, segundo a classificação do Banco Mundial (coluna wb_regions), utilizando o operador LIKE.
SELECT c.country, c.eight_regions, c.wb_regions 
FROM country c 
WHERE c.wb_regions LIKE '%America%';