-- AULA 20/10/2026

-- BANCO DE DADOS II - MISSOES SQL
-- Base didatica com uma unica tabela, sem necessidade de JOIN
-- Compatibilidade: MySQL 8.0+

CREATE DATABASE IF NOT EXISTS bd_missoes_loja;
USE bd_missoes_loja;

DROP TABLE IF EXISTS produtos;

CREATE TABLE produtos (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL
);

-- Os dados contemplam produtos sem estoque, estoques criticos,
-- quantidades nao divisiveis por 4 e 6, precos decimais e categorias
-- com diferentes volumes e valores de estoque.
INSERT INTO produtos (nome, categoria, preco, estoque) VALUES
('Notebook Pro 15', 'Eletronicos', 4299.90, 2),
('Smartphone Max', 'Eletronicos', 2199.99, 8),
('Tablet 10', 'Eletronicos', 899.50, 0),
('Monitor 27', 'Eletronicos', 1299.90, 15),
('Smart TV 43', 'Eletronicos', 1899.00, 23),
('Caixa de Som Bluetooth', 'Eletronicos', 149.99, 45),
('Mouse Gamer', 'Perifericos', 89.90, 0),
('Teclado Mecanico', 'Perifericos', 259.90, 4),
('Webcam Full HD', 'Perifericos', 179.50, 7),
('Headset USB', 'Perifericos', 129.99, 12),
('Mousepad XL', 'Perifericos', 49.90, 25),
('Hub USB-C', 'Perifericos', 119.90, 36),
('Cabo HDMI', 'Acessorios', 29.90, 80),
('Cabo USB-C', 'Acessorios', 24.50, 60),
('Carregador Rapido', 'Acessorios', 99.90, 40),
('Suporte de Celular', 'Acessorios', 39.90, 22),
('Adaptador USB', 'Acessorios', 19.99, 18),
('Power Bank', 'Acessorios', 199.90, 13),
('Cadeira Ergonomica', 'Moveis', 899.90, 3),
('Mesa de Escritorio', 'Moveis', 649.99, 5),
('Estante Compacta', 'Moveis', 329.50, 0),
('Gaveteiro', 'Moveis', 249.90, 10),
('Controle Sem Fio', 'Games', 299.90, 1),
('Jogo de Corrida', 'Games', 199.90, 4),
('Console Portatil', 'Games', 1599.90, 8),
('Headset Gamer', 'Games', 399.99, 12),
('Caderno Universitario', 'Papelaria', 29.90, 0),
('Caneta Kit 10', 'Papelaria', 18.50, 2),
('Agenda Executiva', 'Papelaria', 59.90, 4),
('Organizador de Mesa', 'Papelaria', 79.99, 6);

-- Conferencia inicial (nao e gabarito das missoes)
SELECT * FROM produtos ORDER BY id_produto;
SELECT COUNT(*) AS total_produtos FROM produtos;
-- Missão 1 — Arredondamentos com FLOOR
-- 1.Liste o nome e o preço de cada produto, acrescentando uma coluna que apresente o preço arredondado para baixo.
select nome, preco, floor(preco) 
as preco_baixo 
from produtos 
order by preco_baixo asc;
-- 2.Cada caixa comporta 6 unidades de um mesmo produto. Mostre o nome, o estoque e quantas caixas completas podem ser preenchidas com a quantidade disponível.
select nome, categoria, estoque,
floor(estoque/6) as caixa_completa 
from produtos 
order by caixa_completa asc;
-- 3.A loja pretende organizar os produtos em kits com 4 unidades do mesmo produto. Apresente quantos kits completos podem ser montados para cada produto.
select nome, categoria, estoque,
floor(estoque/4) as kits
from produtos;
-- 4.Calcule o preço médio dos produtos de cada categoria. Mostre a média original e seu valor arredondado para baixo.
select categoria, 
avg(preco) as media_original, 
floor(avg(preco)) as media_arredondada  
from produtos
group by categoria;
-- Missão 2 — Arredondamentos com CEILING
-- 5.Liste o nome e o preço de cada produto, acrescentando uma coluna que apresente o preço arredondado para cima.
select nome, categoria, preco, 
ceiling(preco) as preco_arredondado 
from produtos;
-- 6.Para transportar todo o estoque, cada caixa comporta 6 unidades de um mesmo produto. Mostre quantas caixas 
-- serão necessárias para cada produto, incluindo uma eventual caixa incompleta.
select nome, categoria, estoque,
ceiling(estoque/6) as caixa_completa 
from produtos 
order by caixa_completa desc;
-- 7.A empresa precisa comprar 25 unidades de cada produto, mas o fornecedor vende somente pacotes com 8 unidades. 
-- Calcule quantos pacotes devem ser comprados por produto para atingir ou ultrapassar essa quantidade.
select nome, categoria, estoque,
ceiling((25 - estoque)/8) as caixa_25
from produtos
order by falta asc;

-- 8.Apresente o nome, o preço original, o preço arredondado para baixo e o preço arredondado para cima. Acrescente a 
-- diferença entre os dois valores arredondados.
select nome, categoria, estoque, preco,
floor(preco) as preco_baixo,
ceiling(preco) - floor(preco) as preco_alto
from produtos;
-- Missão 3 — Filtros de grupos com HAVING
-- 9.Mostre as categorias que possuem mais de 3 produtos cadastrados. Apresente a categoria e a quantidade de produtos.
select nome, categoria, estoque,
ceiling(estoque >= 3) as kits
from produtos;
-- 10.Mostre as categorias cuja soma das unidades em estoque seja superior a 50.
select categoria,sum(estoque) 
as total_estoque
from produtos
group by categoria
having sum(estoque) > 50;

-- 11.Apresente as categorias cujo preço médio seja maior que R$ 100,00.
select categoria,
avg(preco) as media
from produtos
group by categoria
having avg(preco) > 100;

-- 12.Considere somente os produtos com estoque maior que zero. Entre eles, mostre as categorias cujo valor total 
-- do estoque ultrapasse R$ 5.000,00. Apresente a categoria e o valor calculado.
select categoria,
sum(preco * estoque) as valor_total_estoque
from produtos
where estoque > 0
group by categoria
HAVING SUM(preco * estoque) > 5000
ORDER BY valor_total_estoque DESC;
-- Missão 4 — Classificações com CASE
-- 13.Liste o nome e o estoque de cada produto, acrescentando uma classificação:
select nome, estoque,
case 
when estoque = 0 then 'Fora de estoque'
when estoque > 0 then 'Disponível'
end as classificacao
from produtos;
-- 14.Classifique os produtos conforme a quantidade disponível:
select nome, estoque, 
case 
when estoque = 0 then 'Esgotado'
when estoque between 1 and 5 then 'Estoque crítico'
when estoque between 6 and 20 then 'Estoque moderado'
when estoque >20 then 'Estoque adquado'
end as classificacao
from produtos;
-- 15.Liste o nome e o preço dos produtos, classificando-os nas seguintes faixas:
select nome, preco,
case
when preco < 100 then 'Econômico'
when preco between 100 and 500 then 'Intermediário'
when preco > 500 then 'Premium'
end as classificacao
from produtos;
-- 16.A loja deseja manter pelo menos 20 unidades de cada produto. Mostre o nome, o estoque atual e a quantidade que precisa ser comprada. 
-- Produtos que já atingiram essa quantidade devem apresentar zero na coluna de reposição.
select nome, estoque,
case 
when estoque < 20 then 20 - estoque 
else 0 
end as quantidade_de_compra
from produtos;

-- Desafio final — Relatório de reposição
select categoria,
    COUNT(*) AS quantidade_produtos,
    SUM(estoque) AS total_unidades,
    AVG(preco) AS preco_medio,
    CEILING(AVG(preco)) AS preco_medio_arredondado,
    SUM(preco * estoque) AS valor_total_estoque,

    CASE
        WHEN SUM(estoque) < 20 THEN 'Reposição urgente'
        WHEN SUM(estoque) BETWEEN 20 AND 50 THEN 'Atenção'
        WHEN SUM(estoque) > 50 THEN 'Estoque confortável'
    END AS classificacao_estoque

FROM produtos
GROUP BY categoria
HAVING COUNT(*) >= 2
ORDER BY total_unidades ASC;

-- Com base nos dados cadastrados, a categoria Papelaria deve receber prioridade de reposição, 
-- pois possui apenas 12 unidades em estoque. Em seguida, a categoria Móveis também merece atenção, 
-- com 18 unidades disponíveis. Ambas foram classificadas como Reposição urgente, pois possuem menos 
-- de 20 unidades. A empresa deve priorizar a compra de produtos dessas categorias para evitar a falta de mercadorias.