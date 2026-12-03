
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../ui/style/color.dart';
import 'chat.dart';
import 'planos.dart';
import 'clube.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void abrirPagina(BuildContext context, Widget pagina) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => pagina),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.beige,
      child: SingleChildScrollView(
        child: Column(
          children: [
            // APRESENTAÇÃO
            _apresentacao(context),

            // DIVISÓRIA
            _divisoria(),

            // SOBRE O CLUBE
            _sobreClube(),

            // BENEFÍCIOS
            _beneficios(),

            // LEITURAS
            _leituras(context),

            // CONVITE FINAL
            _convite(context),
          ],
        ),
      ),
    );
  }

  Widget _apresentacao(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 35, 24, 40),
      child: Column(
        children: [
          const Icon(
            Icons.auto_stories_outlined,
            color: AppColors.orange,
            size: 35,
          ),

          const SizedBox(height: 22),

          Text(
            'Aproveite o dia.\nAproveite uma',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 35,
              fontWeight: FontWeight.bold,
              color: AppColors.burgundy,
              height: 1.2,
            ),
          ),

          Text(
            'boa história.',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 38,
              fontWeight: FontWeight.w600,
              fontStyle: FontStyle.italic,
              color: AppColors.orange,
            ),
          ),

          const SizedBox(height: 22),

          Text(
            'Leia. Compartilhe. Conecte-se.',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 19,
              fontWeight: FontWeight.w600,
              color: AppColors.burgundy,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            'Um espaço acolhedor para leitores apaixonados '
            'discutirem livros, descobrirem novas histórias '
            'e criarem memórias literárias juntos.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 14,
              height: 1.7,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 28),

          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  abrirPagina(context, const ChatScreen());
                },
                icon: const Icon(
                  Icons.chat_bubble_outline,
                  size: 17,
                ),
                label: const Text('Entrar no Chat'),
              ),

              OutlinedButton(
                onPressed: () {
                  abrirPagina(context, const PlanosScreen());
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.burgundy,
                  side: const BorderSide(
                    color: AppColors.burgundy,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text('Ver Planos'),
              ),
            ],
          ),

          const SizedBox(height: 30),

          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: AppColors.yellow,
                width: 2,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                'assets/images/lontrinoslogo.png',
                height: 190,
                width: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 190,
                    child: Center(
                      child: Icon(
                        Icons.menu_book,
                        size: 75,
                        color: AppColors.burgundy,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divisoria() {
    return Container(
      color: AppColors.burgundy,
      padding: const EdgeInsets.symmetric(
        vertical: 18,
        horizontal: 12,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _itemDivisoria(Icons.menu_book, 'Leia'),
          const Icon(
            Icons.star,
            color: AppColors.yellow,
            size: 13,
          ),
          _itemDivisoria(Icons.favorite, 'Compartilhe'),
          const Icon(
            Icons.star,
            color: AppColors.yellow,
            size: 13,
          ),
          _itemDivisoria(Icons.people, 'Conecte-se'),
        ],
      ),
    );
  }

  Widget _itemDivisoria(IconData icone, String texto) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icone,
          color: AppColors.yellow,
          size: 15,
        ),
        const SizedBox(width: 5),
        Text(
          texto,
          style: GoogleFonts.inter(
            color: AppColors.beige,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _sobreClube() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 45, 24, 25),
      child: Column(
        children: [
          _etiqueta('NOSSO UNIVERSO'),

          const SizedBox(height: 15),

          _titulo(
            'Muito mais que\num clube do livro',
          ),

          const SizedBox(height: 15),

          Text(
            'O Lontrinos é um cantinho especial para quem '
            'acredita que toda boa história merece ser compartilhada.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textSecondary,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }

  Widget _beneficios() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 15,
      ),
      child: Column(
        children: [
          _cartaoBeneficio(
            Icons.auto_stories,
            'Histórias incríveis',
            'Descubra novos livros, autores e universos '
            'literários para se apaixonar.',
          ),

          _cartaoBeneficio(
            Icons.forum_outlined,
            'Conversas especiais',
            'Compartilhe opiniões, teorias e experiências '
            'com outros leitores.',
          ),

          _cartaoBeneficio(
            Icons.favorite_outline,
            'Uma comunidade acolhedora',
            'Faça amizades e encontre pessoas que '
            'compartilham sua paixão pela leitura.',
          ),
        ],
      ),
    );
  }

  Widget _cartaoBeneficio(
    IconData icone,
    String titulo,
    String descricao,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.yellow.withValues(alpha: 0.6),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.burgundy.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.beige,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(
              icone,
              color: AppColors.orange,
              size: 30,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            titulo,
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.burgundy,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            descricao,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              height: 1.6,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _leituras(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.burgundy,
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 45,
      ),
      child: Column(
        children: [
          Text(
            '✦ NOSSO CLUBE ✦',
            style: GoogleFonts.inter(
              fontSize: 11,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
              color: AppColors.yellow,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            'Histórias que nos unem',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.beige,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            'Participe das nossas leituras coletivas '
            'e descubra novas histórias.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              height: 1.6,
              color: AppColors.textLight,
            ),
          ),

          const SizedBox(height: 25),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: AppColors.beige,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.local_library_outlined,
                  size: 60,
                  color: AppColors.orange,
                ),

                const SizedBox(height: 15),

                Text(
                  'Leitura coletiva',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: AppColors.burgundy,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  'Leia junto com a comunidade, participe '
                  'das discussões e compartilhe suas impressões.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    height: 1.6,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    abrirPagina(context, const ClubeScreen());
                  },
                  child: const Text('Conhecer o Clube'),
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
      padding: const EdgeInsets.fromLTRB(25, 45, 25, 50),
      child: Column(
        children: [
          const Icon(
            Icons.auto_awesome,
            color: AppColors.orange,
            size: 32,
          ),

          const SizedBox(height: 15),

          _titulo(
            'Sua próxima história\ncomeça aqui',
          ),

          const SizedBox(height: 15),

          Text(
            'Venha fazer parte do nosso universo '
            'literário e viver novas experiências.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 14,
              height: 1.6,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 25),

          ElevatedButton(
            onPressed: () {
              abrirPagina(context, const PlanosScreen());
            },
            child: const Text('Conhecer os Planos'),
          ),

          const SizedBox(height: 30),

          Text(
            'LONTRINOS  ✦  CLUBE DO LIVRO',
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: AppColors.burgundy,
            ),
          ),
        ],
      ),
    );
  }

  Widget _etiqueta(String texto) {
    return Text(
      '✦ $texto ✦',
      style: GoogleFonts.inter(
        fontSize: 11,
        letterSpacing: 2,
        fontWeight: FontWeight.bold,
        color: AppColors.orange,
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
        height: 1.25,
        color: AppColors.burgundy,
      ),
    );
  }
}
