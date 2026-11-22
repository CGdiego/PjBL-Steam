# PlayDex - Banco de Dados Relacional

Projeto desenvolvido pelo **Balacobaco Team** para a disciplina de Arquitetura de Banco de Dados (2026/2), contemplando modelagem conceitual/lógica normalizada até a 3FN, implementação física em MySQL, consultas analíticas, visões gerenciais, controle de acesso, transações e otimização de índices.

## Estrutura do Repositório

| Arquivo | Etapa | Descrição |
| :--- | :---: | :--- |
| `PlayDex_Schema.sql` | RA1 / RA2 | Criação do schema `playdex` e das 16 tabelas com chaves primárias, estrangeiras (incluindo FK composta) e restrições `UNIQUE`. |
| `PlayDex_Dados.sql` | RA2 | Carga inicial de dados (população) das entidades principais, associativas e de fatos históricos. |
| `PlayDex_Consultas.sql` | RA2 | Consultas com `JOIN`, `GROUP BY`/`HAVING`, `Subqueries`, `VIEW`s, `UPDATE`s/`DELETE` e os 10 relatórios gerenciais (`P01` a `P10`). |
| `PlayDex_Seguranca_Transacoes.sql` | RA3 | Criação de perfis de acesso (`DCL`), simulação de `REVOKE`, transações com `COMMIT`/`ROLLBACK` (`TCL`), análise de `EXPLAIN` com índices e rotinas de backup. |

## Ordem de Execução

1. Execute `PlayDex_Schema.sql` para criar o banco de dados e suas 16 tabelas.
2. Execute `PlayDex_Dados.sql` para popular as tabelas mantendo a integridade referencial.
3. Execute `PlayDex_Consultas.sql` para criar as `VIEW`s e validar as consultas operacionais e analíticas.
4. Execute `PlayDex_Seguranca_Transacoes.sql` para configurar usuários, testar transações e aplicar a otimização de índice.

## Equipe

* **Diego Soares**
* **Gustavo Gomes**
* **Lucas Ikeda**
