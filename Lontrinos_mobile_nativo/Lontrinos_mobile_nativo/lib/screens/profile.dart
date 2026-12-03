
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ui/style/color.dart';
import '../services/api_service.dart';
import 'login.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int abaAtual = 0;

  String nome = ApiService.usuario['nome']?.toString() ?? 'Leitor';
  String usuario = ApiService.usuario['apelido']?.toString() ?? ''; 
  String biografia = ApiService.usuario['bio']?.toString() ?? ''; 
  String email = ApiService.usuario['email']?.toString() ?? ''; 

  final List<String> abas = [
    'Minha estante',
    'Resenhas',
    'Pedidos',
    'Assinatura',
  ];

  void editarPerfil() {
    final nomeController = TextEditingController(text: nome);
    final usuarioController = TextEditingController(text: usuario);
    final bioController = TextEditingController(text: biografia);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.beige,
          title: Text(
            'Editar perfil',
            style: GoogleFonts.playfairDisplay(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: AppColors.burgundy,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nomeController,
                  decoration: const InputDecoration(
                    labelText: 'Nome',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: usuarioController,
                  decoration: const InputDecoration(
                    labelText: 'Nome de usuário',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: bioController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Biografia',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (nomeController.text.trim().isEmpty) return;

                try {
                  final u = await ApiService.request('/leitores/perfil', method: 'PUT', body: {'nome':nomeController.text.trim(),'apelido':usuarioController.text.trim(),'bio':bioController.text.trim()});
                  if(u is Map) ApiService.usuario.addAll(Map<String,dynamic>.from(u));
                } catch(e) { if(mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(e.toString()))); return; }
                if(!mounted || !dialogContext.mounted) return;
                setState(() {
                  nome = nomeController.text.trim();
                  usuario = usuarioController.text.trim();
                  biografia = bioController.text.trim();
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    ).then((_) {
      nomeController.dispose();
      usuarioController.dispose();
      bioController.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.beige,
      appBar: AppBar(
        title: Text(
          'Meu perfil',
          style: GoogleFonts.playfairDisplay(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.yellow,
          ),
        ),
        backgroundColor: AppColors.burgundy,
        foregroundColor: AppColors.yellow,
      ),
      body: ListView(
        children: [
          _cabecalho(),
          _informacoes(),
          _estatisticas(),
          _abas(),
          _conteudoAba(),
          const SizedBox(height: 35),
        ],
      ),
    );
  }

  Widget _cabecalho() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 35, 22, 45),
      decoration: const BoxDecoration(
        color: AppColors.burgundy,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.yellow,
                width: 2,
              ),
            ),
            child: const CircleAvatar(
              radius: 52,
              backgroundColor: AppColors.beige,
              child: Icon(
                Icons.person_outline,
                size: 60,
                color: AppColors.orange,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            nome,
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: AppColors.beige,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            usuario,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: AppColors.yellow,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            biografia,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              height: 1.6,
              color: AppColors.textLight,
            ),
          ),
          const SizedBox(height: 22),
          OutlinedButton.icon(
            onPressed: editarPerfil,
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.yellow,
              side: const BorderSide(
                color: AppColors.yellow,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 25,
                vertical: 13,
              ),
            ),
            icon: const Icon(Icons.edit_outlined, size: 18),
            label: const Text('Editar perfil'),
          ),
        ],
      ),
    );
  }

  Widget _informacoes() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 25, 18, 15),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: _decoracaoCard(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Minhas informações',
              style: GoogleFonts.playfairDisplay(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: AppColors.burgundy,
              ),
            ),
            const SizedBox(height: 18),
            _linhaInformacao(Icons.person_outline, 'Nome', nome),
            const Divider(height: 25),
            _linhaInformacao(Icons.alternate_email, 'Usuário', usuario),
            const Divider(height: 25),
            _linhaInformacao(Icons.email_outlined, 'E-mail', email),
          ],
        ),
      ),
    );
  }

  Widget _linhaInformacao(
    IconData icone,
    String titulo,
    String valor,
  ) {
    return Row(
      children: [
        Icon(
          icone,
          color: AppColors.orange,
          size: 23,
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                valor,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.burgundy,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _estatisticas() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 5, 18, 25),
      child: Row(
        children: [
          _estatistica('0', 'Livros', Icons.menu_book_outlined),
          const SizedBox(width: 10),
          _estatistica('0', 'Resenhas', Icons.rate_review_outlined),
          const SizedBox(width: 10),
          _estatistica('0', 'Pedidos', Icons.shopping_bag_outlined),
        ],
      ),
    );
  }

  Widget _estatistica(
    String numero,
    String titulo,
    IconData icone,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 5,
        ),
        decoration: _decoracaoCard(),
        child: Column(
          children: [
            Icon(
              icone,
              color: AppColors.orange,
              size: 25,
            ),
            const SizedBox(height: 9),
            Text(
              numero,
              style: GoogleFonts.playfairDisplay(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: AppColors.burgundy,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              titulo,
              style: GoogleFonts.inter(
                fontSize: 11,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _abas() {
    return SizedBox(
      height: 45,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: abas.length,
        separatorBuilder: (context, index) {
          return const SizedBox(width: 8);
        },
        itemBuilder: (context, index) {
          final selecionada = abaAtual == index;

          return InkWell(
            onTap: () {
              setState(() => abaAtual = index);
            },
            borderRadius: BorderRadius.circular(25),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 17,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: selecionada
                    ? AppColors.burgundy
                    : AppColors.white,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: selecionada
                      ? AppColors.burgundy
                      : AppColors.yellow,
                ),
              ),
              child: Text(
                abas[index],
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: selecionada
                      ? AppColors.yellow
                      : AppColors.burgundy,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _conteudoAba() {
    switch (abaAtual) {
      case 0:
        return _conteudoVazio(
          Icons.auto_stories_outlined,
          'Minha estante',
          'Seus livros e suas leituras aparecerão aqui.',
        );
      case 1:
        return _conteudoVazio(
          Icons.rate_review_outlined,
          'Minhas resenhas',
          'Você ainda não publicou nenhuma resenha.',
        );
      case 2:
        return _conteudoVazio(
          Icons.shopping_bag_outlined,
          'Meus pedidos',
          'Seus pedidos da lojinha aparecerão aqui.',
        );
      default:
        return _assinatura();
    }
  }

  Widget _conteudoVazio(
    IconData icone,
    String titulo,
    String descricao,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 22,
          vertical: 40,
        ),
        decoration: _decoracaoCard(),
        child: Column(
          children: [
            Icon(
              icone,
              size: 55,
              color: AppColors.orange,
            ),
            const SizedBox(height: 18),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: GoogleFonts.playfairDisplay(
                fontSize: 23,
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
      ),
    );
  }

  Widget _assinatura() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 0),
      child: Container(
        padding: const EdgeInsets.all(25),
        decoration: _decoracaoCard(),
        child: Column(
          children: [
            const Icon(
              Icons.workspace_premium_outlined,
              size: 55,
              color: AppColors.orange,
            ),
            const SizedBox(height: 15),
            Text(
              'Minha assinatura',
              style: GoogleFonts.playfairDisplay(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppColors.burgundy,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Nenhuma assinatura vinculada.',
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              'Conheça os planos disponíveis na aba Planos.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 12,
                height: 1.6,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration _decoracaoCard() {
    return BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: AppColors.yellow.withValues(alpha: 0.7),
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.burgundy.withValues(alpha: 0.06),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}
