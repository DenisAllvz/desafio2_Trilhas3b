import 'dart:io';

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


print('''
----------------------------------------
PERGUNTA 01
----------------------------------------

Qual componente é responsável por executar
as instruções de um programa?

A) Memória RAM
B) Processador (CPU)
C) SSD
D) Fonte de alimentação
''');

stdout.write("Sua resposta:");
String? resposta = stdin.readLineSync()?.trim().toUpperCase();

if(resposta == "B"){
  
  print("Resposta correta!");
  pontos++;
}else{
  print("Resposta incorreta! A resposta correta é B) Processador (CPU)");
}

}
