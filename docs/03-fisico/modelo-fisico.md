# Modelo físico SQLite

O schema tem as 13 tabelas do modelo lógico. A base do professor cria `marca` e `modelo`; `01-schema.sql` cria as outras 11 na ordem das dependências.

## Integridade e domínios

- Chaves primárias em todas as tabelas do grupo; chaves estrangeiras em todos os relacionamentos.
- Campos obrigatórios marcados com `NOT NULL`.
- `CHECK`: capacidade positiva; tarifa/contrato/pagamento positivos; datas finais posteriores às iniciais; saída posterior à entrada; forma de pagamento restrita aos quatro meios exigidos; competência no formato `AAAA-MM`.
- `UNIQUE`: email do cliente, CNPJ de loja e um pagamento por estadia. A base fornecida também mantém os `UNIQUE` definidos para marca e modelo.
- `DEFAULT`: data/hora de entrada usa horário local do SQLite quando não é informada.
- `PRAGMA foreign_keys = ON` abre os scripts de schema e dados.

A rotina de taxa usa `cod_tarifa` gravada na estadia rotativa para manter a referência histórica da tarifa. Os valores monetários usam `NUMERIC` no SQLite.
