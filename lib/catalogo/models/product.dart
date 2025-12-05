class Product {
  final String nome;
  final String descricao;
  final double preco;
  final String imageUrl;
  bool isFavorite;
  int quantidade;
  bool inCart;

  Product({
    required this.nome,
    required this.descricao,
    required this.preco,
    required this.imageUrl,
    this.isFavorite = false,
    this.quantidade = 1,
    this.inCart = false,
  });

  // Para facilitar futuramente se quiser salvar no Firebase
  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'descricao': descricao,
      'preco': preco,
      'imageUrl': imageUrl,
      'isFavorite': isFavorite,
      'quantidade': quantidade,
      'inCart': inCart,
    };
  }

  // Para ler dados vindos do Firebase
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      nome: map['nome'],
      descricao: map['descricao'],
      preco: map['preco'].toDouble(),
      imageUrl: map['imageUrl'],
      isFavorite: map['isFavorite'] ?? false,
      quantidade: map['quantidade'] ?? 1,
      inCart: map['inCart'] ?? false,
    );
  }
}
