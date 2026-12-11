import psycopg2

def conectar():
    try:
        conexao = psycopg2.connect(
            host="projetos.farroupilha.ifrs.edu.br",
            database="aluno23",
            user="aluno23",
            password="TmjgP15316113.@#",
            port="35015"
        )

        print("Conexão com PostgreSQL realizada!")
        return conexao

    except psycopg2.Error as erro:
        print("Erro ao conectar ao banco:", erro)
        return None