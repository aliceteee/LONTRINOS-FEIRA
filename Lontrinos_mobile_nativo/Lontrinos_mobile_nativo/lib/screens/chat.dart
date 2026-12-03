
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ui/style/color.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController mensagemController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  String canalAtual = 'geral';

  final List<String> canais = [
    'geral',
    'estrelas',
    'spoilers',
    'indicações',
    'leitura do mês',
  ];

  final Map<String, List<Map<String, dynamic>>> mensagens = {
    'geral': [
      {
        'autor': 'Mariana Ferreira',
        'texto': 'Gente, terminei Addie LaRue! Que história incrível! ❤️',
        'hora': '14:32',
        'eu': false,
      },
      {
        'autor': 'Você',
        'texto': 'Eu também! Aquele final... não superei até agora.',
        'hora': '14:33',
        'eu': true,
      },
      {
        'autor': 'João V.',
        'texto': 'Alguém tem uma indicação de fantasia?',
        'hora': '14:35',
        'eu': false,
      },
    ],
    'estrelas': [
      {
        'autor': 'Ana L.',
        'texto': 'Minha leitura favorita do mês ganhou cinco estrelas! ⭐',
        'hora': '15:10',
        'eu': false,
      },
    ],
    'spoilers': [],
    'indicações': [],
    'leitura do mês': [],
  };

  @override
  void dispose() {
    mensagemController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  void trocarCanal(String canal) {
    setState(() {
      canalAtual = canal;
    });
  }

  void enviarMensagem() {
    final texto = mensagemController.text.trim();

    if (texto.isEmpty) return;

    final agora = TimeOfDay.now();
    final hora =
        '${agora.hour.toString().padLeft(2, '0')}:'
        '${agora.minute.toString().padLeft(2, '0')}';

    setState(() {
      mensagens[canalAtual]!.add({
        'autor': 'Você',
        'texto': texto,
        'hora': hora,
        'eu': true,
      });
    });

    mensagemController.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _cabecalho(),
        _listaCanais(),
        _tituloCanal(),
        Expanded(child: _listaMensagens()),
        _campoMensagem(),
      ],
    );
  }

  Widget _cabecalho() {
    return Container(
      width: double.infinity,
      color: AppColors.beige,
      padding: const EdgeInsets.fromLTRB(20, 25, 20, 20),
      child: Column(
        children: [
          Text(
            '✦ COMUNIDADE LONTRINOS ✦',
            style: GoogleFonts.inter(
              fontSize: 10,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
              color: AppColors.orange,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Nosso cantinho\nde conversas',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 29,
              fontWeight: FontWeight.bold,
              height: 1.2,
              color: AppColors.burgundy,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Compartilhe suas leituras, descubra histórias '
            'e converse com outros apaixonados por livros.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 12,
              height: 1.6,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _listaCanais() {
    return Container(
      color: AppColors.beigeLight,
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: SizedBox(
        height: 40,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          itemCount: canais.length,
          separatorBuilder: (context, index) {
            return const SizedBox(width: 8);
          },
          itemBuilder: (context, index) {
            final canal = canais[index];
            final selecionado = canal == canalAtual;

            return InkWell(
              onTap: () => trocarCanal(canal),
              borderRadius: BorderRadius.circular(25),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: selecionado
                      ? AppColors.burgundy
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: selecionado
                        ? AppColors.burgundy
                        : AppColors.yellow,
                  ),
                ),
                child: Text(
                  '# $canal',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: selecionado
                        ? AppColors.yellow
                        : AppColors.burgundy,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _tituloCanal() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 15,
      ),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(color: Color(0xFFF0DFCC)),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.beige,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.tag,
              color: AppColors.orange,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  canalAtual,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: AppColors.burgundy,
                  ),
                ),
                Text(
                  'Espaço para compartilhar histórias',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.auto_awesome,
            color: AppColors.orange,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _listaMensagens() {
    final lista = mensagens[canalAtual]!;

    if (lista.isEmpty) {
      return Container(
        color: AppColors.beigeLight,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.forum_outlined,
                  size: 55,
                  color: AppColors.orange,
                ),
                const SizedBox(height: 15),
                Text(
                  'Comece uma conversa!',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: AppColors.burgundy,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Ainda não há mensagens neste canal.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      color: AppColors.beigeLight,
      child: ListView.builder(
        key: ValueKey(canalAtual),
        controller: scrollController,
        padding: const EdgeInsets.all(16),
        itemCount: lista.length,
        itemBuilder: (context, index) {
          final mensagem = lista[index];
          return _cartaoMensagem(mensagem);
        },
      ),
    );
  }

  Widget _cartaoMensagem(Map<String, dynamic> mensagem) {
    final bool eu = mensagem['eu'] == true;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: eu
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!eu) ...[
            CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.yellow,
              child: Text(
                (mensagem['autor'] as String)
                    .substring(0, 1)
                    .toUpperCase(),
                style: GoogleFonts.playfairDisplay(
                  fontWeight: FontWeight.bold,
                  color: AppColors.burgundy,
                ),
              ),
            ),
            const SizedBox(width: 9),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: eu
                    ? AppColors.burgundy
                    : AppColors.white,
                borderRadius: BorderRadius.circular(16),
                border: eu
                    ? null
                    : Border.all(
                        color: const Color(0xFFF0DFCC),
                      ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mensagem['autor'] as String,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: eu
                          ? AppColors.yellow
                          : AppColors.burgundy,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    mensagem['texto'] as String,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      height: 1.5,
                      color: eu
                          ? AppColors.white
                          : AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      mensagem['hora'] as String,
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        color: eu
                            ? AppColors.textLight
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (eu) ...[
            const SizedBox(width: 9),
            const CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.orange,
              child: Icon(
                Icons.person,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _campoMensagem() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFF0DFCC)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: mensagemController,
                minLines: 1,
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
                onSubmitted: (_) => enviarMensagem(),
                decoration: InputDecoration(
                  hintText: 'Escreva sua mensagem...',
                  hintStyle: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                  filled: true,
                  fillColor: AppColors.beigeLight,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Material(
              color: AppColors.burgundy,
              borderRadius: BorderRadius.circular(50),
              child: InkWell(
                borderRadius: BorderRadius.circular(50),
                onTap: enviarMensagem,
                child: const Padding(
                  padding: EdgeInsets.all(13),
                  child: Icon(
                    Icons.send_rounded,
                    color: AppColors.yellow,
                    size: 21,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
