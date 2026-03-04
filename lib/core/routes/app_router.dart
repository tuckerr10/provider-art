import 'package:flutter/material.dart';
import '../../../features/cart/presentation/pages/catalog_page.dart';
import '../../../features/cart/presentation/pages/cart_page.dart';

class AppRouter {
  // Definisi nama rute sebagai konstanta agar tidak typo
  static const String catalog = '/';
  static const String cart = '/cart';

  // Map yang berisi daftar rute dan builder halamannya
  static Map<String, WidgetBuilder> get routes => {
        catalog: (context) => const CatalogPage(),
        cart: (context) => const CartPage(),
      };
}