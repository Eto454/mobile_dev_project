import 'package:flutter/material.dart';
import 'package:mobile_dev_project/pages/products_list_page.dart';
import 'package:pocketbase/pocketbase.dart';

// ใช้ 127.0.0.1 เพราะเรารันบน Chrome (เว็บ)
final pb = PocketBase('http://127.0.0.1:8090');

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Manager',
      debugShowCheckedModeBanner: false, // เอาป้าย Debug ออก
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 1,
        ),
      ),
      home: const ProductsListPage(),
    );
  }
}