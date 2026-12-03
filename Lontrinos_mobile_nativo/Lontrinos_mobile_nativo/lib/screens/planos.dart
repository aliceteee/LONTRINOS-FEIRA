
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ui/style/color.dart';

class PlanosScreen extends StatefulWidget {
  const PlanosScreen({super.key});

  @override
  State<PlanosScreen> createState() => _PlanosScreenState();
}

class _PlanosScreenState extends State<PlanosScreen> {
  int periodoAtual = 0;
  int? planoSelecionado;

  final List<String> periodos = [
    'Mensal',
    'Semestral',
    'Anual',
  ];

  final List<Map<String, dynamic>> planos = [
    {
      'nome': 'Básico',
      'subtitulo': 'Para começar sua jornada literária',
      'icone': Icons.menu_book_outlined,
      'precos': [14.90, 79.90, 149.90],
      'beneficios': [
        'Acesso à comunidade Lontrinos',
        'Participação nos chats literários',
        'Resenhas e recomendações',
        'Leituras coletivas',
      ],
    },
    {
      'nome': 'Intermediário',
      'subtitulo': 'Para viver ainda mais histórias',
      'icone': Icons.auto_stories,
      'precos': [24.90, 134.90, 249.90],
      'beneficios': [
        'Todos os benefícios do Básico',
        'Participação em atividades especiais',
        'Conteúdos exclusivos do clube',
        'Benefícios na lojinha Lontrinos',
      ],
    },
    {
      'nome': 'Premium',
      'subtitulo': 'Para os apaixonados por livros',
      'icone': Icons.workspace_premium_outlined,
      'precos': [39.90, 209.90, 389.90],
      'beneficios': [
        'Todos os benefícios do Intermediário',
        'Experiências literárias exclusivas',
        'Acesso a atividades especiais',
        'Benefícios adicionais na lojinha',
        'Surpresas para membros Premium',
      ],
    },
  ];

  String dinheiro(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  void selecionarPlano(int index) {
    setState(() {
      planoSelecionado = index;
    });

    final nome = planos[index]['nome'] as String;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.burgundy,
        content: Text(
          'Plano $nome ${periodos[periodoAtual].toLowerCase()} selecionado!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.beige,
      child: ListView(
        children: [
          _cabecalho(),
          _seletorPeriodo(),

          Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 25),
            child: Column(
              children: List.generate(
                planos.length,
                (index) => _cartaoPlano(index),
              ),
            ),
          ),

          _informacoes(),
          _rodape(),
        ],
      ),
    );
  }

  Widget _cabecalho() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 35, 22, 35),
      child: Column(
        children: [
          Text(
            '✦ FAÇA PARTE DO NOSSO UNIVERSO ✦',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 10,
              letterSpacing: 1.5,
              fontWeight: FontWeight.bold,
              color: AppColors.orange,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            'Uma história ainda\nmais especial',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 33,
              fontWeight: FontWeight.bold,
              height: 1.2,
              color: AppColors.burgundy,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            'Escolha o plano que combina com você '
            'e aproveite tudo o que o Lontrinos tem a oferecer.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              height: 1.7,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          const Icon(
            Icons.auto_awesome,
            size: 30,
            color: AppColors.orange,
          ),
        ],
      ),
    );
  }

  Widget _seletorPeriodo() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 5, 18, 25),
      child: Column(
        children: [
          Text(
            'Escolha seu período',
            style: GoogleFonts.playfairDisplay(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: AppColors.burgundy,
            ),
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: AppColors.yellow),
            ),
            child: Row(
              children: List.generate(periodos.length, (index) {
                final selecionado = periodoAtual == index;

                return Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(22),
                    onTap: () {
                      setState(() {
                        periodoAtual = index;
                        planoSelecionado = null;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 13,
                        horizontal: 3,
                      ),
                      decoration: BoxDecoration(
                        color: selecionado
                            ? AppColors.burgundy
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Text(
                        periodos[index],
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: selecionado
                              ? AppColors.yellow
                              : AppColors.burgundy,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartaoPlano(int index) {
    final plano = planos[index];
    final destaque = index == 1;
    final selecionado = planoSelecionado == index;
    final fundo = destaque ? AppColors.burgundy : AppColors.white;
    final corTitulo = destaque ? AppColors.yellow : AppColors.burgundy;
    final corTexto = destaque ? AppColors.beige : AppColors.textSecondary;
    final preco = (plano['precos'] as List<double>)[periodoAtual];

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: fundo,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: selecionado || destaque
              ? AppColors.orange
              : AppColors.yellow,
          width: selecionado ? 2.5 : 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.burgundy.withValues(alpha: 0.09),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          if (destaque)
            Container(
              width: double.infinity,
              color: AppColors.yellow,
              padding: const EdgeInsets.symmetric(vertical: 9),
              child: Text(
                '✦ MAIS POPULAR ✦',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                  color: AppColors.burgundy,
                ),
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: destaque
                        ? AppColors.burgundyLight
                        : AppColors.beige,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    plano['icone'] as IconData,
                    color: destaque
                        ? AppColors.yellow
                        : AppColors.orange,
                    size: 34,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  plano['nome'] as String,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: corTitulo,
                  ),
                ),

                const SizedBox(height: 7),

                Text(
                  plano['subtitulo'] as String,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: corTexto,
                  ),
                ),

                const SizedBox(height: 25),

                Text(
                  dinheiro(preco),
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: corTitulo,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'por período ${periodos[periodoAtual].toLowerCase()}',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: corTexto,
                  ),
                ),

                const SizedBox(height: 20),

                Divider(
                  color: destaque
                      ? AppColors.burgundyLight
                      : AppColors.beige,
                ),

                const SizedBox(height: 15),

                ...((plano['beneficios'] as List<String>).map((beneficio) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: destaque
                              ? AppColors.yellow
                              : AppColors.orange,
                          size: 19,
                        ),
                        const SizedBox(width: 11),
                        Expanded(
                          child: Text(
                            beneficio,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              height: 1.5,
                              color: corTexto,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                })),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => selecionarPlano(index),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: destaque
                          ? AppColors.yellow
                          : AppColors.burgundy,
                      foregroundColor: destaque
                          ? AppColors.burgundy
                          : AppColors.yellow,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      selecionado
                          ? 'Plano selecionado ✓'
                          : 'Escolher plano',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _informacoes() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 10, 22, 35),
      child: Column(
        children: [
          Text(
            '✦ FEITO PARA LEITORES ✦',
            style: GoogleFonts.inter(
              fontSize: 10,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
              color: AppColors.orange,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Por que fazer parte?',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: AppColors.burgundy,
            ),
          ),
          const SizedBox(height: 22),

          _beneficio(
            Icons.favorite_outline,
            'Uma comunidade acolhedora',
            'Encontre pessoas que compartilham sua paixão pela leitura.',
          ),
          _beneficio(
            Icons.auto_stories_outlined,
            'Novas descobertas',
            'Conheça histórias e autores para ampliar seu universo literário.',
          ),
          _beneficio(
            Icons.stars_outlined,
            'Experiências especiais',
            'Aproveite os benefícios disponíveis em seu plano.',
          ),
        ],
      ),
    );
  }

  Widget _beneficio(IconData icone, String titulo, String descricao) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.yellow),
      ),
      child: Row(
        children: [
          Icon(
            icone,
            color: AppColors.orange,
            size: 30,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.burgundy,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  descricao,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    height: 1.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _rodape() {
    return Container(
      width: double.infinity,
      color: AppColors.burgundy,
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [
          const Icon(
            Icons.auto_awesome,
            color: AppColors.yellow,
            size: 30,
          ),
          const SizedBox(height: 15),
          Text(
            'Toda grande história\ncomeça com um capítulo.',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppColors.beige,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            'LONTRINOS ✦ CLUBE DO LIVRO',
            style: GoogleFonts.inter(
              fontSize: 10,
              letterSpacing: 2,
              color: AppColors.yellow,
            ),
          ),
        ],
      ),
    );
  }
}
