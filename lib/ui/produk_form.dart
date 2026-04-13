// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'produk_detail.dart';

class Produkform extends StatefulWidget {
  const Produkform({super.key});
  @override
  _Produkformstate createState() => _Produkformstate();
}

class _Produkformstate extends State<Produkform> {
  final _kodeProdukController = TextEditingController();
  final _namaProdukController = TextEditingController();
  final _hargaProdukController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Produk')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _textboxkodeProduk(),
            _textboxnamaProduk(),
            _textboxHargaProduk(),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }

  TextField _textboxkodeProduk() {
    return TextField(
      decoration: InputDecoration(labelText: "Kode Produk"),
      controller: _kodeProdukController, // 2. Pasang controller
    );
  }

  TextField _textboxnamaProduk() {
    return TextField(
      decoration: InputDecoration(labelText: "Nama Produk"),
      controller: _namaProdukController, // 2. Pasang controller
    );
  }

  TextField _textboxHargaProduk() {
    return TextField(
      decoration: InputDecoration(labelText: "Harga Produk"),
      controller: _hargaProdukController, // 2. Pasang controller
      keyboardType: TextInputType.number, // Opsional: Munculkan keyboard angka
    );
  }

  ElevatedButton _tombolSimpan() {
    return ElevatedButton(
      child: Text('Simpan'),
      onPressed: () {
        // 3. Logika pindah halaman sambil membawa data
        String kodeProduk = _kodeProdukController.text;
        String namaProduk = _namaProdukController.text;
        int harga = int.parse(_hargaProdukController.text); // Ubah teks ke angka

        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => ProdukDetail(
            kodeProduk: kodeProduk,
            namaProduk: namaProduk,
            harga     : harga,
          ),
        ));
      },
    );
  }
}