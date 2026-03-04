import 'package:flutter/material.dart';

// 1. STATE MODEL (BUSINESS LOGIC)
class CartModel extends ChangeNotifier {
  // Data privat agar tidak bisa dimanipulasi langsung dari luar
  final List<String> _items = [];

  // Getter untuk mengakses data dari luar secara aman
  List<String> get items => _items;

  // Fungsi untuk menambah item ke keranjang
  void add(String itemName) {
    _items.add(itemName);
    
    // KUNCI: Memberitahu UI untuk update/rebuild!
    notifyListeners(); // 
  }

  // Fungsi untuk menghapus semua isi keranjang
  void removeAll() {
    _items.clear();
    
    // Dipanggil setiap ada perubahan state
    notifyListeners(); // 
  }
}