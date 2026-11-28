import 'package:quiz_do_cosmos/quiz_do_cosmos.dart';
import 'package:test/test.dart';

void main() {
  group('normalizarResposta', () {
    test('aceita maiúsculas e minúsculas', () {
      expect(normalizarResposta('A'), 'A');
      expect(normalizarResposta('a'), 'A');
      expect(normalizarResposta('d'), 'D');
    });

    test('ignora espaços, parênteses e sinais de pontuação', () {
      expect(normalizarResposta('  b  '), 'B');
      expect(normalizarResposta('c)'), 'C');
      expect(normalizarResposta('(D)'), 'D');
    });

    test('aceita números de 1 a 4 como atalho', () {
      expect(normalizarResposta('1'), 'A');
      expect(normalizarResposta('4'), 'D');
    });

    test('recusa entradas inválidas', () {
      expect(normalizarResposta(''), isNull);
      expect(normalizarResposta('   '), isNull);
      expect(normalizarResposta('E'), isNull);
      expect(normalizarResposta('5'), isNull);
      expect(normalizarResposta('banana'), isNull);
      expect(normalizarResposta('alternativa a'), isNull);
      expect(normalizarResposta(null), isNull);
    });
  });

  group('banco de perguntas', () {
    test('cada nível tem pelo menos 5 perguntas', () {
      expect(perguntasDoNivel(nivelFacil).length, greaterThanOrEqualTo(5));
      expect(perguntasDoNivel(nivelMedio).length, greaterThanOrEqualTo(5));
      expect(perguntasDoNivel(nivelDificil).length, greaterThanOrEqualTo(5));
    });

    test('toda pergunta tem 4 alternativas e uma letra correta válida', () {
      for (final p in bancoDePerguntas) {
        expect(p.alternativas.length, 4);
        expect(letras.contains(p.correta), isTrue);
        expect(p.textoCorreto, isNotEmpty);
      }
    });

    test('o sorteio não repete perguntas', () {
      final sorteadas = sortearPerguntas(bancoDePerguntas, 5);
      expect(sorteadas.length, 5);
      expect(sorteadas.toSet().length, 5);
    });
  });
}
