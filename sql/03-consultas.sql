PRAGMA foreign_keys = ON;

-- Consulta 01: Quais veículos estão no estacionamento agora?
SELECT placa, data_hora_entrada FROM ESTADIA WHERE data_hora_saida IS NULL ORDER BY data_hora_entrada;

-- Consulta 02: Quais veículos cadastrados não têm cliente associado?
SELECT placa FROM VEICULO WHERE cod_cliente IS NULL ORDER BY placa;

-- Consulta 03: Quais mensalidades ainda não foram pagas?
SELECT cod_contrato, competencia, data_vencimento FROM MENSALIDADE WHERE data_pagamento IS NULL ORDER BY cod_contrato, competencia;

-- Consulta 04: Qual era a tarifa por hora vigente em 05/03/2024?
SELECT valor_hora FROM TARIFA WHERE data_inicio_vigencia <= '2024-03-05' AND (data_fim_vigencia IS NULL OR '2024-03-05' < data_fim_vigencia);

-- Consulta 05: Quantas estadias começaram em cada dia?
SELECT date(data_hora_entrada) AS dia, COUNT(*) AS quantidade FROM ESTADIA GROUP BY date(data_hora_entrada) ORDER BY dia;

-- Consulta 06: Quanto foi recebido em cada forma de pagamento?
SELECT forma_pagamento, ROUND(SUM(valor),2) AS total_recebido FROM PAGAMENTO GROUP BY forma_pagamento ORDER BY forma_pagamento;

-- Consulta 07: Quantas ocorrências houve de cada tipo?
SELECT tipo, COUNT(*) AS quantidade FROM OCORRENCIA GROUP BY tipo ORDER BY tipo;

-- Consulta 08: Qual a permanência média, em minutos, das estadias encerradas?
SELECT ROUND(AVG((julianday(data_hora_saida)-julianday(data_hora_entrada))*24*60),2) AS media_minutos FROM ESTADIA WHERE data_hora_saida IS NOT NULL;

-- Consulta 09: Para cada estadia, mostrar a placa, a marca e o modelo do veículo.
SELECT e.cod_estadia, e.placa, ma.nome AS marca, mo.nome AS modelo FROM ESTADIA e JOIN VEICULO v ON v.placa=e.placa JOIN modelo mo ON mo.cod_modelo=v.cod_modelo JOIN marca ma ON ma.cod_marca=mo.cod_marca ORDER BY e.cod_estadia;

-- Consulta 10: Listar contratos com nome do cliente, placa e modelo do veículo.
SELECT c.cod_contrato, cl.nome AS cliente, c.placa, mo.nome AS modelo, c.data_inicio, c.data_fim FROM CONTRATO c JOIN CLIENTE cl ON cl.cod_cliente=c.cod_cliente JOIN VEICULO v ON v.placa=c.placa JOIN modelo mo ON mo.cod_modelo=v.cod_modelo ORDER BY c.cod_contrato;

-- Consulta 11: Quantas estadias cada loja conveniada vinculou, incluindo as lojas sem nenhuma?
SELECT l.cod_loja, l.nome, COUNT(e.cod_estadia) AS quantidade_estadias FROM LOJA_CONVENIADA l LEFT JOIN ESTADIA e ON e.cod_loja=l.cod_loja GROUP BY l.cod_loja,l.nome ORDER BY l.cod_loja;

-- Consulta 12: Listar ocorrências com data e hora, tipo, placa e funcionário.
SELECT o.data_hora, o.tipo, e.placa, f.nome AS funcionario FROM OCORRENCIA o JOIN ESTADIA e ON e.cod_estadia=o.cod_estadia JOIN FUNCIONARIO f ON f.cod_funcionario=o.cod_funcionario ORDER BY o.data_hora;

-- Consulta 13: Quantas vagas estão livres agora?
SELECT es.capacidade_maxima-COUNT(e.cod_estadia) AS vagas_livres FROM ESTACIONAMENTO es LEFT JOIN ESTADIA e ON e.cod_estacionamento=es.cod_estacionamento AND e.data_hora_saida IS NULL GROUP BY es.cod_estacionamento,es.capacidade_maxima;

-- Consulta 14: Qual o valor devido em cada estadia rotativa encerrada?
SELECT e.cod_estadia,e.placa, t.valor_hora, CAST(((strftime('%s',e.data_hora_saida)-strftime('%s',e.data_hora_entrada)+3599)/3600) AS INTEGER) AS horas_cobradas, ROUND(t.valor_hora*CAST(((strftime('%s',e.data_hora_saida)-strftime('%s',e.data_hora_entrada)+3599)/3600) AS INTEGER),2) AS valor_devido FROM ESTADIA e JOIN TARIFA t ON t.cod_tarifa=e.cod_tarifa WHERE e.data_hora_saida IS NOT NULL AND NOT EXISTS (SELECT 1 FROM CONTRATO c WHERE c.placa=e.placa AND date(e.data_hora_entrada)>=c.data_inicio AND date(e.data_hora_entrada)<=COALESCE(c.data_fim,'9999-12-31')) ORDER BY e.cod_estadia;

-- Consulta 15: Classificar cada estadia como rotativa ou mensalista na data da entrada.
SELECT e.cod_estadia,e.placa,CASE WHEN EXISTS (SELECT 1 FROM CONTRATO c WHERE c.placa=e.placa AND date(e.data_hora_entrada)>=c.data_inicio AND date(e.data_hora_entrada)<=COALESCE(c.data_fim,'9999-12-31')) THEN 'mensalista' ELSE 'rotativa' END AS tipo_estadia FROM ESTADIA e ORDER BY e.cod_estadia;

-- Consulta 16: Auditoria: quais placas têm mais de uma estadia em aberto? (deve retornar vazio)
SELECT placa,COUNT(*) AS estadias_abertas FROM ESTADIA WHERE data_hora_saida IS NULL GROUP BY placa HAVING COUNT(*)>1 ORDER BY placa;

-- Consulta 17: Auditoria: quais contratos do mesmo veículo têm períodos sobrepostos? (deve retornar vazio)
SELECT c1.placa,c1.cod_contrato,c2.cod_contrato FROM CONTRATO c1 JOIN CONTRATO c2 ON c1.placa=c2.placa AND c1.cod_contrato<c2.cod_contrato AND c1.data_inicio<=COALESCE(c2.data_fim,'9999-12-31') AND c2.data_inicio<=COALESCE(c1.data_fim,'9999-12-31') ORDER BY c1.placa,c1.cod_contrato,c2.cod_contrato;

-- RESULTADOS DAS CONSULTAS COM OS DADOS DE TESTE
-- # Resultados das 17 consultas
-- 
-- Resultados gerados a partir do banco recriado com os scripts desta entrega.
-- 
-- ## Consulta 01
-- 
-- Linhas retornadas: 3
-- 
-- | placa | data_hora_entrada |
-- |---|---|
-- | SIM-0013 | 2026-11-29 09:00:00 |
-- | SIM-0014 | 2026-11-29 09:10:00 |
-- | SIM-0015 | 2026-11-29 09:20:00 |
-- 
-- ## Consulta 02
-- 
-- Linhas retornadas: 3
-- 
-- | placa |
-- |---|
-- | SIM-0013 |
-- | SIM-0014 |
-- | SIM-0015 |
-- 
-- ## Consulta 03
-- 
-- Linhas retornadas: 3
-- 
-- | cod_contrato | competencia | data_vencimento |
-- |---|---|---|
-- | 2 | 2024-04 | 2024-04-10 |
-- | 3 | 2024-03 | 2024-03-10 |
-- | 3 | 2024-04 | 2024-04-10 |
-- 
-- ## Consulta 04
-- 
-- Linhas retornadas: 1
-- 
-- | valor_hora |
-- |---|
-- | 10 |
-- 
-- ## Consulta 05
-- 
-- Linhas retornadas: 4
-- 
-- | dia | quantidade |
-- |---|---|
-- | 2024-03-05 | 11 |
-- | 2024-03-06 | 9 |
-- | 2024-03-07 | 7 |
-- | 2026-11-29 | 3 |
-- 
-- ## Consulta 06
-- 
-- Linhas retornadas: 4
-- 
-- | forma_pagamento | total_recebido |
-- |---|---|
-- | PIX | 112.0 |
-- | crédito | 130.0 |
-- | dinheiro | 170.0 |
-- | débito | 124.0 |
-- 
-- ## Consulta 07
-- 
-- Linhas retornadas: 4
-- 
-- | tipo | quantidade |
-- |---|---|
-- | Dano reportado | 1 |
-- | Dúvida | 1 |
-- | Limpeza | 1 |
-- | Objeto esquecido | 2 |
-- 
-- ## Consulta 08
-- 
-- Linhas retornadas: 1
-- 
-- | media_minutos |
-- |---|
-- | 97.04 |
-- 
-- ## Consulta 09
-- 
-- Linhas retornadas: 30
-- 
-- | cod_estadia | placa | marca | modelo |
-- |---|---|---|---|
-- | 1 | SIM-0002 | Volkswagen | Polo |
-- | 2 | SIM-0003 | Volkswagen | Virtus |
-- | 3 | SIM-0002 | Volkswagen | Polo |
-- | 4 | SIM-0003 | Volkswagen | Virtus |
-- | 5 | SIM-0002 | Volkswagen | Polo |
-- | 6 | SIM-0001 | Volkswagen | Gol |
-- | 7 | SIM-0004 | Volkswagen | T-Cross |
-- | 8 | SIM-0005 | Volkswagen | Nivus |
-- | 9 | SIM-0006 | Fiat | Uno |
-- | 10 | SIM-0007 | Fiat | Mobi |
-- | 11 | SIM-0008 | Fiat | Argo |
-- | 12 | SIM-0009 | Fiat | Cronos |
-- | 13 | SIM-0010 | Fiat | Pulse |
-- | 14 | SIM-0011 | Fiat | Fastback |
-- | 15 | SIM-0012 | Fiat | Strada |
-- | 16 | SIM-0013 | Fiat | Toro |
-- | 17 | SIM-0014 | Chevrolet | Onix |
-- | 18 | SIM-0015 | Chevrolet | Onix Plus |
-- | 19 | SIM-0001 | Volkswagen | Gol |
-- | 20 | SIM-0004 | Volkswagen | T-Cross |
-- | 21 | SIM-0005 | Volkswagen | Nivus |
-- | 22 | SIM-0006 | Fiat | Uno |
-- | 23 | SIM-0007 | Fiat | Mobi |
-- | 24 | SIM-0008 | Fiat | Argo |
-- | 25 | SIM-0009 | Fiat | Cronos |
-- | 26 | SIM-0010 | Fiat | Pulse |
-- | 27 | SIM-0011 | Fiat | Fastback |
-- | 28 | SIM-0013 | Fiat | Toro |
-- | 29 | SIM-0014 | Chevrolet | Onix |
-- | 30 | SIM-0015 | Chevrolet | Onix Plus |
-- 
-- ## Consulta 10
-- 
-- Linhas retornadas: 3
-- 
-- | cod_contrato | cliente | placa | modelo | data_inicio | data_fim |
-- |---|---|---|---|---|---|
-- | 1 | Mariana Oliveira Costa | SIM-0001 | Gol | 2024-01-01 | 2024-02-29 |
-- | 2 | Rafael Mendes Ferreira | SIM-0002 | Polo | 2024-02-01 | NULL |
-- | 3 | Camila Rodrigues Almeida | SIM-0003 | Virtus | 2024-01-15 | 2024-06-30 |
-- 
-- ## Consulta 11
-- 
-- Linhas retornadas: 3
-- 
-- | cod_loja | nome | quantidade_estadias |
-- |---|---|---|
-- | 1 | Loja Teste 01 | 11 |
-- | 2 | Loja Teste 02 | 6 |
-- | 3 | Loja Teste 03 | 0 |
-- 
-- ## Consulta 12
-- 
-- Linhas retornadas: 5
-- 
-- | data_hora | tipo | placa | funcionario |
-- |---|---|---|---|
-- | 2024-03-05 10:10:00 | Objeto esquecido | SIM-0001 | Ana Paula Carvalho |
-- | 2024-03-06 12:20:00 | Limpeza | SIM-0006 | Marcos Vinícius de Souza |
-- | 2024-03-06 15:40:00 | Dano reportado | SIM-0004 | Ana Paula Carvalho |
-- | 2024-03-07 13:30:00 | Objeto esquecido | SIM-0011 | Juliana Mendes Ribeiro |
-- | 2026-11-29 09:15:00 | Dúvida | SIM-0013 | Marcos Vinícius de Souza |
-- 
-- ## Consulta 13
-- 
-- Linhas retornadas: 1
-- 
-- | vagas_livres |
-- |---|
-- | 77 |
-- 
-- ## Consulta 14
-- 
-- Linhas retornadas: 22
-- 
-- | cod_estadia | placa | valor_hora | horas_cobradas | valor_devido |
-- |---|---|---|---|---|
-- | 6 | SIM-0001 | 10 | 3 | 30.0 |
-- | 7 | SIM-0004 | 12 | 2 | 24.0 |
-- | 8 | SIM-0005 | 12 | 1 | 12.0 |
-- | 9 | SIM-0006 | 10 | 3 | 30.0 |
-- | 10 | SIM-0007 | 12 | 2 | 24.0 |
-- | 11 | SIM-0008 | 12 | 1 | 12.0 |
-- | 12 | SIM-0009 | 10 | 3 | 30.0 |
-- | 13 | SIM-0010 | 12 | 2 | 24.0 |
-- | 14 | SIM-0011 | 12 | 4 | 48.0 |
-- | 15 | SIM-0012 | 10 | 1 | 10.0 |
-- | 16 | SIM-0013 | 12 | 2 | 24.0 |
-- | 17 | SIM-0014 | 12 | 2 | 24.0 |
-- | 18 | SIM-0015 | 10 | 2 | 20.0 |
-- | 19 | SIM-0001 | 12 | 3 | 36.0 |
-- | 20 | SIM-0004 | 12 | 2 | 24.0 |
-- | 21 | SIM-0005 | 10 | 1 | 10.0 |
-- | 22 | SIM-0006 | 12 | 3 | 36.0 |
-- | 23 | SIM-0007 | 12 | 1 | 12.0 |
-- | 24 | SIM-0008 | 10 | 4 | 40.0 |
-- | 25 | SIM-0009 | 12 | 2 | 24.0 |
-- | 26 | SIM-0010 | 12 | 1 | 12.0 |
-- | 27 | SIM-0011 | 10 | 3 | 30.0 |
-- 
-- ## Consulta 15
-- 
-- Linhas retornadas: 30
-- 
-- | cod_estadia | placa | tipo_estadia |
-- |---|---|---|
-- | 1 | SIM-0002 | mensalista |
-- | 2 | SIM-0003 | mensalista |
-- | 3 | SIM-0002 | mensalista |
-- | 4 | SIM-0003 | mensalista |
-- | 5 | SIM-0002 | mensalista |
-- | 6 | SIM-0001 | rotativa |
-- | 7 | SIM-0004 | rotativa |
-- | 8 | SIM-0005 | rotativa |
-- | 9 | SIM-0006 | rotativa |
-- | 10 | SIM-0007 | rotativa |
-- | 11 | SIM-0008 | rotativa |
-- | 12 | SIM-0009 | rotativa |
-- | 13 | SIM-0010 | rotativa |
-- | 14 | SIM-0011 | rotativa |
-- | 15 | SIM-0012 | rotativa |
-- | 16 | SIM-0013 | rotativa |
-- | 17 | SIM-0014 | rotativa |
-- | 18 | SIM-0015 | rotativa |
-- | 19 | SIM-0001 | rotativa |
-- | 20 | SIM-0004 | rotativa |
-- | 21 | SIM-0005 | rotativa |
-- | 22 | SIM-0006 | rotativa |
-- | 23 | SIM-0007 | rotativa |
-- | 24 | SIM-0008 | rotativa |
-- | 25 | SIM-0009 | rotativa |
-- | 26 | SIM-0010 | rotativa |
-- | 27 | SIM-0011 | rotativa |
-- | 28 | SIM-0013 | rotativa |
-- | 29 | SIM-0014 | rotativa |
-- | 30 | SIM-0015 | rotativa |
-- 
-- ## Consulta 16
-- 
-- Linhas retornadas: 0
-- 
-- *(nenhuma linha — resultado vazio esperado para auditoria)*
-- 
-- ## Consulta 17
-- 
-- Linhas retornadas: 0
-- 
-- *(nenhuma linha — resultado vazio esperado para auditoria)*
