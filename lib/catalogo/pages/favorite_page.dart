import 'package:flutter/material.dart';
import '../models/product.dart';

class FavoritePage extends StatelessWidget {
  final List<Product> favorites;
  final void Function(Product) onToggleFavorite;

  const FavoritePage({
    super.key,
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: favorites.isEmpty
          ? const Center(child: Text('Nenhum item favoritado '))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final p = favorites[index];

                return Card(
                  child: ListTile(
                    leading: Image.network(
                      p.imageUrl,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(p.nome),
                    subtitle: Text(p.descricao),
                    trailing: IconButton(
                      icon: const Icon(Icons.favorite, color: Colors.red),
                      onPressed: () => onToggleFavorite(p),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
