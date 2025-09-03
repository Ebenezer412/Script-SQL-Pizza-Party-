-- =====================================================
-- SQL Party – Agregações e Filtragem
-- Engenheiro Vortex
-- Data: 03/09/2025
-- =====================================================

-- ===========================
-- 1️⃣ Criar tabela de pedidos
-- ===========================
CREATE TABLE IF NOT EXISTS pedidos (
    pedido_id INT PRIMARY KEY,
    convidado VARCHAR(50),
    recheio VARCHAR(50),
    fatias INT,
    preco DECIMAL(6,2)
);

-- ===========================
-- 2️⃣ Inserir dados fictícios
-- ===========================
INSERT INTO pedidos (pedido_id, convidado, recheio, fatias, preco)
VALUES
(1, 'João', 'Calabresa', 3, 15.00),
(2, 'Maria', 'Margherita', 2, 12.50),
(3, 'Pedro', 'Calabresa', 4, 20.00),
(4, 'Ana', 'Frango', 3, 18.00),
(5, 'Luís', 'Margherita', 1, 6.25),
(6, 'Carla', 'Calabresa', 5, 25.00),
(7, 'Rita', 'Frango', 2, 12.00),
(8, 'Bruno', 'Margherita', 3, 18.75),
(9, 'Paula', 'Calabresa', NULL, NULL); -- exemplo de NULL

-- ===========================
-- 3️⃣ Contar número de pedidos
-- ===========================
SELECT COUNT(*) AS total_pedidos
FROM pedidos;

-- ===========================
-- 4️⃣ Somar total de fatias e preço
-- ===========================
SELECT 
    SUM(fatias) AS total_fatias,
    SUM(preco) AS total_gasto
FROM pedidos;

-- ===========================
-- 5️⃣ Média de fatias por pedido
-- ===========================
SELECT AVG(fatias) AS media_fatias
FROM pedidos;

-- ===========================
-- 6️⃣ Fatias mínima e máxima
-- ===========================
SELECT MIN(fatias) AS menor_fatia,
       MAX(fatias) AS maior_fatia
FROM pedidos;

-- ===========================
-- 7️⃣ Agrupar pedidos por recheio
-- ===========================
SELECT recheio,
       COUNT(*) AS total_pedidos,
       SUM(fatias) AS total_fatias,
       AVG(fatias) AS media_fatias
FROM pedidos
GROUP BY recheio;

-- ===========================
-- 8️⃣ Filtrar grupos com mais de 2 pedidos
-- ===========================
SELECT recheio,
       COUNT(*) AS total_pedidos,
       SUM(fatias) AS total_fatias
FROM pedidos
GROUP BY recheio
HAVING COUNT(*) > 2;

-- ===========================
-- 9️⃣ Ordenar recheios mais populares
-- ===========================
SELECT recheio,
       SUM(fatias) AS total_fatias
FROM pedidos
GROUP BY recheio
ORDER BY total_fatias DESC;

-- ===========================
-- 10️⃣ Trabalhando com NULL
-- ===========================
-- Contar pedidos sem informação de fatias
SELECT COUNT(*) AS pedidos_sem_fatias
FROM pedidos
WHERE fatias IS NULL;

-- Contar pedidos com informação de fatias
SELECT COUNT(*) AS pedidos_com_fatias
FROM pedidos
WHERE fatias IS NOT NULL;
