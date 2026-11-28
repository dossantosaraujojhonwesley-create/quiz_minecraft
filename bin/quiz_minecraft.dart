import 'dart:io';

void main() {
  final perguntas = {
    '1': [
      {
        'pergunta': 'Qual e o personagem padrao do Minecraft?',
        'a': 'Alex',
        'b': 'Steve',
        'c': 'Herobrine',
        'd': 'Notch',
        'correta': 'B'
      },
      {
        'pergunta': 'Qual mob explode perto do jogador?',
        'a': 'Zumbi',
        'b': 'Esqueleto',
        'c': 'Creeper',
        'd': 'Aranha',
        'correta': 'C'
      },
      {
        'pergunta': 'Qual animal fornece leite?',
        'a': 'Vaca',
        'b': 'Porco',
        'c': 'Ovelha',
        'd': 'Galinha',
        'correta': 'A'
      },
      {
        'pergunta': 'Qual ferramenta e usada para minerar pedra?',
        'a': 'Espada',
        'b': 'Picareta',
        'c': 'Pa',
        'd': 'Enxada',
        'correta': 'B'
      },
      {
        'pergunta': 'Qual item ilumina o ambiente?',
        'a': 'Tocha',
        'b': 'Balde',
        'c': 'Baú',
        'd': 'Barco',
        'correta': 'A'
      },
    ],
    '2': [
      {
        'pergunta': 'Qual item e usado para domesticar lobos?',
        'a': 'Trigo',
        'b': 'Ossos',
        'c': 'Carne',
        'd': 'Diamante',
        'correta': 'B'
      },
      {
        'pergunta': 'Qual bloco e usado no portal do Nether?',
        'a': 'Madeira',
        'b': 'Pedra',
        'c': 'Obsidiana',
        'd': 'Ferro',
        'correta': 'C'
      },
      {
        'pergunta': 'Qual criatura protege as aldeias?',
        'a': 'Golem de ferro',
        'b': 'Creeper',
        'c': 'Enderman',
        'd': 'Aranha',
        'correta': 'A'
      },
      {
        'pergunta': 'Qual mineral e necessario para fabricar uma mesa de encantamentos?',
        'a': 'Carvao',
        'b': 'Diamante',
        'c': 'Cobre',
        'd': 'Esmeralda',
        'correta': 'B'
      },
      {
        'pergunta': 'Qual mob pode teleportar?',
        'a': 'Zumbi',
        'b': 'Enderman',
        'c': 'Porco',
        'd': 'Vaca',
        'correta': 'B'
      },
    ],
    '3': [
      {
        'pergunta': 'Qual dimensao abriga o Ender Dragon?',
        'a': 'Nether',
        'b': 'Overworld',
        'c': 'The End',
        'd': 'Deep Dark',
        'correta': 'C'
      },
      {
        'pergunta': 'Qual item e usado para localizar fortalezas do End?',
        'a': 'Olho do Ender',
        'b': 'Bussola',
        'c': 'Mapa',
        'd': 'Tridente',
        'correta': 'A'
      },
      {
        'pergunta': 'Qual mob aparece no Deep Dark?',
        'a': 'Ghast',
        'b': 'Warden',
        'c': 'Blaze',
        'd': 'Slime',
        'correta': 'B'
      },
      {
        'pergunta': 'Qual estrutura possui o portal para o End?',
        'a': 'Templo do deserto',
        'b': 'Mansao',
        'c': 'Fortaleza',
        'd': 'Monumento oceanico',
        'correta': 'C'
      },
      {
        'pergunta': 'Qual item e necessario para criar uma ancora de renascimento?',
        'a': 'Obsidiana chorona',
        'b': 'Pedra luminosa',
        'c': 'Diamante',
        'd': 'Quartzo',
        'correta': 'B'
      },
    ],
  };

  List<Map<String, String>> jogadores = [];

  print('================================');
  print('       QUIZ DE MINECRAFT');
  print('================================');

  bool proximoJogador = true;

  while (proximoJogador) {
    stdout.write('\nDigite o nome do jogador: ');
    String nome = stdin.readLineSync()?.trim() ?? '';

    while (nome.isEmpty) {
      stdout.write('Digite um nome valido: ');
      nome = stdin.readLineSync()?.trim() ?? '';
    }

    print('\nEscolha a dificuldade:');
    print('1 - Facil');
    print('2 - Medio');
    print('3 - Dificil');

    String nivel = '';

    while (!['1', '2', '3'].contains(nivel)) {
      stdout.write('Digite 1, 2 ou 3: ');
      nivel = stdin.readLineSync()?.trim() ?? '';

      if (!['1', '2', '3'].contains(nivel)) {
        print('Opcao invalida!');
      }
    }

    String nomeNivel = {
      '1': 'Facil',
      '2': 'Medio',
      '3': 'Dificil'
    }[nivel]!;

    int pontos = 0;
    int numero = 1;

    print('\nJogador: $nome');
    print('Dificuldade: $nomeNivel');
    print('\nComecando o quiz!');

    for (var pergunta in perguntas[nivel]!) {
      print('\nPergunta $numero: ${pergunta['pergunta']}');
      print('A) ${pergunta['a']}');
      print('B) ${pergunta['b']}');
      print('C) ${pergunta['c']}');
      print('D) ${pergunta['d']}');

      String resposta = '';

      while (!['A', 'B', 'C', 'D'].contains(resposta)) {
        stdout.write('Sua resposta: ');
        resposta =
            (stdin.readLineSync() ?? '').trim().toUpperCase();

        if (!['A', 'B', 'C', 'D'].contains(resposta)) {
          print('Digite apenas A, B, C ou D!');
        }
      }

      if (resposta == pergunta['correta']) {
        print('Parabens! Resposta correta!');
        pontos++;
      } else {
        print('Resposta incorreta!');
        print('Resposta correta: ${pergunta['correta']}');
      }

      numero++;
    }

    jogadores.add({
      'nome': nome,
      'nivel': nomeNivel,
      'pontos': pontos.toString()
    });

    print('\n$nome, voce fez $pontos de 5 pontos!');

    String opcao = '';

    while (!['S', 'N'].contains(opcao)) {
      stdout.write('\nProximo jogador? (S/N): ');
      opcao = (stdin.readLineSync() ?? '').trim().toUpperCase();

      if (!['S', 'N'].contains(opcao)) {
        print('Digite S para sim ou N para nao.');
      }
    }

    proximoJogador = opcao == 'S';
  }

  jogadores.sort((a, b) =>
      int.parse(b['pontos']!).compareTo(int.parse(a['pontos']!)));

  print('\n================================');
  print('       RESULTADO FINAL');
  print('================================');

  for (int i = 0; i < jogadores.length; i++) {
    print(
      '${i + 1} lugar: ${jogadores[i]['nome']}'
      ' | Nivel: ${jogadores[i]['nivel']}'
      ' | Pontos: ${jogadores[i]['pontos']}/5',
    );
  }

  print('\nObrigado por jogar!');
}