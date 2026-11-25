import 'dart:io';
import 'package:desafio2/perguntas.dart';

void main(List<String> arguments) {

int pontos = 0;

print('''
========================================
              CODE & TECH
========================================

Teste seus conhecimentos sobre computação!

Programação, hardware, software,
redes, segurança digital e tecnologia.

========================================
''');

stdout.write('Digite seu nome: ');
String? nome = stdin.readLineSync();
while (nome == null || nome.trim().isEmpty) {
    stdout.write("Nome inválido. Por favor, insira um nome válido:");
    nome = stdin.readLineSync();
}

print("Bem vindo $nome!");

stdout.write('Selecione o nível de dificuldade\n1 - Fácil \n2 - Médio \n3 - Difícil: \n(digite o número): ');
String? nivelDificuldade = stdin.readLineSync()?.trim();

while (nivelDificuldade == null || !['1', '2', '3'].contains(nivelDificuldade)) {
    stdout.write('Nível de dificuldade inválido. Por favor, selecione 1, 2 ou 3: ');
    nivelDificuldade = stdin.readLineSync()?.trim();
}

String nivelEscolhido;

switch (nivelDificuldade) {
  case '1':
    nivelEscolhido = 'facil';
    break;

  case '2':
    nivelEscolhido = 'medio';
    break;

  case '3':
    nivelEscolhido = 'dificil';
    break;

  default:
    nivelEscolhido = 'facil';
}


List<Map<String, String>> perguntasFiltradas =
    perguntas.where((pergunta) => pergunta['nivel'] == nivelEscolhido).toList();

perguntasFiltradas.shuffle();

List<Map<String, String>> perguntasDaPartida =
    perguntasFiltradas.take(5).toList();

if (perguntasDaPartida.isEmpty) {
  print('Nenhuma pergunta disponível para esse nível.');
  return;
}

print('''
========================================
           PARTIDA INICIADA
========================================

Dificuldade: $nivelEscolhido
Quantidade de perguntas: ${perguntasDaPartida.length}

Boa sorte, $nome!
''');

for (int i = 0; i < perguntasDaPartida.length; i++) {

  print('\nPERGUNTA ${i + 1}');

  print('\n${perguntasDaPartida[i]['enunciado']}\n');

  print('A) ${perguntasDaPartida[i]['A']}');
  print('B) ${perguntasDaPartida[i]['B']}');
  print('C) ${perguntasDaPartida[i]['C']}');
  print('D) ${perguntasDaPartida[i]['D']}');

  List<String> alternativasValidas = ['A', 'B', 'C', 'D'];

  stdout.write("Sua resposta:");
  String? resposta = stdin.readLineSync()?.trim().toUpperCase();

  while (resposta == null || !alternativasValidas.contains(resposta)) {
  stdout.write('Alternativa inválida! Digite A, B, C ou D: ');
  resposta = stdin.readLineSync()?.trim().toUpperCase();
}

  if (resposta == perguntasDaPartida[i]['correta']) {
  print('Resposta correta!');
  pontos++;
  } else {
  print('Resposta incorreta!');
  String letraCorreta = perguntasDaPartida[i]['correta']!;
  print('A alternativa correta era ${perguntasDaPartida[i]['correta']}: ${perguntasDaPartida[i][letraCorreta]}');
  }
}

print('Pontuação final: $pontos de ${perguntasDaPartida.length}');

double aproveitamento = (pontos / perguntasDaPartida.length) * 100;

print('''
========================================
             RESULTADO FINAL
========================================

Jogador: $nome
Acertos: $pontos de ${perguntasDaPartida.length}
Aproveitamento: ${aproveitamento.toStringAsFixed(2)}%
''');

if (aproveitamento >= 90) {
  stdout.write('Mestre da computação');
} else if (aproveitamento >= 60) {
  stdout.write('Técnico em TI');
} else if (aproveitamento >= 40) {
  stdout.write('Básico em TI');
} else {
  stdout.write('Iniciante');
}
}
