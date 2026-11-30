# Modelo lógico — esquema relacional

- ESTACIONAMENTO(**cod_estacionamento**, nome, endereco, capacidade_maxima)
- FUNCIONARIO(**cod_funcionario**, nome)
- CLIENTE(**cod_cliente**, nome, telefone, email)
- MARCA(**cod_marca**, nome) — base fornecida
- MODELO(**cod_modelo**, nome, carroceria, cod_marca → MARCA) — base fornecida
- VEICULO(**placa**, cod_modelo → MODELO, cod_cliente → CLIENTE opcional)
- TARIFA(**cod_tarifa**, valor_hora, data_inicio_vigencia, data_fim_vigencia)
- LOJA_CONVENIADA(**cod_loja**, nome, CNPJ, telefone)
- CONTRATO(**cod_contrato**, cod_cliente → CLIENTE, placa → VEICULO, data_inicio, data_fim, valor_mensal)
- ESTADIA(**cod_estadia**, placa → VEICULO, cod_estacionamento → ESTACIONAMENTO, cod_funcionario → FUNCIONARIO, cod_tarifa → TARIFA opcional, cod_loja → LOJA_CONVENIADA opcional, data_hora_entrada, data_hora_saida)
- PAGAMENTO(**cod_pagamento**, cod_estadia → ESTADIA UNIQUE, cod_funcionario → FUNCIONARIO, valor, forma_pagamento, data_hora_pagamento)
- MENSALIDADE(**cod_contrato** → CONTRATO, **competencia**, data_vencimento, data_pagamento), PK(**cod_contrato**, **competencia**)
- OCORRENCIA(**cod_ocorrencia**, cod_estadia → ESTADIA, cod_funcionario → FUNCIONARIO, data_hora, tipo, descricao)

.
