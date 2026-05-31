import 'product_model.dart';

class CartItem {
  final Product product;
  int quantidade;

  CartItem({
    required this.product,
    this.quantidade = 1,
  });

  double get subtotal => product.price * quantidade;
}
