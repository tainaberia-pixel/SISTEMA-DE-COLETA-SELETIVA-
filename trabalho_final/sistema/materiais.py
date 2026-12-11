from sistema.conexao import conectar

def cadastrar_material():
    nome = input("Nome do material: ")
    descricao = input("Descrição: ")
    reciclavel = input("É reciclável? (True/False): ").strip().lower() == "true"
    decomposicao = input("Tempo de decomposição: ")

    conexao = conectar()

    if conexao:
        cursor = conexao.cursor()

        cursor.execute("""
            INSERT INTO trabalho_final.tipo_material
            (nome, descricao, reciclavel, decomposicao)
            VALUES (%s, %s, %s, %s)
        """, (nome, descricao, reciclavel, decomposicao))

        conexao.commit()
        cursor.close()
        conexao.close()

        print("Material cadastrado com sucesso!")
def listar_materiais():
    conexao = conectar()

    if conexao:
        cursor = conexao.cursor()

        cursor.execute("""
            SELECT id_material, nome, descricao, reciclavel, decomposicao
            FROM trabalho_final.tipo_material
            ORDER BY id_material
        """)

        materiais = cursor.fetchall()

        print("\n===== MATERIAIS CADASTRADOS =====")

        for material in materiais:
            print(f"""
ID: {material[0]}
Nome: {material[1]}
Descrição: {material[2]}
Reciclável: {material[3]}
Decomposição: {material[4]}
------------------------------
""")

        cursor.close()
        conexao.close()
def atualizar_material():
    listar_materiais()

    id_material = input("\nDigite o ID do material que deseja atualizar: ")
    nome = input("Novo nome: ")
    descricao = input("Nova descrição: ")
    reciclavel = input("É reciclável? (s/n): ").strip().lower() == "s"
    decomposicao = input("Novo tempo de decomposição: ")

    conexao = conectar()

    if conexao:
        cursor = conexao.cursor()

        cursor.execute("""
            UPDATE trabalho_final.tipo_material
            SET nome = %s,
                descricao = %s,
                reciclavel = %s,
                decomposicao = %s
            WHERE id_material = %s
        """, (nome, descricao, reciclavel, decomposicao, id_material))

        conexao.commit()

        if cursor.rowcount > 0:
            print("Material atualizado com sucesso!")
        else:
            print("Nenhum material encontrado com esse ID.")

        cursor.close()
        conexao.close()
def excluir_material():
    listar_materiais()

    id_material = input("\nDigite o ID do material que deseja excluir: ")

    conexao = conectar()

    if conexao:
        cursor = conexao.cursor()

        try:
            cursor.execute("""
                DELETE FROM trabalho_final.tipo_material
                WHERE id_material = %s
            """, (id_material,))

            conexao.commit()

            if cursor.rowcount > 0:
                print("Material excluído com sucesso!")
            else:
                print("Nenhum material encontrado com esse ID.")

        except psycopg2.Error as erro:
            conexao.rollback()
            print("Não foi possível excluir o material.")
            print("Ele pode estar vinculado a uma coleta.")

        finally:
            cursor.close()
            conexao.close()
