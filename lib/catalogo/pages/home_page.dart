import 'package:flutter/material.dart';
import '../models/product.dart';

class HomePage extends StatelessWidget {
  final List<Product> produtos;
  final void Function(Product) onAddToCart;
  final void Function(Product) onToggleFavorite;

  const HomePage({
    super.key,
    required this.produtos,
    required this.onAddToCart,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFFA8275);

    return Scaffold(
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.68,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: produtos.length,
        itemBuilder: (context, index) {
          final p = produtos[index];

          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                // IMAGEM + CORAÇÃO POR CIMA
                Expanded(
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                        child: SizedBox.expand(
                          child: Image.network(p.imageUrl, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: IconButton(
                          icon: Icon(
                            p.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: p.isFavorite ? Colors.red : Colors.white,
                          ),
                          onPressed: () => onToggleFavorite(p),
                        ),
                      ),
                    ],
                  ),
                ),

                // NOME / DESC / PREÇO
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.nome,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        p.descricao,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'R\$ ${p.preco.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                // QUANTIDADE + CARRINHO
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // quantidade (apenas visual por enquanto)
                      Row(
                        children: [
                          _roundButton('-', () {
                            // aqui só mexe no objeto, se quiser depois
                            if (p.quantidade > 1) {
                              p.quantidade--;
                            }
                          }),
                          Text(
                            '${p.quantidade}',
                            style: const TextStyle(fontSize: 13),
                          ),
                          _roundButton('+', () {
                            p.quantidade++;
                          }),
                        ],
                      ),

                      // botão carrinho
                      InkWell(
                        onTap: () => onAddToCart(p),
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: primaryColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.add_shopping_cart,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Implementar lógica para adicionar nova roupa
        },
        backgroundColor: primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _roundButton(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 22,
        height: 22,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          shape: BoxShape.circle,
        ),
        child: Center(child: Text(label, style: const TextStyle(fontSize: 14))),
      ),
    );
  }
}
