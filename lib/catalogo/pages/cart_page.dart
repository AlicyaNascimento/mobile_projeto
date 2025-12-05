import 'package:flutter/material.dart';
import '../models/product.dart';

class CartPage extends StatefulWidget {
  final List<Product> cartItems;
  final void Function(Product) onRemoveItem;

  const CartPage({
    super.key,
    required this.cartItems,
    required this.onRemoveItem,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFFA8275);

    // calcula valores
    final double subtotal = widget.cartItems.fold(
      0.0,
      (soma, item) => soma + item.preco * item.quantidade,
    );
    const double frete = 15.0;
    final double total = subtotal + frete;

    return Scaffold(
      appBar: AppBar(
        title: Text('Carrinho (${widget.cartItems.length} itens)'),
      ),
      body: widget.cartItems.isEmpty
          ? const Center(child: Text('Seu carrinho está vazio 🛒'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        item.imageUrl,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(item.nome),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.descricao),
                        const SizedBox(height: 4),
                        Text('Qtd: ${item.quantidade}'),
                        Text(
                          'Total item: R\$ ${(item.preco * item.quantidade).toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: Colors.blueAccent,
                          ),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                int novaQuantidade = item.quantidade;
                                return AlertDialog(
                                  title: const Text('Editar Quantidade'),
                                  content: TextField(
                                    keyboardType: TextInputType.number,
                                    decoration: const InputDecoration(
                                      labelText: 'Nova Quantidade',
                                    ),
                                    onChanged: (value) {
                                      novaQuantidade =
                                          int.tryParse(value) ??
                                          item.quantidade;
                                    },
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text('Cancelar'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        if (novaQuantidade > 0) {
                                          setState(() {
                                            item.quantidade = novaQuantidade;
                                          });
                                          Navigator.of(context).pop();
                                        }
                                      },
                                      child: const Text('Salvar'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.redAccent,
                          ),
                          onPressed: () => widget.onRemoveItem(item),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      // resumo embaixo
      bottomNavigationBar: widget.cartItems.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: Colors.black12)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _resumoLinha('Subtotal', subtotal),
                  _resumoLinha('Frete', frete),
                  const SizedBox(height: 6),
                  _resumoLinha('Total', total, negrito: true),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Simulação: pedido finalizado com sucesso!',
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'Finalizar compra',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _resumoLinha(String titulo, double valor, {bool negrito = false}) {
    final style = TextStyle(
      fontSize: 14,
      fontWeight: negrito ? FontWeight.bold : FontWeight.normal,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(titulo, style: style),
        Text('R\$ ${valor.toStringAsFixed(2)}', style: style),
      ],
    );
  }
}
