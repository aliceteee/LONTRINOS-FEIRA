
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../ui/style/color.dart';

class SobreScreen extends StatelessWidget {
  const SobreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.beige,
      appBar: AppBar(
        backgroundColor: AppColors.burgundy,
        foregroundColor: AppColors.yellow,
        title: Text(
          'Sobre nós',
          style: GoogleFonts.playfairDisplay(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.yellow,
          ),
        ),
      ),
      body: ListView(
        children: [
          _apresentacao(),
          _historia(),
          _missaoVisao(),
          _valores(),
          _convite(context),
          _rodape(),
        ],
      ),
    );
  }

  Widget _apresentacao() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 45),
      color: AppColors.burgundy,
      child: Column(
        children: [
          Text(
            '✦ CONHEÇA O LONTRINOS ✦',
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: AppColors.yellow,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Onde histórias\ncriam conexões',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              height: 1.2,
              color: AppColors.beige,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Muito mais do que um clube do livro. '
            'Um universo feito de histórias, amizades '
            'e descobertas literárias.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              height: 1.7,
              color: AppColors.textLight,
            ),
          ),
          const SizedBox(height: 25),
          Container(
            width: 180,
            height: 180,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.beige,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: AppColors.yellow,
                width: 2,
              ),
            ),
            child: Image.asset(
              'assets/images/lontrinoslogo.png',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.auto_stories,
                  color: AppColors.burgundy,
                  size: 75,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _historia() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 40, 22, 25),
      child: Column(
        children: [
          _etiqueta('NOSSA HISTÓRIA'),
          const SizedBox(height: 15),
          _titulo('Como tudo começou'),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: _decoracaoCard(),
            child: Column(
              children: [
                const Icon(
                  Icons.auto_stories_outlined,
                  size: 45,
                  color: AppColors.orange,
                ),
                const SizedBox(height: 18),
                Text(
                  'O Lontrinos nasceu do desejo de transformar '
                  'a leitura em uma experiência compartilhada.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: AppColors.burgundy,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Acreditamos que os livros têm o poder de '
                  'aproximar pessoas, despertar sentimentos '
                  'e abrir portas para novos universos.\n\n'
                  'Por isso, criamos um espaço acolhedor '
                  'onde leitores podem descobrir histórias, '
                  'trocar experiências, compartilhar opiniões '
                  'e construir novas amizades.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    height: 1.8,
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

  Widget _missaoVisao() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 15, 22, 30),
      child: Column(
        children: [
          _etiqueta('O QUE NOS MOVE'),
          const SizedBox(height: 15),
          _titulo('Nossa essência'),
          const SizedBox(height: 22),

          _cartaoEssencia(
            Icons.favorite_outline,
            'Nossa missão',
            'Incentivar o hábito da leitura e criar uma '
            'comunidade acolhedora, onde cada leitor '
            'tenha espaço para compartilhar suas experiências.',
          ),

          const SizedBox(height: 15),

          _cartaoEssencia(
            Icons.visibility_outlined,
            'Nossa visão',
            'Ser um espaço de referência para leitores '
            'que buscam novas descobertas, conexões '
            'e experiências literárias especiais.',
          ),
        ],
      ),
    );
  }

  Widget _cartaoEssencia(
    IconData icone,
    String titulo,
    String descricao,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: _decoracaoCard(),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.beige,
            child: Icon(
              icone,
              size: 30,
              color: AppColors.orange,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            titulo,
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppColors.burgundy,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            descricao,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              height: 1.7,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _valores() {
    return Container(
      width: double.infinity,
      color: AppColors.burgundy,
      padding: const EdgeInsets.fromLTRB(22, 40, 22, 45),
      child: Column(
        children: [
          Text(
            '✦ AQUILO EM QUE ACREDITAMOS ✦',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 10,
              letterSpacing: 1.5,
              fontWeight: FontWeight.bold,
              color: AppColors.yellow,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            'Nossos valores',
            style: GoogleFonts.playfairDisplay(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: AppColors.beige,
            ),
          ),
          const SizedBox(height: 25),

          _cartaoValor(
            Icons.menu_book_outlined,
            'Amor pela leitura',
            'Acreditamos no poder transformador dos livros.',
          ),
          _cartaoValor(
            Icons.groups_outlined,
            'Comunidade',
            'Valorizamos as conexões e as experiências compartilhadas.',
          ),
          _cartaoValor(
            Icons.lightbulb_outline,
            'Criatividade',
            'Incentivamos novas ideias e diferentes perspectivas.',
          ),
          _cartaoValor(
            Icons.diversity_3_outlined,
            'Respeito',
            'Cada leitor e cada opinião merecem ser acolhidos.',
          ),
        ],
      ),
    );
  }

  Widget _cartaoValor(
    IconData icone,
    String titulo,
    String descricao,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.burgundyLight,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.yellow.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        children: [
          Icon(
            icone,
            size: 32,
            color: AppColors.yellow,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: AppColors.yellow,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  descricao,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    height: 1.5,
                    color: AppColors.beige,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _convite(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 45, 24, 45),
      child: Column(
        children: [
          const Icon(
            Icons.auto_awesome,
            size: 35,
            color: AppColors.orange,
          ),
          const SizedBox(height: 15),
          _titulo('Faça parte da\nnossa história'),
          const SizedBox(height: 15),
          Text(
            'O próximo capítulo do Lontrinos pode '
            'começar com você. Venha compartilhar '
            'sua paixão pelos livros!',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              height: 1.7,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 25),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back),
            label: const Text('Explorar o Lontrinos'),
          ),
        ],
      ),
    );
  }

  Widget _rodape() {
    return Container(
      width: double.infinity,
      color: AppColors.burgundy,
      padding: const EdgeInsets.all(25),
      child: Column(
        children: [
          Text(
            'Lontrinos',
            style: GoogleFonts.playfairDisplay(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: AppColors.yellow,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'CLUBE DO LIVRO',
            style: GoogleFonts.inter(
              fontSize: 10,
              letterSpacing: 2,
              color: AppColors.beige,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Feito com carinho para quem ama histórias.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: AppColors.textLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _titulo(String texto) {
    return Text(
      texto,
      textAlign: TextAlign.center,
      style: GoogleFonts.playfairDisplay(
        fontSize: 29,
        fontWeight: FontWeight.bold,
        height: 1.3,
        color: AppColors.burgundy,
      ),
    );
  }

  Widget _etiqueta(String texto) {
    return Text(
      '✦ $texto ✦',
      textAlign: TextAlign.center,
      style: GoogleFonts.inter(
        fontSize: 10,
        letterSpacing: 1.5,
        fontWeight: FontWeight.bold,
        color: AppColors.orange,
      ),
    );
  }

  BoxDecoration _decoracaoCard() {
    return BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(
        color: AppColors.yellow.withValues(alpha: 0.7),
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.burgundy.withValues(alpha: 0.06),
          blurRadius: 12,
          offset: const Offset(0, 5),
        ),
      ],
    );
  }
}
