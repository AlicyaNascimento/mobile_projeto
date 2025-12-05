import 'package:flutter/material.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  static const Color primaryColor = Color(0xFFFA8072);
  static const Color backgroundLight = Color(0xFFF8F8F8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundLight,
      appBar: AppBar(
        backgroundColor: backgroundLight,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Perfil',
          style: TextStyle(
            color: Color(0xFF333333),
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF333333)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Cabeçalho do usuário
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                CircleAvatar(
                  radius: 48,
                  backgroundImage: NetworkImage(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuA7G4aRzxTTYB7C6_dSk4u0Ix1IPNTvL8ep_ggbqrciDugFmT0gquGcLkWfCOLKysetz0MbIQ-eIgQsHqh_E4ulEzVMJZfZQnIWKWyKRZWqxyzFYE4oYWHnICh9hTS7e20n4EKB9zMybMUhO8M7sdlzSly_1c1iL-HpdEHMSiOp0kmjK2P78Eec7RA3su40wUD5K1237NQbg4G8lTro5Mkp5O69R_U2S0kL8u3eZ2iJwNfx1_NV3_pqWi3nAoPWB4GXkFG7FE2ValLd',
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Olá, Maria!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'maria.santos@email.com',
                  style: TextStyle(fontSize: 14, color: Color(0xFF8A8A8E)),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Meus pedidos / Rastrear
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.shopping_bag_outlined,
                      color: primaryColor,
                    ),
                    title: const Text('Meus Pedidos'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // TODO: navegação
                    },
                  ),
                  const Divider(height: 0),
                  ListTile(
                    leading: Icon(
                      Icons.location_searching,
                      color: primaryColor,
                    ),
                    title: const Text('Rastrear Pedido'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // TODO: navegação
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Conta
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.person_outline, color: primaryColor),
                    title: const Text('Informações Pessoais'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.home_outlined, color: primaryColor),
                    title: const Text('Endereços de Entrega'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.credit_card, color: primaryColor),
                    title: const Text('Métodos de Pagamento'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Notificações / Suporte
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.notifications_outlined,
                      color: primaryColor,
                    ),
                    title: const Text('Notificações'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.help_outline, color: primaryColor),
                    title: const Text('Ajuda & Suporte'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Sair
            Card(
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.logout, color: Colors.red),
                ),
                title: const Text(
                  'Sair',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: () {
                  // TODO: fazer logout
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
