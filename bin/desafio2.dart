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

print('\n${perguntas[0]['enunciado']}\n');

print('A) ${perguntas[0]['A']}');
print('B) ${perguntas[0]['B']}');
print('C) ${perguntas[0]['C']}');
print('D) ${perguntas[0]['D']}');


stdout.write("Sua resposta:");
String? resposta = stdin.readLineSync()?.trim().toUpperCase();

if (resposta == perguntas[0]['correta']) {
  print('Resposta correta!');
  pontos++;
} else {
  print('Resposta incorreta!');
  print('A alternativa correta era ${perguntas[0]['correta']}.');
}

}
