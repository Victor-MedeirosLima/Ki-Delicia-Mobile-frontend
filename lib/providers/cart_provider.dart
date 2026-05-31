import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../models/cart_item_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get totalItens => _items.fold(0, (sum, item) => sum + item.quantidade);

  double get total =>
      _items.fold(0, (sum, item) => sum + item.subtotal);

  void addItem(Product product) {
    final index = _items.indexWhere((i) => i.product.id == product.id);
    if (index >= 0) {
      _items[index].quantidade++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeItem(Product product) {
    final index = _items.indexWhere((i) => i.product.id == product.id);
    if (index >= 0) {
      if (_items[index].quantidade > 1) {
        _items[index].quantidade--;
      } else {
        _items.removeAt(index);
      }
    }
    notifyListeners();
  }

  void removeItemCompletamente(Product product) {
    _items.removeWhere((i) => i.product.id == product.id);
    notifyListeners();
  }

  void limpar() {
    _items.clear();
    notifyListeners();
  }

  // Converte para o formato esperado pela API: [{ 'produtoId': int, 'quantidade': int }]
  List<Map<String, dynamic>> toApiItens() {
    return _items
        .map((item) => {
              'produtoId': item.product.id,
              'quantidade': item.quantidade,
            })
        .toList();
  }
}
