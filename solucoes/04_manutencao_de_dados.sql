/* =====================================================================
   Exercício 04 — Manutenção de dados com segurança
   Enunciado: exercicios/README.md (Exercício 04)
   Status   : [ ] em andamento   [ ] revisado   [x] concluído
   ===================================================================== */

USE HelpDeskTI;
GO

/* Contexto
O Paulo Sérgio Tavares foi contratado hoje (24/11/2026) como *Analista de Auditoria* 
no departamento **Auditoria Interna**, o único departamento que ainda não tem colaboradores. 
Você vai registrar a chegada dele no sistema e o primeiro chamado que ele abriu.
*/

BEGIN TRANSACTION;

-- ---------------------------------------------------------------------
/* Passo 1 Cadastre o colaborador (e-mail: `paulo.tavares@aurora.example`) **sem informar** 
a coluna `Ativo`. Confira que o valor padrão foi aplicado. */
INSERT INTO dbo.Colaboradores (
	nome, 
	Email, 
	Cargo, 
	DepartamentoID, 
	DataAdmissao)
VALUES ('Paulo Sérgio Tavares', 'paulo.tavares@aurora.example', 'Analista de Auditoria', 9, '2026-11-24');

SELECT * FROM dbo.Colaboradores WHERE Nome = 'Paulo Sérgio Tavares';
-- ---------------------------------------------------------------------




-- ---------------------------------------------------------------------
/* Passo 2 Registre um chamado aberto por ele: título *"Instalação do Power BI Desktop"*, 
categoria *Software*. **Não informe** prioridade, status nem data de abertura. 
Observe quais valores o banco preencheu sozinho. */ 
INSERT INTO dbo.Chamados (Titulo, Descricao, CategoriaID, ColaboradorID) 
VALUES('Instalação do Power BI Desktop', 'Solicito instacalçao da ferramenta Power BI no meu Desktop', 2, 36);

SELECT * FROM dbo.Chamados WHERE ColaboradorID = 36;
-- ---------------------------------------------------------------------



-- ---------------------------------------------------------------------
-- Passo 3 Atribua o chamado à técnica **Aline Cordeiro Viana** e mude o status para *Em andamento*.
UPDATE dbo.Chamados 
SET TecnicoID = 7,
Status = 'Em andamento'
WHERE ChamadoID = 97;

SELECT * FROM dbo.Chamados 
WHERE ChamadoID = 97;
-- ---------------------------------------------------------------------



-- ---------------------------------------------------------------------
-- Passo 4 Registre uma interação da Aline nesse chamado: *"Contato com o usuário para levantamento do problema."*, 15 minutos.
INSERT INTO dbo.Interacoes (TecnicoID, ChamadoID, Descricao, MinutosGastos)
VALUES(7, 97, 'Contato com o usuário para levantamento do problema.', 15);

SELECT * FROM dbo.Interacoes WHERE ChamadoID = 97;
-- ---------------------------------------------------------------------



-- ---------------------------------------------------------------------
-- Passo 5 Entregue a ele um dos **notebooks em estoque** (sem responsável): o de menor número de patrimônio.
UPDATE dbo.Chamados 
SET EquipamentoID = 52
WHERE ChamadoID = 97;

SELECT EquipamentoID, Patrimonio, Tipo, ColaboradorID 
FROM dbo.Equipamentos 
WHERE Tipo = 'Notebook' ORDER BY Patrimonio ASC;
-- ---------------------------------------------------------------------



-- ---------------------------------------------------------------------
-- Passo 6 A interação foi registrada por engano: **exclua-a**.

DELETE FROM dbo.Interacoes WHERE InteracaoID = 225; 

SELECT * FROM dbo.Interacoes WHERE InteracaoID = 225;
-- ---------------------------------------------------------------------



-- ---------------------------------------------------------------------
/* Passo 7 Tente cadastrar um chamado com prioridade *"Urgente"* e depois tente excluir o 
colaborador de ID 1. Leia as mensagens de erro e identifique qual restrição bloqueou cada operação. */

INSERT INTO dbo.Chamados(Prioridade)
VALUES('Urgente');

DELETE dbo.Colaboradores WHERE ColaboradorID = 1

/* O INSERT NÃO É POSSÍVEL POIS PRECISAMOS ASSOCIAR UM COLABORADOR AO CHAMADO
O DELETE NÃO É POSSÍVEL REALIZAR POIS O COLABORADOR ESTÁ ASSOCIADO A UM EQUIPAMENTO DA EMPRESA */
-- ---------------------------------------------------------------------



-- ---------------------------------------------------------------------
-- Passo 8 
COMMIT TRANSACTION
-- ---------------------------------------------------------------------



-- COMMIT TRANSACTION;   ou   ROLLBACK TRANSACTION;

/* INTERPRETAÇÃO DOS RESULTADOS
   

   O QUE APRENDI / DÚVIDAS
   - Precisei pesquisar para entender pq minhas consultas em outra aba só ficavam carregando
   - Como usei o begin transaction e não commitei as informações ainda não foram inseridas no banco
   - ai entramos no isolamentos de transações que só entra para o banco após o commit das alterações
   - usar o begin, commit e rollback cotribui para evitar erros no banco
*/
