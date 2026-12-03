
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ui/style/color.dart';

class LojaScreen extends StatefulWidget {
  const LojaScreen({super.key});

  @override
  State<LojaScreen> createState() => _LojaScreenState();
}

class _LojaScreenState extends State<LojaScreen> {
  String categoria = 'Todos';
  String pesquisa = '';

  final Map<int, int> carrinho = {};
  final Set<int> favoritos = {};
  final imagens = ['marcador.png','caneca.png','moletom.png','almofada.png'];

  final List<Map<String, dynamic>> produtos = [
    {
      'nome': 'Marca-páginas Lontrinos',
      'descricao': 'Um detalhe especial para suas leituras.',
      'preco': 12.90,
      'categoria': 'Papelaria',
      'icone': Icons.bookmark_rounded,
    },
    {
      'nome': 'Caneca Lontrinos',
      'descricao': 'Para acompanhar seu café e seu livro.',
      'preco': 39.90,
      'categoria': 'Acessórios',
      'icone': Icons.coffee_rounded,
    },
    {
      'nome': 'Moletom Lontrinos',
      'descricao': 'Conforto para os melhores momentos.',
      'preco': 119.90,
      'categoria': 'Vestuário',
      'icone': Icons.checkroom_rounded,
    },
    {
      'nome': 'Almofada Literária',
      'descricao': 'Deixe seu cantinho ainda mais aconchegante.',
      'preco': 49.90,
      'categoria': 'Decoração',
      'icone': Icons.weekend_rounded,
    },
  ];

  String dinheiro(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  int get quantidadeTotal {
    return carrinho.values.fold(0, (total, qtd) => total + qtd);
  }

  double get valorTotal {
    double total = 0;
    carrinho.forEach((indice, quantidade) {
      total += (produtos[indice]['preco'] as double) * quantidade;
    });
    return total;
  }

  void adicionar(int indice) {
    setState(() {
      carrinho[indice] = (carrinho[indice] ?? 0) + 1;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${produtos[indice]['nome']} adicionado!'),
        backgroundColor: AppColors.burgundy,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void remover(int indice) {
    setState(() {
      final quantidade = carrinho[indice] ?? 0;

      if (quantidade <= 1) {
        carrinho.remove(indice);
      } else {
        carrinho[indice] = quantidade - 1;
      }
    });
  }

  void abrirCarrinho() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.beige,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, atualizarModal) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.60,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Meu carrinho',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 27,
                                fontWeight: FontWeight.bold,
                                color: AppColors.burgundy,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const Divider(),
                      Expanded(
                        child: carrinho.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.shopping_bag_outlined,
                                      size: 65,
                                      color: AppColors.orange,
                                    ),
                                    const SizedBox(height: 15),
                                    Text(
                                      'Seu carrinho está vazio!',
                                      style: GoogleFonts.playfairDisplay(
                                        fontSize: 20,
                                        color: AppColors.burgundy,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : ListView(
                                children: carrinho.keys.map((indice) {
                                  final produto = produtos[indice];
                                  final quantidade = carrinho[indice]!;

                                  return Card(
                                    color: AppColors.white,
                                    child: Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Row(
                                        children: [
                                          Icon(
                                            produto['icone'] as IconData,
                                            size: 35,
                                            color: AppColors.orange,
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  produto['nome'] as String,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: AppColors.burgundy,
                                                  ),
                                                ),
                                                Text(
                                                  dinheiro(
                                                    produto['preco'] as double,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () {
                                              remover(indice);
                                              atualizarModal(() {});
                                            },
                                            icon: const Icon(
                                              Icons.remove_circle_outline,
                                            ),
                                          ),
                                          Text('$quantidade'),
                                          IconButton(
                                            onPressed: () {
                                              adicionar(indice);
                                              atualizarModal(() {});
                                            },
                                            icon: const Icon(
                                              Icons.add_circle_outline,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                      ),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppColors.burgundy,
                            ),
                          ),
                          Text(
                            dinheiro(valorTotal),
                            style: GoogleFonts.inter(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                              color: AppColors.orange,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: carrinho.isEmpty
                              ? null
                              : () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'O pagamento ainda não está disponível.',
                                      ),
                                    ),
                                  );
                                },
                          child: const Text('Finalizar compra'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final encontrados = produtos.asMap().entries.where((item) {
      final produto = item.value;
      final correspondeCategoria =
          categoria == 'Todos' || produto['categoria'] == categoria;

      final correspondePesquisa = (produto['nome'] as String)
          .toLowerCase()
          .contains(pesquisa.toLowerCase());

      return correspondeCategoria && correspondePesquisa;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.beige,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _cabecalho()),
          SliverToBoxAdapter(child: _filtros()),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 35),
            sliver: encontrados.isEmpty
                ? const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(35),
                      child: Center(
                        child: Text('Nenhum produto encontrado.'),
                      ),
                    ),
                  )
                : SliverLayoutBuilder(
                    builder: (context, constraints) {
                      final largura = constraints.crossAxisExtent;
                      final colunas = largura < 340 ? 1 : 2;

                      return SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: colunas,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 15,
                          mainAxisExtent: 315,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final item = encontrados[index];
                            return _cartaoProduto(item.key, item.value);
                          },
                          childCount: encontrados.length,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _cabecalho() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 30, 22, 28),
      decoration: const BoxDecoration(
        color: AppColors.burgundy,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          Text(
            '✦ LOJINHA LONTRINOS ✦',
            style: GoogleFonts.inter(
              fontSize: 11,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
              color: AppColors.yellow,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Um pedacinho do\nnosso universo',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              height: 1.2,
              color: AppColors.beige,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Produtos especiais para quem ama livros, '
            'histórias e momentos aconchegantes.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              height: 1.6,
              color: AppColors.textLight,
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: abrirCarrinho,
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.yellow,
              side: const BorderSide(color: AppColors.yellow),
            ),
            icon: const Icon(Icons.shopping_bag_outlined),
            label: Text('Meu carrinho ($quantidadeTotal)'),
          ),
        ],
      ),
    );
  }

  Widget _filtros() {
    final categorias = [
      'Todos',
      'Papelaria',
      'Acessórios',
      'Vestuário',
      'Decoração',
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 25, 16, 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nossos produtos',
            style: GoogleFonts.playfairDisplay(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: AppColors.burgundy,
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            onChanged: (valor) {
              setState(() => pesquisa = valor);
            },
            decoration: const InputDecoration(
              hintText: 'Buscar produtos...',
              prefixIcon: Icon(
                Icons.search,
                color: AppColors.burgundy,
              ),
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 43,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categorias.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final nome = categorias[index];
                final selecionado = categoria == nome;

                return ChoiceChip(
                  label: Text(nome),
                  selected: selecionado,
                  onSelected: (_) {
                    setState(() => categoria = nome);
                  },
                  selectedColor: AppColors.burgundy,
                  backgroundColor: AppColors.white,
                  labelStyle: TextStyle(
                    color: selecionado
                        ? AppColors.yellow
                        : AppColors.burgundy,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  side: const BorderSide(
                    color: AppColors.yellow,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartaoProduto(int indice, Map<String, dynamic> produto) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.yellow.withValues(alpha: 0.7),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.burgundy.withValues(alpha: 0.07),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 125,
            color: AppColors.beigeLight,
            child: Stack(
              children: [
                Center(
                  child: Image.asset('assets/images/${imagens[indice]}', fit: BoxFit.contain),
                ),
                Positioned(right: 4, top: 4, child: IconButton(onPressed: () => setState(() { if(!favoritos.add(indice)) favoritos.remove(indice); }), icon: Icon(favoritos.contains(indice) ? Icons.favorite : Icons.favorite_border, color: AppColors.burgundy))),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.yellow,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      produto['categoria'] as String,
                      style: const TextStyle(
                        fontSize: 9,
                        color: AppColors.burgundy,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    produto['nome'] as String,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.burgundy,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    produto['descricao'] as String,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      height: 1.4,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    dinheiro(produto['preco'] as double),
                    style: GoogleFonts.inter(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.orange,
                    ),
                  ),
                  const SizedBox(height: 9),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => adicionar(indice),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 11),
                        minimumSize: Size.zero,
                      ),
                      child: const Text(
                        'Adicionar',
                        style: TextStyle(fontSize: 11),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
