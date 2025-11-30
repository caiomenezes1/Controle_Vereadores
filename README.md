# Projeto de Banco de Dados -- Controle de Presenças de Vereadores

Este repositório contém um conjunto de scripts SQL desenvolvidos para
criar, estruturar e manipular um banco de dados PostgreSQL voltado ao
registro de sessões legislativas, vereadores e seus respectivos
registros de presença e ausência.

## Objetivo do Projeto

O banco de dados foi criado para atender a um cenário fictício de uma
câmara municipal, permitindo:

-   **Cadastro de vereadores**
-   **Registro de sessões realizadas**
-   **Controle das presenças e ausências de cada vereador**
-   **Cálculo de histórico com número de faltas e percentual por
    vereador**

O foco do projeto é demonstrar habilidades práticas em modelagem
relacional, criação de tabelas, relacionamentos, povoamento inicial de
dados e execução de consultas SQL obrigatórias segundo os requisitos da
atividade.

## Sobre o Banco de Dados

A modelagem contempla quatro entidades principais:

-   **Vereadores**\
-   **Sessões**\
-   **Presenças**\
-   **Histórico de Presenças**

Cada tabela foi criada seguindo boas práticas, definindo chaves
primárias, estrangeiras, tipos adequados e relacionamentos consistentes.

## Como Executar o Projeto

1.  Instale o PostgreSQL e o pgAdmin4.
2.  Execute os scripts na ordem:
    1.  `Create database presenca_vereadores.sql`
    2.  `Create table Presenca.sql`
    3.  'Create table PresencaHistorico.sql'
    4.  'Create table Sessao.sql'
    5.  'Create table Vereadores.sql'
    6.  'Script_insert.sql'
    7.  'Relatorios.sql'
    8.  'Script_delete.sql' -- caso queira testar o delete mas apenas ao concluir todo o processamento do projeto
3.  Certifique-se de selecionar o banco correto antes de executar os
    arquivos.

## Finalidade Educacional

Este projeto foi criado com fins acadêmicos, como parte de uma atividade
de avaliação prática envolvendo criação e manipulação de banco de dados
SQL.

Sinta-se à vontade para copiar, reutilizar ou adaptar conforme
necessário.
