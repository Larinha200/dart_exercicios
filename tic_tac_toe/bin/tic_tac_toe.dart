import 'dart:io';

void main() {
  String palavra = "casa";

  List<String> exibicao = ["_", "_", "_", "_"];
  List<String> erradas = [];

  int tentativas = 5;

  print("Jogo da Forca");

  while (tentativas > 0) {
    print("\nPalavra: ${exibicao.join(" ")}");
    print("Tentativas: $tentativas");
    print("Erradas: ${erradas.join(", ")}");

    print("Digite uma letra:");
    String letra = stdin.readLineSync()!;

    bool achou = false;

    for (int i = 0; i < palavra.length; i++) {
      if (palavra[i] == letra) {
        exibicao[i] = letra;
        achou = true;
      }
    }

    if (achou == false) {
      erradas.add(letra);
      tentativas--;
      print("Errou!");
    } else {
      print("Acertou!");
    }

    // vitória
    if (!exibicao.contains("_")) {
      print("\nVocê venceu!");
      print("Palavra: ${exibicao.join("")}");
      break;
    }
  }

  // derrota
  if (tentativas == 0) {
    print("\nVocê perdeu!");
    print("A palavra era: $palavra");
  }
}