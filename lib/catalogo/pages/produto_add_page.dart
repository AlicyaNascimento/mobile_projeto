import 'package:flutter/material.dart';
import '../../../catalogo/models/product.dart';

class ProdutoAddPage extends StatefulWidget {
  final void Function(Product) onAddProduct;

  const ProdutoAddPage({Key? key, required this.onAddProduct})
    : super(key: key);

  @override
  State<ProdutoAddPage> createState() => _ProdutoAddPageState();
}

class _ProdutoAddPageState extends State<ProdutoAddPage> {
  final _tituloController = TextEditingController();
  final _descricaoController = TextEditingController();
  final _precoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adicionar Produto')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _tituloController,
              decoration: const InputDecoration(labelText: 'Título'),
            ),
            TextField(
              controller: _descricaoController,
              decoration: const InputDecoration(labelText: 'Descrição'),
            ),
            TextField(
              controller: _precoController,
              decoration: const InputDecoration(labelText: 'Preço'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancelar'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                final titulo = _tituloController.text;
                final descricao = _descricaoController.text;
                final preco = double.tryParse(_precoController.text) ?? 0.0;

                if (titulo.isNotEmpty && descricao.isNotEmpty && preco > 0) {
                  widget.onAddProduct(
                    Product(
                      nome: titulo,
                      descricao: descricao,
                      preco: preco,
                      imageUrl: '',
                    ),
                  );
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _descricaoController.dispose();
    _precoController.dispose();
    super.dispose();
  }
}
