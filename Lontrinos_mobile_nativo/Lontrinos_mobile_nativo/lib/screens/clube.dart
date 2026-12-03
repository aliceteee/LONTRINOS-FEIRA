
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ui/style/color.dart';

class ClubeScreen extends StatefulWidget {
  const ClubeScreen({super.key});

  @override
  State<ClubeScreen> createState() => _ClubeScreenState();
}

class _ClubeScreenState extends State<ClubeScreen> {
  int abaAtual = 0;
  bool participando = false;
  double progresso = 0.35;

  final List<Map<String, String>> atividades = [
    {
      'titulo': 'Discussão da semana',
      'descricao': 'Compartilhe suas impressões sobre os capítulos lidos.',
      'data': 'Toda sexta-feira',
      'tipo': 'Discussão',
    },
    {
      'titulo': 'Encontro dos leitores',
      'descricao': 'Um momento especial para conversar sobre nossas leituras.',
      'data': 'Programação a confirmar',
      'tipo': 'Encontro',
    },
    {
      'titulo': 'Indique uma história',
      'descricao': 'Conte para a comunidade qual livro merece ser descoberto.',
      'data': 'Atividade aberta',
      'tipo': 'Interação',
    },
  ];

  void mostrarAviso(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(texto),
        backgroundColor: AppColors.burgundy,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.beige,
      body: ListView(
        children: [
          _cabecalho(),
          _abas(),

          if (abaAtual == 0) ...[
            _livroDoMes(),
            _comoFunciona(),
          ] else if (abaAtual == 1)
            _atividades()
          else
            _comunidade(),

          _rodape(),
        ],
      ),
    );
  }

  Widget _cabecalho() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 35, 24, 35),
      color: AppColors.burgundy,
      child: Column(
        children: [
          Text(
            '✦ NOSSO CLUBE DE LEITURA ✦',
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: AppColors.yellow,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Entre páginas\ne histórias',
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
            'Um espaço para viver novas aventuras literárias, '
            'compartilhar experiências e descobrir histórias juntos.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              height: 1.7,
              color: AppColors.textLight,
            ),
          ),
          const SizedBox(height: 20),
          const Icon(
            Icons.auto_stories,
            color: AppColors.yellow,
            size: 45,
          ),
        ],
      ),
    );
  }

  Widget _abas() {
    final nomes = ['Leitura', 'Atividades', 'Comunidade'];

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 22, 14, 10),
      child: Row(
        children: List.generate(nomes.length, (index) {
          final selecionada = abaAtual == index;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: InkWell(
                onTap: () {
                  setState(() => abaAtual = index);
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 13,
                    horizontal: 3,
                  ),
                  decoration: BoxDecoration(
                    color: selecionada
                        ? AppColors.burgundy
                        : AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: selecionada
                          ? AppColors.burgundy
                          : AppColors.yellow,
                    ),
                  ),
                  child: Text(
                    nomes[index],
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: selecionada
                          ? AppColors.yellow
                          : AppColors.burgundy,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _livroDoMes() {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          _etiqueta('LEITURA EM DESTAQUE'),
          const SizedBox(height: 12),
          _titulo('Nosso livro do mês'),
          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: _decoracaoCard(),
            child: Column(
              children: [
                Container(
                  width: 155,
                  height: 215,
                  decoration: BoxDecoration(
                    color: AppColors.burgundy,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.burgundy.withValues(alpha: 0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.auto_stories,
                        color: AppColors.yellow,
                        size: 50,
                      ),
                      const SizedBox(height: 15),
                      Text(
                        'A Biblioteca\nda Meia-Noite',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.beige,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  'A Biblioteca da Meia-Noite',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.burgundy,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'Matt Haig',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppColors.orange,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  'Entre infinitas possibilidades, uma biblioteca '
                  'guarda histórias sobre as vidas que poderíamos ter vivido.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    height: 1.7,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: AppColors.beigeLight,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Seu progresso',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.burgundy,
                            ),
                          ),
                          Text(
                            '${(progresso * 100).round()}%',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.orange,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      LinearProgressIndicator(
                        value: progresso,
                        minHeight: 9,
                        borderRadius: BorderRadius.circular(10),
                        backgroundColor: AppColors.beige,
                        valueColor: const AlwaysStoppedAnimation(
                          AppColors.orange,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        'Atualize seu progresso de leitura',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: AppColors.textSecondary,
                        ),
                      ),

                      Slider(
                        value: progresso,
                        min: 0,
                        max: 1,
                        divisions: 20,
                        activeColor: AppColors.orange,
                        onChanged: participando
                            ? (valor) {
                                setState(() => progresso = valor);
                              }
                            : null,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        participando = !participando;
                      });

                      mostrarAviso(
                        participando
                            ? 'Você entrou na leitura coletiva!'
                            : 'Você saiu da leitura coletiva.',
                      );
                    },
                    icon: Icon(
                      participando
                          ? Icons.check_circle_outline
                          : Icons.menu_book,
                    ),
                    label: Text(
                      participando
                          ? 'Participando da leitura'
                          : 'Participar da leitura',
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

  Widget _comoFunciona() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 15, 18, 30),
      child: Column(
        children: [
          _etiqueta('UMA EXPERIÊNCIA COMPARTILHADA'),
          const SizedBox(height: 12),
          _titulo('Como funciona?'),
          const SizedBox(height: 20),

          _cardInformativo(
            Icons.menu_book_outlined,
            '01',
            'Escolha uma história',
            'Acompanhe os livros selecionados para as nossas leituras.',
          ),

          _cardInformativo(
            Icons.auto_stories_outlined,
            '02',
            'Leia no seu ritmo',
            'Aproveite cada capítulo e registre seu progresso.',
          ),

          _cardInformativo(
            Icons.forum_outlined,
            '03',
            'Compartilhe suas ideias',
            'Participe das conversas e descubra diferentes perspectivas.',
          ),
        ],
      ),
    );
  }

  Widget _atividades() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 25, 18, 35),
      child: Column(
        children: [
          _etiqueta('MOMENTOS ESPECIAIS'),
          const SizedBox(height: 12),
          _titulo('Atividades do clube'),
          const SizedBox(height: 12),
          Text(
            'Participe das experiências que tornam '
            'nossa comunidade ainda mais especial.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              height: 1.6,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 25),

          ...atividades.map((atividade) {
            return Container(
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.all(20),
              decoration: _decoracaoCard(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    atividade['tipo']!,
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      color: AppColors.orange,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    atividade['titulo']!,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: AppColors.burgundy,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    atividade['descricao']!,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      height: 1.6,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      const Icon(
                        Icons.event_outlined,
                        color: AppColors.orange,
                        size: 18,
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          atividade['data']!,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.burgundy,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _comunidade() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 25, 18, 35),
      child: Column(
        children: [
          _etiqueta('JUNTOS PELAS HISTÓRIAS'),
          const SizedBox(height: 12),
          _titulo('Nossa comunidade'),
          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: _decoracaoCard(),
            child: Column(
              children: [
                const Icon(
                  Icons.groups_outlined,
                  size: 65,
                  color: AppColors.orange,
                ),
                const SizedBox(height: 20),
                Text(
                  'Um lugar para pertencer',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: AppColors.burgundy,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'No Lontrinos, cada leitor tem uma história '
                  'para contar. Compartilhe suas opiniões, '
                  'descubra novos livros e faça amizades.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    height: 1.7,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    mostrarAviso(
                      'Acesse a aba Chat no menu inferior para conversar!',
                    );
                  },
                  icon: const Icon(Icons.chat_bubble_outline),
                  label: const Text('Conversar com leitores'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cardInformativo(
    IconData icone,
    String numero,
    String titulo,
    String descricao,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(22),
      decoration: _decoracaoCard(),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.beige,
            child: Icon(
              icone,
              size: 28,
              color: AppColors.orange,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            numero,
            style: GoogleFonts.inter(
              fontSize: 11,
              letterSpacing: 2,
              color: AppColors.orange,
            ),
          ),
          const SizedBox(height: 8),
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

  Widget _rodape() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      color: AppColors.burgundy,
      child: Column(
        children: [
          const Icon(
            Icons.auto_awesome,
            color: AppColors.yellow,
          ),
          const SizedBox(height: 12),
          Text(
            'Toda história fica melhor\nquando é compartilhada.',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 21,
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

  Widget _titulo(String texto) {
    return Text(
      texto,
      textAlign: TextAlign.center,
      style: GoogleFonts.playfairDisplay(
        fontSize: 27,
        fontWeight: FontWeight.bold,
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
        fontWeight: FontWeight.bold,
        letterSpacing: 1.5,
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
