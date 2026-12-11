from sistema.conexao import conectar
import psycopg2

def cadastrar_ponto():
    print("\nCADASTRAR PONTO DE COLETA")

    nome = input("Nome do ponto: ")
    endereco = input("Endereço: ")
    tipo = input("Tipo do ponto: ")
    bairro_id = input("ID do bairro: ")

    conexao = conectar()

    if conexao:
        cursor = conexao.cursor()

        try:
            cursor.execute("""
                INSERT INTO trabalho_final.ponto_coleta
                (nome, endereco, tipo, bairro_id)
                VALUES (%s, %s, %s, %s)
            """, (nome, endereco, tipo, bairro_id))

            conexao.commit()
            print("Ponto de coleta cadastrado com sucesso!")

        except psycopg2.Error as erro:
            conexao.rollback()
            print("Erro ao cadastrar ponto:", erro)

        finally:
            cursor.close()
            conexao.close()
def listar_pontos():
    conexao = conectar()

    if conexao:
        cursor = conexao.cursor()

        cursor.execute("""
            SELECT p.id_ponto, p.nome, p.endereco, p.tipo, b.nome
            FROM trabalho_final.ponto_coleta p
            INNER JOIN trabalho_final.bairro b
                ON p.bairro_id = b.id_bairro
            ORDER BY p.id_ponto
        """)

        pontos = cursor.fetchall()

        print("\n===== PONTOS DE COLETA =====")

        for ponto in pontos:
            print(f"""
ID: {ponto[0]}
Nome: {ponto[1]}
Endereço: {ponto[2]}
Tipo: {ponto[3]}
Bairro: {ponto[4]}
------------------------------
""")

        cursor.close()
        conexao.close()
def atualizar_ponto():
    listar_pontos()

    id_ponto = input("\nDigite o ID do ponto que deseja atualizar: ")
    nome = input("Novo nome: ")
    endereco = input("Novo endereço: ")
    tipo = input("Novo tipo: ")
    bairro_id = input("Novo ID do bairro: ")

    conexao = conectar()

    if conexao:
        cursor = conexao.cursor()

        try:
            cursor.execute("""
                UPDATE trabalho_final.ponto_coleta
                SET nome = %s,
                    endereco = %s,
                    tipo = %s,
                    bairro_id = %s
                WHERE id_ponto = %s
            """, (nome, endereco, tipo, bairro_id, id_ponto))

            conexao.commit()

            if cursor.rowcount > 0:
                print("Ponto atualizado com sucesso!")
            else:
                print("Nenhum ponto encontrado com esse ID.")

        except psycopg2.Error as erro:
            conexao.rollback()
            print("Erro ao atualizar ponto:", erro)

        finally:
            cursor.close()
            conexao.close()
def excluir_ponto():
    listar_pontos()

    id_ponto = input("\nDigite o ID do ponto que deseja excluir: ")

    conexao = conectar()

    if conexao:
        cursor = conexao.cursor()

        try:
            cursor.execute("""
                DELETE FROM trabalho_final.ponto_coleta
                WHERE id_ponto = %s
            """, (id_ponto,))

            conexao.commit()

            if cursor.rowcount > 0:
                print("Ponto de coleta excluído com sucesso!")
            else:
                print("Nenhum ponto encontrado com esse ID.")

        except psycopg2.Error as erro:
            conexao.rollback()
            print("Não foi possível excluir o ponto.")
            print("Ele pode estar vinculado a uma coleta.")

        finally:
            cursor.close()
            conexao.close()