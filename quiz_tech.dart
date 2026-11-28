// Modelo que representa uma pergunta do quiz.
//
// Cada pergunta guarda o enunciado, as quatro alternativas (A, B, C e D),
// a letra da alternativa correta, o nível de dificuldade e uma curiosidade
// exibida depois da resposta do jogador.

/// Níveis de dificuldade aceitos pelo jogo.
const String nivelFacil = 'facil';
const String nivelMedio = 'medio';
const String nivelDificil = 'dificil';

/// Letras válidas para as alternativas.
const List<String> letras = ['A', 'B', 'C', 'D'];

class Pergunta {
  /// Texto da pergunta.
  final String enunciado;

  /// As quatro alternativas, na ordem A, B, C e D.
  final List<String> alternativas;

  /// Letra da alternativa correta: 'A', 'B', 'C' ou 'D'.
  final String correta;

  /// Nível de dificuldade: [nivelFacil], [nivelMedio] ou [nivelDificil].
  final String nivel;

  /// Curiosidade mostrada ao jogador depois que ele responde.
  final String curiosidade;

  const Pergunta({
    required this.enunciado,
    required this.alternativas,
    required this.correta,
    required this.nivel,
    required this.curiosidade,
  });

  /// Posição (0 a 3) da alternativa correta dentro da lista.
  int get indiceCorreta => correta.toUpperCase().codeUnitAt(0) - 'A'.codeUnitAt(0);

  /// Texto completo da alternativa correta, usado quando o jogador erra.
  String get textoCorreto => alternativas[indiceCorreta];

  /// Nome amigável do nível, para aparecer na tela.
  String get nivelAmigavel {
    switch (nivel) {
      case nivelFacil:
        return 'Fácil';
      case nivelMedio:
        return 'Médio';
      default:
        return 'Difícil';
    }
  }
}
