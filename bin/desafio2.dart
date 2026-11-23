import 'dart:io';
import 'package:desafio2/perguntas.dart';

void main(List<String> arguments) {

int pontos = 0;



print('''
========================================
            HARDWARE MASTER
========================================

Teste seus conhecimentos sobre hardware
e arquitetura de computadores!


  ''');

stdout.write('Digite seu nome: ');
String? nome = stdin.readLineSync();
while (nome == null || nome.trim().isEmpty) {
    stdout.write("Nome inválido. Por favor, insira um nome válido:");
    nome = stdin.readLineSync();
}

print("Bem vindo $nome!");

for (int i = 0; i < perguntas.length; i++) {

  print('\nPERGUNTA ${i + 1}');

  print('\n${perguntas[i]['enunciado']}\n');

  print('A) ${perguntas[i]['A']}');
  print('B) ${perguntas[i]['B']}');
  print('C) ${perguntas[i]['C']}');
  print('D) ${perguntas[i]['D']}');

  List<String> alternativasValidas = ['A', 'B', 'C', 'D'];

  stdout.write("Sua resposta:");
  String? resposta = stdin.readLineSync()?.trim().toUpperCase();

  while (resposta == null || !alternativasValidas.contains(resposta)) {
  stdout.write('Alternativa inválida! Digite A, B, C ou D: ');
  resposta = stdin.readLineSync()?.trim().toUpperCase();
}

  if (resposta == perguntas[i]['correta']) {
  print('Resposta correta!');
  pontos++;
  } else {
  print('Resposta incorreta!');
  print('A alternativa correta era ${perguntas[i]['correta']}: ${perguntas[i]['B']}');
  }
}

print('Pontuação final: $pontos de ${perguntas.length}');


}
