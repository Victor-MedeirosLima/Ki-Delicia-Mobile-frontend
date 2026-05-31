import 'package:flutter/material.dart';
import '../view/login.dart';
import '../view/cadastro.dart';
import '../view/esqueci_senha.dart';
import '../view/home.dart';
import '../view/menu.dart';
import '../view/carrinho.dart';
import '../view/sobre.dart';
import '../view/pedidos.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (_) => const LoginScreen(),
    '/register': (_) => const RegisterScreen(),
    '/forgot': (_) => const ForgotPasswordScreen(),
    '/home': (_) => const HomeScreen(),
    '/menu': (_) => const MenuScreen(),
    '/cart': (_) => const CartScreen(),
    '/about': (_) => const AboutScreen(),
    '/pedidos': (_) => const PedidosScreen(),
  };
}
