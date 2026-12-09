--Q1 Selecione, da tabela co2_emissions_pc, todos os países e anos cuja emissão seja igual a 0,2.
SELECT country, ref_year
FROM co2_emissions_pc
WHERE co2_pc = 0.2;

--Q2 Selecione, da tabela country, a classificação de quatro e oito regiões e das quatro categorias de renda do Banco Mundial para o Brasil.
SELECT four_regions, eight_regions, wb4income 
FROM country
WHERE country = 'Brazil';

--Q3 Selecione, da tabela country, o nome de todos os países com a classificação de renda do Banco Mundial em três níveis
SELECT country, wb3income
FROM country
WHERE wb3income = 'Middle income' AND country IN ('China', 'Indonesia', 'Malaysia');

--Q4 Selecione, da tabela gdp_pc, o PIB per capita dos países no ano de 2017. Indique qual o valor de Mônaco.
SELECT *
FROM gdp_pc
WHERE ref_year = 2017 AND country = 'Monaco';

--Q5 Selecione, da tabela life_expectancy, os países e anos de referência cuja expectativa de vida ao nascer era de 36.5 anos. Indique quais foram os anos em que os nascidos no Chile tinham esta expectativa de vida.
SELECT *
FROM life_expectancy
WHERE tot_years = 36.5 AND country = 'Chile';

--Q6 Utilizando a tabela petrobras e o campo Close para fazer a sua pesquisa, indique qual o preço de fechamento das ações da Petrobras no dia 8 de dezembro de 2022.
SELECT p.Date, p.Close
FROM petrobras p
WHERE p.Date = '2022-12-08';

--Q7 Utilizando a tabela gdp_pc, indique qual país tem PIB per capita menor do que 400 dólares.
SELECT DISTINCT country
FROM gdp_pc
WHERE gdp_pc <= 400;

--Q8  Utilizando a tabela life_expectancy, indique os dois países que têm projeção de expectativa de vida acima de 94 anos.
SELECT DISTINCT country
FROM life_expectancy
WHERE tot_years > 94;

--Q9 Selecione todas as linhas da tabela petrobras com o valor de Close diferente de Adj Close. Indique se este evento aconteceu no dia 16 de agosto de 2000.
SELECT *
FROM petrobras
WHERE Close != 'Adj Close' AND Date = '2020-08-16';