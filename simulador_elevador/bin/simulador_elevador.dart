import 'dart:io';
import 'dart:async';

void main() async {
  int andar = 1;

  while (true) {
    print("\nEstamos no andar $andar");
    print("Digite: \n1-Subir \n2-Descer \n3-verificar o andar \n0-Sair");

    int opcao = int.parse(stdin.readLineSync()!);

    if (opcao == 0) {
      print("Obrigada por usar meu software");
      break;
    }

    if (opcao == 3) {
      print("Andar atual: $andar");
      continue;
    }

    print("Qual andar vc deseja ir?");
    int an = int.parse(stdin.readLineSync()!);

    if (opcao == 1) {
      for (int i = andar + 1; i <= an; i++) {
        print("Subindo: $i");
        await Future.delayed(Duration(seconds: 1));
      }
    }

    if (opcao == 2) {
      for (int i = andar - 1; i >= an; i--) {
        print("Descendo: $i");
        await Future.delayed(Duration(seconds: 1));
      }
    }

    andar = an;
  }
}