import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../models/product_model.dart';
import '../widgets/product_card.dart';
import '../services/api_service.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  List<Product> products = [];
  bool loading = true;
  String categoriaSelecionada = 'todos';

  final categorias = const [
    {'label': 'Todos',      'value': 'todos',      'icon': Icons.fastfood},
    {'label': 'Pizza',      'value': 'pizza',      'icon': Icons.local_pizza},
    {'label': 'Bebida',     'value': 'bebida',     'icon': Icons.local_drink},
  ];

  List<Product> get produtosFiltrados {
    if (categoriaSelecionada == 'todos') return products;
    return products.where((p) => p.categoria == categoriaSelecionada).toList();
  }

  @override
  void initState() {
    super.initState();
    carregarProdutos();
  }

  Future<void> carregarProdutos() async {
    try {
      final response = await ApiService.getProdutos();
      setState(() {
        products = response.map<Product>((e) => Product.fromJson(e)).toList();
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao carregar produtos: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cardápio'),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, _) => Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () => Navigator.pushNamed(context, '/cart'),
                ),
                if (cart.totalItens > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: Colors.red,
                      child: Text(
                        '${cart.totalItens}',
                        style: const TextStyle(fontSize: 11, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // BARRA DE FILTRO
                Container(
                  height: 56,
                  color: Colors.white,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    itemCount: categorias.length,
                    itemBuilder: (context, index) {
                      final cat = categorias[index];
                      final selecionado =
                          categoriaSelecionada == cat['value'];
                      return GestureDetector(
                        onTap: () => setState(() =>
                            categoriaSelecionada = cat['value'] as String),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: selecionado
                                ? Colors.deepOrange
                                : Colors.grey[100],
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: selecionado
                                  ? Colors.deepOrange
                                  : Colors.grey[300]!,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                cat['icon'] as IconData,
                                size: 16,
                                color: selecionado
                                    ? Colors.white
                                    : Colors.grey[700],
                              ),
                              const SizedBox(width: 6),
                              Text(
                                cat['label'] as String,
                                style: TextStyle(
                                  color: selecionado
                                      ? Colors.white
                                      : Colors.grey[700],
                                  fontWeight: selecionado
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // LISTA FILTRADA
                Expanded(
                  child: produtosFiltrados.isEmpty
                      ? const Center(
                          child: Text(
                            'Nenhum produto nessa categoria',
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          itemCount: produtosFiltrados.length,
                          itemBuilder: (_, index) {
                            final produto = produtosFiltrados[index];
                            return ProductCard(
                              product: produto,
                              onAdd: () {
                                context.read<CartProvider>().addItem(produto);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${produto.name} adicionado!'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
