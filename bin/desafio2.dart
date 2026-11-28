import 'dart:io';

import 'package:desafio2/perguntas.dart';

void main(List<String> arguments) {
  print('''
========================================
              CODE & TECH
========================================

Teste seus conhecimentos sobre computação!

Programação, hardware, software,
redes, segurança digital e tecnologia.

========================================
''');

  String nome = solicitarNome();

  print("Bem vindo, $nome!");

  String nivelEscolhido = selecionarDificuldade();

  List<Map<String, String>> perguntasFiltradas = perguntas
      .where((pergunta) => pergunta['nivel'] == nivelEscolhido)
      .toList();

  perguntasFiltradas.shuffle();

  List<Map<String, String>> perguntasDaPartida = perguntasFiltradas
      .take(5)
      .toList();

  if (perguntasDaPartida.isEmpty) {
    print('Nenhuma pergunta disponível para esse nível.');
    return;
  }

  int pontos = iniciarPartida(nome, nivelEscolhido, perguntasDaPartida);

  mostrarResultado(nome, pontos, perguntasDaPartida.length);
}

String solicitarNome() {
  stdout.write('Digite seu nome: ');
  String? nome = stdin.readLineSync();

  while (nome == null || nome.trim().isEmpty) {
    stdout.write('Nome inválido. Digite novamente: ');
    nome = stdin.readLineSync();
  }

  return nome.trim();
}

String selecionarDificuldade() {
  stdout.write('''
Selecione o nível de dificuldade:

1 - Fácil
2 - Médio
3 - Difícil

Digite o número: ''');

  String? escolha = stdin.readLineSync()?.trim();

  while (escolha == null || !['1', '2', '3'].contains(escolha)) {
    stdout.write('Opção inválida! Digite 1, 2 ou 3: ');
    escolha = stdin.readLineSync()?.trim();
  }

  String nivelEscolhido;

  switch (escolha) {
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

  return nivelEscolhido;
}

int iniciarPartida(
  String nome,
  String nivelEscolhido,
  List<Map<String, String>> perguntasDaPartida,
) {
  int pontos = 0;
  print('''
========================================
           PARTIDA INICIADA
========================================

Dificuldade: $nivelEscolhido
Quantidade de perguntas: ${perguntasDaPartida.length}

Boa sorte, $nome!
''');

  final alternativasValidas = ['A', 'B', 'C', 'D'];
  for (int i = 0; i < perguntasDaPartida.length; i++) {
    print('\nPERGUNTA ${i + 1}');

    print('\n${perguntasDaPartida[i]['enunciado']}\n');

    print('A) ${perguntasDaPartida[i]['A']}');
    print('B) ${perguntasDaPartida[i]['B']}');
    print('C) ${perguntasDaPartida[i]['C']}');
    print('D) ${perguntasDaPartida[i]['D']}');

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
      print(
        'A alternativa correta era ${perguntasDaPartida[i]['correta']}: ${perguntasDaPartida[i][letraCorreta]}',
      );
    }
  }
  return pontos;
}

void mostrarResultado(String nome, int pontos, int totalPerguntas) {
  double aproveitamento = (pontos / totalPerguntas) * 100;

  print('''
========================================
             RESULTADO FINAL
========================================

Jogador: $nome
Acertos: $pontos de $totalPerguntas
Aproveitamento: ${aproveitamento.toStringAsFixed(2)}%

''');

  if (aproveitamento >= 90) {
    print('Classificação: Mestre da Computação');
  } else if (aproveitamento >= 60) {
    print('Classificação: Técnico em TI');
  } else if (aproveitamento >= 40) {
    print('Classificação: Básico em TI');
  } else {
    print('Classificação: Iniciante');
  }
}
