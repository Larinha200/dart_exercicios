import 'dart:io';

// CLASSE
class Tarefa {
  String titulo;
  String descricao;
  String urgencia;

  Tarefa(this.titulo, this.descricao, this.urgencia);
}

void main() {
  List<Tarefa> tarefas = [];

  while (true) {
    print("\n1-Incluir\n2-Listar\n3-Excluir\n0-Sair");
    int opcao = int.parse(stdin.readLineSync()!);

    if (opcao == 0) {
      print("Saindo");
      break;
    }

    // INCLUIR
    if (opcao == 1) {
      print("Titulo:");
      String titulo = stdin.readLineSync()!;

      print("Descricao:");
      String descricao = stdin.readLineSync()!;

      print("Urgencia:");
      String urgencia = stdin.readLineSync()!;

      tarefas.add(Tarefa(titulo, descricao, urgencia));
    }

    // LISTAR
    if (opcao == 2) {
      if (tarefas.length == 0) {
        print("Nenhuma tarefa");
      } else {
        for (int i = 0; i < tarefas.length; i++) {
          print("\n${i + 1} - titulo: ${tarefas[i].titulo}");
          print("Descriçao: ${tarefas[i].descricao}");
          print("Urgencia ${tarefas[i].urgencia}");
        }
      }
    }

    // EXCLUIR
    if (opcao == 3) {
      print("Digite o titulo:");
      String titulo = stdin.readLineSync()!;

      for (int i = 0; i < tarefas.length; i++) {
        if (tarefas[i].titulo == titulo) {
          tarefas.removeAt(i);
          print("Removido!");
          break;
        }else{
          print("Essa tarefa n existe");
        }
      }
    }
  }
}