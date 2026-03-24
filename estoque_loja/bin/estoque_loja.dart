import 'dart:io';

// CLASSE
class Produto {
  String nome;
  int quantidade;
  double preco;

  Produto(this.nome, this.quantidade, this.preco);
}

void main() {
  List<Produto> lista = [];

  int opcao = -1;

  while (opcao != 0) {
    print("\n1-Cadastrar \n2-Listar \n3-Excluir \n4-Quantidade \n0-Sair");
    opcao = int.parse(stdin.readLineSync()!);

    // CADASTRAR
    if (opcao == 1) {
      print("Nome:");
      String nome = stdin.readLineSync()!;

      print("Quantidade:");
      int qtd = int.parse(stdin.readLineSync()!);

      print("Preço:");
      double preco = double.parse(stdin.readLineSync()!);

      lista.add(Produto(nome, qtd, preco));

      print("Cadastrado!");
    }

    // LISTAR
    if (opcao == 2) {
      if (lista.length == 0) {
        print("Vazio");
      } else {
        for (Produto p in lista) {
          print("\nNome: ${p.nome}");
          print("Qtd: ${p.quantidade}");
          print("Preço: ${p.preco}");
        }
      }
    }

    // EXCLUIR
    if (opcao == 3) {
      print("Nome do produto:");
      String nome = stdin.readLineSync()!;

      for (Produto p in lista) {
        if (p.nome == nome) {
          lista.remove(p);
          print("Removido!");
          break;
        }
      }
    }

    // QUANTIDADE
    if (opcao == 4) {
      print("Nome do produto:");
      String nome = stdin.readLineSync()!;

      for (Produto p in lista) {
        if (p.nome == nome) {
          print("1-Adicionar  2-Remover");
          int tipo = int.parse(stdin.readLineSync()!);

          print("Quantidade:");
          int qtd = int.parse(stdin.readLineSync()!);

          if (tipo == 1) {
            p.quantidade = p.quantidade + qtd;
          }

          if (tipo == 2) {
            p.quantidade = p.quantidade - qtd;
          }

          print("Atualizado!");
          break;
        }
      }
    }
  }
}