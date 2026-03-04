import 'package:flutter/material.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/cart_repository.dart';

// Provider/Notifier: jembatan antara domain dan UI 
// Menggunakan CartRepository, bukan langsung manipulasi data [cite: 609]
class CartProvider extends ChangeNotifier {
  final CartRepository repository;

  // Dependency Injection melalui constructor [cite: 612, 613]
  CartProvider({required this.repository});

  // Mengambil data dari repository [cite: 616]
  List<Product> get items => repository.getCartItems();

  void addItem(Product product) {
    repository.addItem(product); // [cite: 618]
    notifyListeners(); // KUNCI: Memberitahu UI untuk rebuild [cite: 619]
  }

  void removeAll() {
    repository.removeAllItems(); // [cite: 622]
    notifyListeners(); // [cite: 623]
  }

  // Fungsi pengecekan status item [cite: 624]
  bool isInCart(String productId) => repository.isItemInCart(productId);
}