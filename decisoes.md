# Decisões de modelagem

- `data_fim` de tarifa é tratado como limite exclusivo; a tarifa vale desde `data_inicio_vigencia` até antes da próxima data final. Isso evita duas tarifas simultâneas no limite da troca.
- `data_fim` de contrato é inclusiva no calendário. A consulta de mensalista compara a data da entrada com início e fim do contrato.
- `ESTADIA.cod_tarifa` é nulo para mensalistas; para rotativas guarda a tarifa vigente na entrada, preservando o valor histórico mesmo quando as tarifas mudam.
- `cod_loja` é opcional na estadia; cada estadia admite no máximo uma loja. A loja não gera desconto, conforme o enunciado.
- A unicidade do pagamento por estadia é garantida com `UNIQUE(cod_estadia)`. A regra de uma única forma de pagamento também é validada no campo `forma_pagamento`.
- As regras RN05 (mais de uma estadia aberta por placa) e RN14 (contratos sobrepostos) são auditadas pelas consultas 16 e 17; não bloqueamos esses casos com triggers para permitir que as consultas detectem violações. Os dados entregues não têm violações.
- Emails e CNPJs têm `UNIQUE` quando informados; podem ficar nulos se desconhecidos.
- Todos os dados pessoais e placas de teste são fictícios; emails usam o domínio reservado `.invalid`.
- Os registros abertos usam a data ilustrativa do conjunto de teste. A consulta 1/13 considera a situação representada pelos dados, não a hora real em que o arquivo for aberto.
