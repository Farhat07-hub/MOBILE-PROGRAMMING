import 'package:flutter/material.dart';

class ProdukDetail extends StatefulWidget {
  final String kodeProduk;
  final String namaProduk;
  final int harga;

  const ProdukDetail({
    super.key, // Menggunakan super parameter (lebih modern)
    required this.kodeProduk,
    required this.namaProduk,
    required this.harga,
  });

  @override
  State<ProdukDetail> createState() => _ProdukDetailState();
}

class _ProdukDetailState extends State<ProdukDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4, // Memberikan efek bayangan
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Card mengikuti tinggi konten
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfoRow("Kode Produk", widget.kodeProduk, Icons.qr_code),
                const Divider(), // Garis pemisah
                _buildInfoRow("Nama Produk", widget.namaProduk, Icons.shopping_bag),
                const Divider(),
                _buildInfoRow("Harga", "Rp ${widget.harga}", Icons.money),
                const SizedBox(height: 20),
                // Tombol aksi tambahan jika diperlukan
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Kembali"),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper widget agar kodingan lebih bersih dan tidak berulang
  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              Text(
                value,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}