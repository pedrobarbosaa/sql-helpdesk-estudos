/* =====================================================================
   Exercício 06 — Agrupando para enxergar padrões
   Enunciado: exercicios/README.md (Exercício 06)
   Status   : [ ] em andamento   [ ] revisado   [X] concluído
   ===================================================================== */

USE HelpDeskTI;
GO

/* **Contexto**
O coordenador quer entender **onde** está a demanda para redistribuir a equipe.
*/

-- ---------------------------------------------------------------------
-- Item a) Quantidade de chamados **por status**, do maior para o menor.

SELECT COUNT(ChamadoID) AS QuantidadeChamados, Status 
FROM dbo.Chamados 
GROUP BY Status ORDER BY QuantidadeChamados DESC;
-- ---------------------------------------------------------------------



-- ---------------------------------------------------------------------
-- Item b) Quantidade de chamados **por prioridade**.
SELECT COUNT(ChamadoID) AS QuantidadeChamados, Prioridade
FROM dbo.Chamados 
GROUP BY Prioridade ORDER BY CASE Prioridade
        WHEN 'Crítica' THEN 1
        WHEN 'Alta'    THEN 2
        WHEN 'Média'   THEN 3
        WHEN 'Baixa'   THEN 4
    END ASC;
-- ---------------------------------------------------------------------



-- ---------------------------------------------------------------------
-- Item c) Quantidade de chamados abertos **por mês** de 2026, em ordem cronológica.
SELECT YEAR(DataAbertura) AS ano,
	   MONTH(DataAbertura) AS mes,
	   COUNT(*) AS TotalChamados
FROM dbo.Chamados
WHERE DataAbertura >= '2026-01-01' AND DataAbertura <= '2026-12-31'
GROUP BY YEAR(DataAbertura), MONTH(DataAbertura)
ORDER BY ano, mes;
-- ---------------------------------------------------------------------



-- ---------------------------------------------------------------------
-- Item d) Categorias (pelo código) com **12 ou mais** chamados.
SELECT CategoriaID AS Categoria, 
	   COUNT(ChamadoID) AS QuantidadeChamados
FROM dbo.Chamados
GROUP BY CategoriaID
HAVING COUNT(ChamadoID) >= 12;
-- ---------------------------------------------------------------------



-- ---------------------------------------------------------------------
/* Item e) Tipos de equipamento cujo **valor médio** é superior a R$ 2.000,00, 
mostrando também a quantidade de itens de cada tipo. */
SELECT Tipo, 
	COUNT(Tipo) AS Quantidade, 
	CAST(AVG(ValorAquisicao) AS DECIMAL(6,2)) AS ValorMedio
FROM dbo.Equipamentos
GROUP BY Tipo
HAVING AVG(ValorAquisicao) > 2000 
ORDER BY ValorMedio;
-- ---------------------------------------------------------------------



/* INTERPRETAÇÃO DOS RESULTADOS
   - No item C encontrei a função MONTH e YEAR que extraem a data que preciso na consulta
   usei como referencia https://www.w3schools.com/sql/func_mysql_month.asp

   O QUE APRENDI / DÚVIDAS
   - Não lembrava que posso usar funções de agregação no HAVING e 
	entendi a diferença do where e do having e quando usar cada um para filtros por isso não usei where no item D
*/
