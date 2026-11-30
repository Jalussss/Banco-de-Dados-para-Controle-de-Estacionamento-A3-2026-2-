# Sistema de Gerenciamento de Estacionamento — Projeto A3

Projeto de Modelagem de Software 2026/2. Banco SQLite para registrar veículos, clientes, funcionários, entradas e saídas, tarifas, pagamentos, contratos, mensalidades, lojas conveniadas e ocorrências.

Os nomes de clientes e funcionários são plausíveis, mas fictícios, criados para os dados de teste. Emails usam o domínio reservado `.invalid`; telefones e CNPJs são placeholders, não dados de pessoas ou empresas reais.

## Integrantes


- `Eduardo baptistella Gonçalves` — RA `824147595`
- `Gabriel Nogueira Azevedo ` - RA `823147082`
- `Henrico Magalhães `- RA `824133655`
- ` Lara Guedes Coelho` - RA `82419169` 
- `Sandro Souza de Oliveira` - RA `824127898`

## Conteúdo

- `sql/00-base-fornecida.sql`: base oficial imutável de marcas e modelos.
- `sql/01-schema.sql`: criação das tabelas do grupo.
- `sql/02-dados.sql`: carga de dados fictícios de teste.
- `sql/03-consultas.sql`: as 17 consultas do enunciado.
- `Estacionamento.db`: banco já criado e populado para conferência.
- `docs/`: modelos, esquema relacional, decisões, resultados e documentação física.

## Como reproduzir no DB Browser for SQLite

1. Crie um banco novo chamado `Estacionamento.db`.
2. Abra `sql/00-base-fornecida.sql` na aba **Executar SQL** e execute.
3. Execute `sql/01-schema.sql`.
4. Execute `sql/02-dados.sql`.
5. Execute `sql/03-consultas.sql` para ver as consultas. Os resultados registrados estão em `docs/resultados-consultas.md`.

Os scripts devem ser executados nessa ordem em um banco vazio. A base oficial cria 17 marcas e 77 modelos, e não deve ser alterada.

## Modelos

- Conceitual: [imagem com legenda](docs/01-conceitual/Modelo_conceitual_com_legenda.png), [arquivo editável brModelo](docs/01-conceitual/CONCEITUAL_1.brM) e [descrição da legenda](docs/01-conceitual/descricao.md).
- Lógico: [diagrama de tabelas e chaves](docs/02-logico/Modelo_logico_estacionamento.svg), [arquivo editável brModelo](docs/02-logico/A3_Estacionamento_Logico.brM3) e [esquema relacional](docs/02-logico/esquema-relacional.md).
- Físico: `sql/01-schema.sql` e documentação em `docs/03-fisico/modelo-fisico.md`.

## Ferramentas

brModelo, SQLite e DB Browser for SQLite.

## Licença

O código, a documentação e os dados de teste fictícios deste projeto são disponibilizados sob a licença MIT (`LICENSE`). A base oficial de marcas e modelos (`sql/00-base-fornecida.sql`) é material fornecido pelo professor e mantém seus créditos e termos próprios; não é relicenciada por este projeto.
