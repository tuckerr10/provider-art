import 'package:flutter/material.dart';
import 'core/routes/app_router.dart';
import 'injection.dart';

void main() {
  // Menjalankan aplikasi melalui fungsi buildApp di injection.dart [cite: 686]
  runApp(buildApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Katalog Makanan Clean Arch',
      // Mengambil rute dari AppRouter [cite: 558]
      initialRoute: AppRouter.catalog,
      routes: AppRouter.routes,
    );
  }
}