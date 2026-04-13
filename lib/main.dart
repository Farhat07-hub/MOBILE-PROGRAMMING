import 'package:flutter/material.dart';
import 'ui/produk_form.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Belajar Flutter',
      home: Produkform(), 
      debugShowCheckedModeBanner: true,
    );
  }
}