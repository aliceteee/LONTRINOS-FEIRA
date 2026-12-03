class Livro {
  final String titulo, autor, capaEmoji, descricao, resenha, data;
  final int progresso;
  final bool spoiler;
  Livro({
    required this.titulo,
    required this.autor,
    this.capaEmoji = '📚',
    this.descricao = '',
    this.resenha = '',
    this.data = '',
    this.progresso = 0,
    this.spoiler = false,
  });
}

class Review {
  final String user, avatar, titulo, livro, curtidas, tempo;
  Review({
    required this.user,
    required this.avatar,
    required this.titulo,
    required this.livro,
    required this.curtidas,
    required this.tempo,
  });
}

class Plano {
  final String nome, pedrinha, preco, badge;
  final List<String> beneficios;
  final bool destaque;
  Plano({
    required this.nome,
    required this.pedrinha,
    required this.preco,
    required this.beneficios,
    this.badge = '',
    this.destaque = false,
  });
}

class Produto {
  final String id, nome, preco, emoji, data, status;
  Produto({
    required this.id,
    required this.nome,
    required this.preco,
    required this.emoji,
    required this.data,
    this.status = 'Entregue',
  });
}

class Usuario {
  final String nome, username, plano, pedrinha, membroDesde, renovacao;
  final int resenhas, livrosLidos, seguindo, seguidores;
  Usuario({
    required this.nome,
    required this.username,
    required this.plano,
    required this.pedrinha,
    required this.membroDesde,
    required this.renovacao,
    required this.resenhas,
    required this.livrosLidos,
    required this.seguindo,
    required this.seguidores,
  });
}

// USUÁRIO MOCK - IGUAL FIGMA
final usuarioMock = Usuario(
  nome: 'Mariana Ferreira',
  username: '@mari.leitora',
  plano: 'Estrela Companheira',
  pedrinha: 'Pedrinha da Conexão',
  membroDesde: 'Janeiro 2023',
  renovacao: 'Janeiro 2025',
  resenhas: 24,
  livrosLidos: 47,
  seguindo: 128,
  seguidores: 89,
);

final planosMock = [
  Plano(
    nome: 'Pequena Estrela',
    pedrinha: 'Pedrinha da Curiosidade',
    preco: '34,90',
    beneficios: [
      'Livro selecionado do mês',
      'Acesso ao chat geral',
      'Participação nas leituras coletivas',
      'Adesivos exclusivos',
      '5% de desconto na loja',
    ],
  ),
  Plano(
    nome: 'Estrela Companheira',
    pedrinha: 'Pedrinha da Conexão',
    preco: '44,90',
    badge: 'MAIS POPULAR',
    destaque: true,
    beneficios: [
      'Livro selecionado do mês',
      'Chat exclusivo para membros',
      'Lives especiais com autores',
      'Caneca personalizada',
      'Adesivos e marcadores exclusivos',
      '10% de desconto na loja',
    ],
  ),
  Plano(
    nome: 'Constelação Lontrinos',
    pedrinha: 'Pedrinha da Eternidade',
    preco: '59,90',
    beneficios: [
      'Livro do mês',
      'Chat exclusivo premium',
      'Lives exclusivas',
      'Encontros especiais',
      'Kit exclusivo',
      'Produtos colecionáveis',
      'Acesso antecipado',
      '15% de desconto',
    ],
  ),
];

final produtosMock = [
  Produto(
    id: '#0042',
    nome: 'Caneca da Lontrinha ⭐',
    preco: 'R\$ 59,90',
    emoji: '☕',
    data: '12 ago 2024',
  ),
  Produto(
    id: '#0038',
    nome: 'Kit Pedrinha Estelar',
    preco: 'R\$ 149,90',
    emoji: '🎁',
    data: '5 jul 2024',
  ),
  Produto(
    id: '#0031',
    nome: 'Ecobag Constelação 🦦',
    preco: 'R\$ 54,90',
    emoji: '👜',
    data: '22 mai 2024',
  ),
];

final livrosClube = [
  Livro(
    titulo: 'A Biblioteca da Meia-Noite',
    autor: 'Matt Haig',
    capaEmoji: '📚',
    descricao: 'Leitura do mês',
    progresso: 60,
  ),
  Livro(
    titulo: 'Addie LaRue',
    autor: 'V.E. Schwab',
    capaEmoji: '✨',
    descricao: 'Vida invisível',
    progresso: 100,
  ),
  Livro(
    titulo: 'Evelyn Hugo',
    autor: 'Taylor J. Reid',
    capaEmoji: '💄',
    descricao: 'Sete maridos',
    progresso: 100,
  ),
  Livro(
    titulo: 'A Hora da Estrela',
    autor: 'Clarice Lispector',
    capaEmoji: '⭐',
    descricao: 'Macabéa',
    progresso: 100,
  ),
];

final rankingMock = [
  {'pos': '1º', 'nome': 'Mariana Ferreira', 'livros': '47', 'emoji': '🦦'},
  {'pos': '2º', 'nome': 'João Vitor', 'livros': '42', 'emoji': '📖'},
  {'pos': '3º', 'nome': 'Ana Luiza', 'livros': '38', 'emoji': '🌟'},
];

final resenhaMock = [
  Livro(
    titulo: 'A Vida Invisível de Addie LaRue',
    autor: 'V.E. Schwab',
    resenha: 'Uma das leituras mais mágicas do ano. A escrita da Schwab é envolvente...',
    data: '15 ago 2024',
  ),
  Livro(
    titulo: 'Os Sete Maridos de Evelyn Hugo',
    autor: 'Taylor Jenkins Reid',
    resenha: 'Evelyn Hugo é um dos personagens mais complexos e fascinantes que já li...',
    data: '2 ago 2024',
    spoiler: true,
  ),
  Livro(
    titulo: 'Verity',
    autor: 'Colleen Hoover',
    resenha: 'Não consegui largar. Tenso do início ao fim...',
    data: '20 jul 2024',
  ),
  Livro(
    titulo: 'A Hora da Estrela',
    autor: 'Clarice Lispector',
    resenha: 'Clarice é literatura em estado puro. Macabéa me atravessou...',
    data: '5 jul 2024',
  ),
];
