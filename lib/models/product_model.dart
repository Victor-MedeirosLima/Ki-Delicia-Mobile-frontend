class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String image;
  final String categoria;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.categoria,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['nome'],
      description: json['descricao'],
      price: (json['preco'] as num).toDouble(),
      image: json['urlImagem'] ?? '',
      categoria: json['categoriaProduto']?.toString().toLowerCase() ?? '',
    );
  }
}
