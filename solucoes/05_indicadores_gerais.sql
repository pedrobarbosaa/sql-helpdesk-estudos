/* =====================================================================
   Exercício 05 — Indicadores gerais do help desk
   Enunciado: exercicios/README.md (Exercício 05)
   Status   : [ ] em andamento   [ ] revisado   [x] concluído
   ===================================================================== */

USE HelpDeskTI;
GO

/* RACIOCÍNIO
  A diretoria pediu um painel com números consolidados do ano. Nada de listas: só os totais.
*/

-- ---------------------------------------------------------------------
-- Item a) Em **uma única consulta** sobre a tabela de chamados, retorne:
/*	a) total de chamados; 
	b) quantos já têm data de fechamento; 
	c) quantos receberam avaliação; 
	d) a nota média de satisfação, **com 2 casas decimais**; 
	e) a data do primeiro e do último chamado aberto. */

	SELECT COUNT(*) AS TotalChamados, 
		   COUNT(dataFechamento) AS ChamadosFechados, 
		   COUNT(AvaliacaoNota) AS TotalAvaliacao, 
		  CAST(AVG(CONVERT(DECIMAL(4, 2), AvaliacaoNota)) AS DECIMAL(4, 2)) AS MediaNota,
		   MIN(DataAbertura) AS PrimeiroChamado, 
		   MAX(DataAbertura) AS UltimoChamado
	FROM dbo.Chamados;
-- ---------------------------------------------------------------------



-- ---------------------------------------------------------------------
-- Item f) valor total do patrimônio, equipamento mais caro, mais barato e valor médio.
SELECT SUM(ValorAquisicao)AS ValorTotalPatrimonio, 
	   MAX(ValorAquisicao) AS EquipamentoMaisCaro,
	   MIN(ValorAquisicao) AS EquipamentoMaisBarato,
	   CAST(AVG(ValorAquisicao) AS DECIMAL(8, 2)) AS ValorMedioEquipamento
FROM dbo.Equipamentos;
-- ---------------------------------------------------------------------



-- ---------------------------------------------------------------------
-- Item g) total de minutos trabalhados e o equivalente em **horas** (com casas decimais).
SELECT SUM(MinutosGastos) AS MinutosTrabalhados,
       SUM(CAST(MinutosGastos / 60.0 AS DECIMAL(4, 2))) AS EquivalenteHoras
FROM dbo.Interacoes;
-- ---------------------------------------------------------------------



/* INTERPRETAÇÃO DOS RESULTADOS
   - Tenho apanhado nas conversões, esqueco que o sql executa de dentro para fora, 
   então englobar função dentro de outra função acaba me confundindo

   O QUE APRENDI / DÚVIDAS
   - Englobar funções e transformar tipos de dados
   - tive ajuda do claude para entender o item D que tem 3 funções, 
   já havia entendido a ordem de execução, mas errei em não repetir o AS DECIMAL no final
*/
