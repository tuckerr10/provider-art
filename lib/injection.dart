import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/cart/data/repositories/cart_repository_impl.dart';
import 'features/cart/presentation/providers/cart_provider.dart';
import 'main.dart';

// Fungsi untuk mengatur semua dependency
Widget buildApp() {
  // 1. Inisialisasi Repository
  final cartRepository = CartRepositoryImpl();

  // 2. Bungkus MyApp dengan Provider yang sudah disuntikkan repository
  return ChangeNotifierProvider(
    create: (context) => CartProvider(repository: cartRepository),
    child: const MyApp(),
  );
}