Sistema de Coleta Seletiva

1. Sobre o projeto

O Sistema de Coleta Seletiva é um projeto desenvolvido como parte do trabalho final da disciplina de banco de dados.

O objetivo é organizar e gerenciar informações relacionadas à coleta seletiva, permitindo o cadastro, a consulta, a atualização e a exclusão de dados.

O sistema utiliza Python integrado a um banco de dados PostgreSQL.

2. Tecnologias utilizadas

- Python 3
- PostgreSQL
- SQL
- Psycopg2
- Visual Studio Code

3. Funcionalidades

O sistema possui operações CRUD (Create, Read, Update e Delete) para duas tabelas principais:

Gerenciamento de materiais

- Cadastrar materiais.
- Listar materiais.
- Atualizar informações dos materiais.
- Excluir materiais.

Gerenciamento de pontos de coleta

- Cadastrar pontos de coleta.
- Listar pontos de coleta.
- Atualizar informações dos pontos.
- Excluir pontos.

4. Estrutura do banco de dados

O banco de dados possui oito tabelas:

- BAIRRO
- CIDADÃO
- PONTO_COLETA
- TIPO_MATERIAL
- EMPRESA_DESTINO
- VEICULO
- COLETA
- ITEM_COLETA

As tabelas estão relacionadas por meio de chaves primárias e estrangeiras.

5. Organização do projeto

Sistema_Coleta_Seletiva/
│
├── database/
│ ├── 1_criacao_tabelas.sql
│ └── 2_insercao_dados.sql
│
├── sistema/
│ ├── conexao.py
│ ├── materiais.py
│ └── pontos_coleta.py
│
├── main.py
├── requirements.txt
└── README.md

6. Como executar o projeto

Pré-requisitos

- Python instalado.
- PostgreSQL configurado.
- Banco de dados criado e populado com os arquivos SQL.

Instalação da biblioteca

No terminal do VS Code, execute:

python -m pip install -r requirements.txt

Configuração da conexão

Configure os dados de acesso ao PostgreSQL no arquivo "sistema/conexao.py".

Execução

No terminal, execute:

python main.py

O menu principal será exibido, permitindo acessar as funcionalidades do sistema.

7. Objetivo acadêmico

O projeto tem como finalidade aplicar os conhecimentos de modelagem de banco de dados, linguagem SQL, criação de tabelas, relacionamentos, integridade referencial e desenvolvimento de uma aplicação Python integrada ao PostgreSQL.