# SQL Party – Agregações e Filtragem de Dados

## Autor
Engenheiro Vortex

## Data
03/09/2025

## Objetivo
Este projeto demonstra o uso de **funções de agregação** e **cláusulas de agrupamento e filtragem** em SQL, utilizando o exemplo divertido de uma pizzaria. O script aborda:

- COUNT, SUM, AVG, MIN, MAX
- GROUP BY
- HAVING
- ORDER BY
- Trabalhando com valores NULL

## Estrutura do Script

1. **Criar tabela de pedidos**  
   - Cria a tabela `pedidos` com colunas: `pedido_id`, `convidado`, `recheio`, `fatias`, `preco`.

2. **Inserir dados fictícios**  
   - Insere registros de convidados com diferentes tipos de pizza, quantidade de fatias e preço.  
   - Inclui valores `NULL` para demonstrar tratamento de ausência de dados.

3. **Contar pedidos**  
   - Usa `COUNT(*)` para contar o número total de pedidos.

4. **Somar fatias e preço total**  
   - Usa `SUM()` para calcular o total de fatias e o gasto total.

5. **Calcular média de fatias por pedido**  
   - Usa `AVG()` para obter a média de fatias por pedido.

6. **Encontrar fatias mínima e máxima**  
   - Usa `MIN()` e `MAX()` para identificar os extremos.

7. **Agrupar pedidos por recheio**  
   - Usa `GROUP BY` para agrupar pedidos por tipo de pizza.  
   - Calcula contagem, soma e média de fatias por grupo.

8. **Filtrar grupos com mais de 2 pedidos**  
   - Usa `HAVING` para exibir apenas os recheios com mais de 2 pedidos.

9. **Ordenar recheios mais populares**  
   - Usa `ORDER BY` para ordenar os resultados por total de fatias (decrescente).

10. **Trabalhando com NULL**  
    - Demonstra como contar pedidos sem fatias (`IS NULL`) e com fatias (`IS NOT NULL`).

## Como Executar

1. Abra seu gerenciador de banco de dados SQL (MySQL, PostgreSQL, SQL Server, etc.).
2. Crie um novo banco de dados ou use um existente.
3. Copie e execute o script SQL `pizza_party.sql`.
4. Execute as consultas passo a passo para observar os resultados.
5. Analise as funções de agregação, agrupamentos, filtros e ordenações.

## Observações

- `COUNT(*)` conta linhas, mesmo com valores NULL.  
- `SUM()` e `AVG()` ignoram valores NULL.  
- Sempre use `GROUP BY` antes de aplicar `HAVING`.  
- `ORDER BY` ajuda a organizar os resultados de maneira lógica ou por popularidade.  

---

Divirta-se explorando suas habilidades SQL e analisando os dados da Pizza Party! 🎉🍕

