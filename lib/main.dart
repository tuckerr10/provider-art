import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_model.dart';

void main() {
  runApp(
    // Membungkus aplikasi dengan ChangeNotifierProvider 
    // agar State bisa diakses di mana saja [cite: 18, 35]
    ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Katalog Makanan',
      // Mendefinisikan rute halaman 
      initialRoute: '/',
      routes: {
        '/': (context) => const MyCatalog(),
        '/cart': (context) => const MyCart(),
      },
    );
  }
}

// 4. HALAMAN KATALOG
class MyCatalog extends StatelessWidget {
  const MyCatalog({super.key});

  @override
  Widget build(BuildContext context) {
    // Data produk sederhana [cite: 24]
    final products = ['Nasi Goreng', 'Sate Ayam', 'Es Teh', 'Ayam Bakar', 'Kopi'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Makanan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            // Berpindah ke rute /cart yang sudah kita siapkan 
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(products[index]),
            // Kita akan membuat widget AddButton di langkah selanjutnya 
            trailing: AddButton(item: products[index]),
          );
        },
      ),
    );
  }
}

// 5. WIDGET TOMBOL TAMBAH (MENGGUNAKAN PROVIDER)
class AddButton extends StatelessWidget {
  final String item;
  const AddButton({required this.item, super.key});

  @override
  Widget build(BuildContext context) {
    // context.select: hanya rebuild jika status item SPESIFIK ini berubah
    // Ini sangat bagus untuk optimasi performa [cite: 37, 39]
    final isInCart = context.select<CartModel, bool>(
      (cart) => cart.items.contains(item),
    );

    return TextButton(
      onPressed: isInCart
          ? null // Tombol mati jika sudah di keranjang
          : () {
              // context.read: memanggil fungsi TANPA rebuild widget ini [cite: 37]
              // Digunakan di dalam event handler seperti onPressed 
              context.read<CartModel>().add(item);
            },
      child: isInCart 
          ? const Icon(Icons.check, color: Colors.green) 
          : const Text('TAMBAH'),
    );
  }
}

// 6. HALAMAN KERANJANG
class MyCart extends StatelessWidget {
  const MyCart({super.key});

  @override
  Widget build(BuildContext context) {
    // context.watch membuat widget ini re-build tiap kali CartModel berubah
    var cart = context.watch<CartModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang Belanja')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context, index) => ListTile(
                leading: const Icon(Icons.fastfood),
                title: Text(cart.items[index]),
              ),
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: () => cart.removeAll(),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text(
                'Hapus Keranjang',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}