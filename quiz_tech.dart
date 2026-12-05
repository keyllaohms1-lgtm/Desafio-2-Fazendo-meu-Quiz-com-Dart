import 'dart:math';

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

/// Aceita A-D ou 1-4 e ignora pontuação nas extremidades.
String? normalizarResposta(String? entrada) {
  if (entrada == null) return null;
  final texto = entrada.trim().toUpperCase().replaceAll(
    RegExp(r'^[\s().,;:!?\[\]{}]+|[\s().,;:!?\[\]{}]+$'),
    '',
  );
  if (letras.contains(texto)) return texto;
  const atalhos = {'1': 'A', '2': 'B', '3': 'C', '4': 'D'};
  return atalhos[texto];
}

/// Banco de perguntas sobre desenvolvimento web, dividido por dificuldade.
const List<Pergunta> bancoDePerguntas = [
  Pergunta(
    enunciado: 'Qual linguagem estrutura os elementos e o conteúdo de uma página web?',
    alternativas: ['CSS', 'HTML', 'JavaScript', 'SQL'],
    correta: 'B',
    nivel: nivelFacil,
    curiosidade: 'HTML significa HyperText Markup Language.',
  ),
  Pergunta(
    enunciado: 'Qual linguagem define o visual de uma página web?',
    alternativas: ['Python', 'SQL', 'CSS', 'HTML'],
    correta: 'C',
    nivel: nivelFacil,
    curiosidade: 'CSS permite controlar cores, fontes e espaçamentos.',
  ),
  Pergunta(
    enunciado: 'Qual linguagem é usada para adicionar interatividade ao navegador?',
    alternativas: ['JavaScript', 'HTML', 'CSS', 'SQL'],
    correta: 'A',
    nivel: nivelFacil,
    curiosidade: 'JavaScript permite responder a eventos, como cliques.',
  ),
  Pergunta(
    enunciado: 'Qual tag HTML cria um parágrafo?',
    alternativas: ['<h1>', '<img>', '<a>', '<p>'],
    correta: 'D',
    nivel: nivelFacil,
    curiosidade: 'A tag <p> representa um parágrafo de texto.',
  ),
  Pergunta(
    enunciado: 'Qual propriedade CSS altera a cor do texto?',
    alternativas: ['background-color', 'color', 'font-size', 'margin'],
    correta: 'B',
    nivel: nivelFacil,
    curiosidade: 'A propriedade color define a cor de primeiro plano do texto.',
  ),
  Pergunta(
    enunciado: 'Qual atributo HTML informa o destino de um link?',
    alternativas: ['src', 'alt', 'href', 'class'],
    correta: 'C',
    nivel: nivelMedio,
    curiosidade: 'O atributo href aponta para o endereço do recurso vinculado.',
  ),
  Pergunta(
    enunciado: 'Qual seletor CSS seleciona elementos com a classe destaque?',
    alternativas: ['.destaque', '#destaque', 'destaque', '*destaque'],
    correta: 'A',
    nivel: nivelMedio,
    curiosidade: 'O ponto identifica um seletor de classe; # identifica um ID.',
  ),
  Pergunta(
    enunciado: 'Qual palavra-chave JavaScript declara uma variável de bloco que pode ser reatribuída?',
    alternativas: ['const', 'return', 'function', 'let'],
    correta: 'D',
    nivel: nivelMedio,
    curiosidade: 'let tem escopo de bloco e permite reatribuição.',
  ),
  Pergunta(
    enunciado: 'No CSS, qual propriedade controla o espaço interno entre o conteúdo e a borda?',
    alternativas: ['margin', 'padding', 'display', 'outline'],
    correta: 'B',
    nivel: nivelMedio,
    curiosidade: 'Padding é o espaçamento interno; margin é o externo.',
  ),
  Pergunta(
    enunciado: 'Qual evento JavaScript representa um clique em um elemento?',
    alternativas: ['load', 'scroll', 'click', 'resize'],
    correta: 'C',
    nivel: nivelMedio,
    curiosidade: 'addEventListener permite registrar uma função para tratar eventos.',
  ),
  Pergunta(
    enunciado: 'Qual método retorna o primeiro elemento que corresponde a um seletor CSS no documento?',
    alternativas: ['document.querySelector()', 'document.querySelectorAll()', 'document.write()', 'document.createElement()'],
    correta: 'A',
    nivel: nivelDificil,
    curiosidade: 'querySelectorAll retorna uma lista de elementos correspondentes.',
  ),
  Pergunta(
    enunciado: 'Em JavaScript, qual operador compara valores sem coerção de tipo?',
    alternativas: ['=', '==', '!=', '==='],
    correta: 'D',
    nivel: nivelDificil,
    curiosidade: 'Com ===, o número 5 e a string "5" não são iguais.',
  ),
  Pergunta(
    enunciado: 'Qual recurso CSS permite aplicar estilos de acordo com a largura da tela?',
    alternativas: ['@keyframes', '@media', '@font-face', '@import'],
    correta: 'B',
    nivel: nivelDificil,
    curiosidade: 'Media queries são muito usadas em layouts responsivos.',
  ),
  Pergunta(
    enunciado: 'Qual método de um array JavaScript cria um novo array com os elementos que passam em um teste?',
    alternativas: ['push()', 'sort()', 'filter()', 'join()'],
    correta: 'C',
    nivel: nivelDificil,
    curiosidade: 'filter não altera o array original por si só.',
  ),
  Pergunta(
    enunciado: 'Com box-sizing: border-box, o que a largura CSS especificada inclui?',
    alternativas: ['Conteúdo, padding e borda', 'Somente conteúdo', 'Somente a margem', 'Conteúdo e margem, sem borda'],
    correta: 'A',
    nivel: nivelDificil,
    curiosidade: 'A margem continua fora da largura definida por border-box.',
  ),
];

/// Retorna as perguntas correspondentes ao nível escolhido.
List<Pergunta> perguntasDoNivel(String nivel) {
  return bancoDePerguntas.where((p) => p.nivel == nivel).toList();
}

/// Embaralha uma cópia da lista e seleciona perguntas sem repetição.
List<Pergunta> sortearPerguntas(List<Pergunta> perguntas, int quantidade) {
  if (quantidade < 0) {
    throw ArgumentError.value(quantidade, 'quantidade', 'Não pode ser negativa.');
  }
  final copia = perguntas.toSet().toList()..shuffle(Random());
  return copia.take(quantidade).toList();
}
