
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ui/style/color.dart';
import 'screens/home.dart';
import 'screens/chat.dart';
import 'screens/loja.dart';
import 'screens/clube.dart';
import 'screens/planos.dart';
import 'screens/profile.dart';
import 'screens/sobre.dart';
import 'screens/livros.dart';
import 'screens/resenhas.dart';

class NavigationMenu extends StatefulWidget {
  const NavigationMenu({super.key});

  @override
  State<NavigationMenu> createState() => _NavigationMenuState();
}

class _NavigationMenuState extends State<NavigationMenu> {
  int paginaAtual = 0;

  final List<Widget> paginas = const [
    HomeScreen(),
    ChatScreen(),
    LojaScreen(),
    ClubeScreen(),
    PlanosScreen(),
  ];

  final List<String> nomes = [
    'Início',
    'Chat',
    'Loja',
    'Clube',
    'Planos',
  ];

  void mudarPagina(int index) {
    setState(() {
      paginaAtual = index;
    });
  }

  void abrirPerfil() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProfileScreen(),
      ),
    );
  }

  void abrirSobre() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SobreScreen(),
      ),
    );
  }

  void selecionarMenu(int index) {
    Navigator.pop(context);
    mudarPagina(index);
  }

  void abrirPaginaExtra(Widget pagina) {
    Navigator.pop(context);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => pagina,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.beige,

      appBar: AppBar(
        backgroundColor: AppColors.burgundy,
        foregroundColor: AppColors.yellow,
        elevation: 0,
        titleSpacing: 5,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/images/lontrinoslogo.png',
                width: 36,
                height: 36,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.auto_stories,
                    color: AppColors.yellow,
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lontrinos',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: AppColors.yellow,
                  ),
                ),
                Text(
                  'CLUBE DO LIVRO',
                  style: GoogleFonts.inter(
                    fontSize: 8,
                    letterSpacing: 2,
                    color: AppColors.beige,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Meu perfil',
            onPressed: abrirPerfil,
            icon: const Icon(
              Icons.account_circle_outlined,
              color: AppColors.yellow,
              size: 27,
            ),
          ),
          const SizedBox(width: 5),
        ],
      ),

      drawer: _menuLateral(),

      body: IndexedStack(
        index: paginaAtual,
        children: paginas,
      ),

      bottomNavigationBar: NavigationBar(
        height: 75,
        backgroundColor: AppColors.beigeLight,
        indicatorColor: AppColors.yellow,
        selectedIndex: paginaAtual,
        onDestinationSelected: mudarPagina,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Chat',
          ),
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Loja',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Clube',
          ),
          NavigationDestination(
            icon: Icon(Icons.star_outline),
            selectedIcon: Icon(Icons.star),
            label: 'Planos',
          ),
        ],
      ),
    );
  }

  Widget _menuLateral() {
    return Drawer(
      backgroundColor: AppColors.beige,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: AppColors.burgundy,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 65,
                  height: 65,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: AppColors.beige,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Image.asset(
                    'assets/images/lontrinoslogo.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.auto_stories,
                        color: AppColors.burgundy,
                        size: 35,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Lontrinos',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: AppColors.yellow,
                  ),
                ),
                Text(
                  'Seu universo literário',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: AppColors.beige,
                  ),
                ),
              ],
            ),
          ),

          _itemMenu(
            Icons.home_outlined,
            'Início',
            () => selecionarMenu(0),
          ),
          _itemMenu(Icons.auto_stories_outlined, 'Livros', () => abrirPaginaExtra(const LivrosScreen())),
          _itemMenu(Icons.rate_review_outlined, 'Resenhas', () => abrirPaginaExtra(const ResenhasScreen())),
          _itemMenu(
            Icons.chat_bubble_outline,
            'Chat',
            () => selecionarMenu(1),
          ),
          _itemMenu(
            Icons.storefront_outlined,
            'Loja',
            () => selecionarMenu(2),
          ),
          _itemMenu(
            Icons.menu_book_outlined,
            'Clube do Livro',
            () => selecionarMenu(3),
          ),
          _itemMenu(
            Icons.star_outline,
            'Planos',
            () => selecionarMenu(4),
          ),

          const Divider(
            color: AppColors.yellow,
            indent: 18,
            endIndent: 18,
          ),

          _itemMenu(
            Icons.person_outline,
            'Meu perfil',
            () => abrirPaginaExtra(const ProfileScreen()),
          ),
          _itemMenu(
            Icons.info_outline,
            'Sobre nós',
            () => abrirPaginaExtra(const SobreScreen()),
          ),
        ],
      ),
    );
  }

  Widget _itemMenu(
    IconData icone,
    String titulo,
    VoidCallback aoClicar,
  ) {
    return ListTile(
      leading: Icon(
        icone,
        color: AppColors.burgundy,
      ),
      title: Text(
        titulo,
        style: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.burgundy,
        ),
      ),
      onTap: aoClicar,
    );
  }
}
