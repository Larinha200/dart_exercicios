import 'dart:io';

void main() {
  List<List<String>> t = [
    [" ", " ", " "],
    [" ", " ", " "],
    [" ", " ", " "]
  ];

  String jogador = "X";

  while (true) {
    // mostrar tabuleiro
    print("");
    for (int i = 0; i < 3; i++) {
      print(" ${t[i][0]} | ${t[i][1]} | ${t[i][2]} ");
      if (i < 2) {
        print("-----------");
      }
    }

    print("\nJogador $jogador");

    print("Linha (0-2):");
    int linha = int.parse(stdin.readLineSync()!);

    print("Coluna (0-2):");
    int coluna = int.parse(stdin.readLineSync()!);

    // verificar se está ocupado
    if (t[linha][coluna] != " ") {
      print("Já ocupado!");
      continue;
    }

    // jogar
    t[linha][coluna] = jogador;

    // verificar vitória (linhas)
    for (int i = 0; i < 3; i++) {
      if (t[i][0] == jogador &&
          t[i][1] == jogador &&
          t[i][2] == jogador) {
        print("Jogador $jogador venceu!");
        return;
      }
    }

    // colunas
    for (int i = 0; i < 3; i++) {
      if (t[0][i] == jogador &&
          t[1][i] == jogador &&
          t[2][i] == jogador) {
        print("Jogador $jogador venceu!");
        return;
      }
    }

    // diagonais
    if (t[0][0] == jogador &&
        t[1][1] == jogador &&
        t[2][2] == jogador) {
      print("Jogador $jogador venceu!");
      return;
    }

    if (t[0][2] == jogador &&
        t[1][1] == jogador &&
        t[2][0] == jogador) {
      print("Jogador $jogador venceu!");
      return;
    }

    // empate
    bool cheio = true;

    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        if (t[i][j] == " ") {
          cheio = false;
        }
      }
    }

    if (cheio == true) {
      print("Empate!");
      return;
    }

    // trocar jogador
    if (jogador == "X") {
      jogador = "O";
    } else {
      jogador = "X";
    }
  }
}