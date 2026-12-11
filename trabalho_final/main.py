from sistema.materiais import (
    cadastrar_material,
    listar_materiais,
    atualizar_material,
    excluir_material
)

from sistema.pontos_coleta import (
    cadastrar_ponto,
    listar_pontos,
    atualizar_ponto,
    excluir_ponto
)


def menu():
    while True:
        print(" SISTEMA DE COLETA SELETIVA")

        print("\n--- GERENCIAMENTO DE MATERIAIS ---")
        print("1 - Cadastrar material")
        print("2 - Listar materiais")
        print("3 - Atualizar material")
        print("4 - Excluir material")

        print("\n--- GERENCIAMENTO DE PONTOS DE COLETA ---")
        print("5 - Cadastrar ponto de coleta")
        print("6 - Listar pontos de coleta")
        print("7 - Atualizar ponto de coleta")
        print("8 - Excluir ponto de coleta")

        print("\n0 - Sair")

        opcao = input("\nEscolha uma opção: ")

        if opcao == "1":
            cadastrar_material()

        elif opcao == "2":
            listar_materiais()

        elif opcao == "3":
            atualizar_material()

        elif opcao == "4":
            excluir_material()

        elif opcao == "5":
            cadastrar_ponto()

        elif opcao == "6":
            listar_pontos()

        elif opcao == "7":
            atualizar_ponto()

        elif opcao == "8":
            excluir_ponto()

        elif opcao == "0":
            print("\nEncerrando o sistema...")
            print("Obrigado por utilizar nosso sistema!")
            break

        else:
            print("\nOpção inválida! Tente novamente.")


if __name__ == "__main__":
    menu()