import 'package:flutter/material.dart';
import '../catalogo/pages/home_page.dart';
import '../catalogo/pages/cart_page.dart';
import '../catalogo/pages/favorite_page.dart';
import '../catalogo/models/product.dart';
import '../catalogo/pages/produto_add_page.dart';
import '../perfil/pages/perfil_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _index = 0;

  // ---------------------------
  // LISTA DE PRODUTOS DO CATÁLOGO
  // ---------------------------
  late final List<Product> _produtos = [
    Product(
      nome: 'Top Performance Flex',
      descricao: 'Alta Sustentação',
      preco: 129.90,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAgORZXlTL2VrNIm8dKuBpjFCJMmnPlhZNwU5wAeUC_ghXqZJw4eEZUrQxZa7dDthcFEu6FLm3kI2jVWANXmFniKTgrhKFM6hy4SZR__7-ZKfAa6SsfWRTaj9oqXHc575u9sDERuTzL1AoxuzM5vtrws7pJdPRSMVwmNJhjJi-HIxJy1QkITJO5kQUT9XXpPcjzUbOWo57Nl-8Ti1u1FjSCSDFjVlKGIt0pRDSWhts3yhTMtUwDtE8dFlX4Fjixe_RXbyxvZjNzVuWE',
    ),
    Product(
      nome: 'Legging Essential',
      descricao: 'Toque Macio',
      preco: 189.90,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCK0mTMIiI-XuMtqSmneBVwkMgi9CkRlms90MQF6UNrDY2qi312KswUUPc-kNAi3OynBp1_KaNEUi5hZjbK420rTY33Qpl5fQ_ryGQe4mKUWbYS1j3MJQM322y9UH5JWKws11pZ-DsPFDi5r_XsBsKekt6SD1dhApqfvNtXUNpXv0poj2-f14hLE9X8EmL21j0YXCKHQj_aVRI1YKn2uWMspjaNKsvCnc62xawhHuZAmPFaTvMLBzA41R2OxI3b_aGivdoHOUouLwCX',
    ),
    Product(
      nome: 'Shorts Runner Pro',
      descricao: 'Leve e Respirável',
      preco: 99.90,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDf0O3Wixg-2Hid8j1B44xJzkx4B7ad-_rs9J5Ce7dMmYdPGuNN9pwm-BmttF-lMdJBGo55_8QAlGtRM6-HCRbNMm44rmDqeZmFl21rCdyhR9RU7bYB8Mz5kyX5KhsL9AeDRIPbN9Mzb7NmyVPLzKEaNbl9CIgvCK_Fk2NXd7m-VVo3JhfA0DdE_E-TIrTrrIYLUOTVqMx3A_dJz_PUAdQgMPW-n2LQdQ9TtVrHtKIrF4ArLAp4si98B62746mHy4SQpJgcN-NIp2pU',
    ),
    Product(
      nome: 'Camiseta Dry Fit',
      descricao: 'Anti-Odor',
      preco: 89.90,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAECvzxDbePMV3x6Y7luUpCj2BsvTVtYs098RqI0DZmE_Ect9nSyXYxTDwcy0kCJNARREuZaeb1uJQ4UxQ_iC-b-cyNW5IhgQo4NoV6MZMcwW7GmKAYKpvljDxDunf55x_HmGMLk0g687CK59F4H5clJNEclqSUBvrnFMvUBk5zp--mLCFUIRLq4Hlh4zmzlVGXn1V7P4lYdda3ZcQ-LOX1qOqeQYF5Rf97tOb2g6iPBnq0fIIQcKTT6hZ0z73jiaIKKBOBP9zCsLeS',
    ),
    Product(
      nome: 'Top Cruzado Impact',
      descricao: 'Design Moderno',
      preco: 139.90,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAfyYcbY4hoyyEWuq41rw67rcCs7IMniZ-rp0e7bnjGdp0F8B_ezbhxrpPLjyIBFJx4hUw4QJlNilnusOOb-lY4yjM-UquYti-dYENkP_0Y1spmQWMhV6pEOoHxXOQi51qDMnWAhHIXOZseqEfRfBuLSNZZTIkpclD85inhaZHakTmfEBmQ5cug2gyXgaUEtcDNkRF46HEzBpBVLDcqIniA_ve3n2nj94GUbl3ziBZow_e3wOrpE4YYOra2sUAcPmjW3qGCEkk5Qh8Z',
    ),
    Product(
      nome: 'Legging Sem Costura',
      descricao: 'Máximo Conforto',
      preco: 199.90,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDHNcpwNI85T4v8IwlLSYvYar0vICmOjjysFw2O6S4AsLS0Vrmde2qUvrbzw5QlA3ZlqM0r6HBLJzpCF06iQ-lP00xaR7pN73UVpUV4JvJsvmBVEamlouS5_POGsmxY6gTyOat6auyx1pfJ4EYzaJ2XN_31pmGCoXm_cWrmE_0JovAAeT9LG07lMYT6_8LPqoisN9jTqQANpsOPA2usxK5_Yg23o-7cJKq0MoVyJvRlvmWzY64J5oOtVLCTBryBHaTajrXEhEa5P7q3',
    ),
  ];

  // ---------------------------
  // LISTA DE ITENS NO CARRINHO
  // ---------------------------
  final List<Product> _cartItems = [];

  // ---------------------------
  // LISTA DE FAVORITOS
  // ---------------------------
  final List<Product> _favorites = [];

  // ADICIONAR AO CARRINHO
  void _addToCart(Product product) {
    setState(() {
      if (!_cartItems.contains(product)) {
        _cartItems.add(product);
      } else {
        product.quantidade++;
      }
      product.inCart = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.nome} adicionado ao carrinho'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  // REMOVER DO CARRINHO
  void _removeFromCart(Product p) {
    setState(() {
      _cartItems.remove(p);
      p.inCart = false;
      p.quantidade = 1;
    });
  }

  // FAVORITAR / DESFAVORITAR
  void _toggleFavorite(Product p) {
    setState(() {
      p.isFavorite = !p.isFavorite;

      if (p.isFavorite) {
        _favorites.add(p);
      } else {
        _favorites.remove(p);
      }
    });
  }

  // UI PRINCIPAL
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SafeArea(
        child: [
          HomePage(
            produtos: _produtos,
            onAddToCart: _addToCart,
            onToggleFavorite: _toggleFavorite,
          ),
          CartPage(cartItems: _cartItems, onRemoveItem: _removeFromCart),
          FavoritePage(
            favorites: _favorites,
            onToggleFavorite: _toggleFavorite,
          ),
          const PerfilPage(),
        ][_index],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) {
          setState(() => _index = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart),
            label: 'Carrinho',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favoritos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProdutoAddPage(
                onAddProduct: (product) {
                  setState(() {
                    _produtos.add(product);
                  });
                },
              ),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }

  // APP BAR
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      titleSpacing: 16,
      title: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFFFA8275), Color(0xFFD86C64)],
              ),
            ),
            child: const Center(
              child: Text(
                'B',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'BelaFit',
            style: TextStyle(
              color: Color(0xFF1C0E0D),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 12),
          child: Icon(Icons.search_rounded),
        ),
        Padding(
          padding: EdgeInsets.only(right: 16),
          child: Icon(Icons.notifications_none_rounded),
        ),
      ],
    );
  }
}
