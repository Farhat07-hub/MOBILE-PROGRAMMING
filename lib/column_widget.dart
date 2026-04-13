import 'package:flutter/material.dart';

class ColumnWidget extends StatelessWidget {
  const ColumnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Widget Row')),
      body: Row(
        // Menyejajarkan teks ke kiri
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Row 1', style: TextStyle(fontSize: 28)),
          Text('Row 2', style: TextStyle(fontSize: 28)),
          Text('Row 3', style: TextStyle(fontSize: 28)),
          Text('Row 4', style: TextStyle(fontSize: 28)),
        ],
      ),
    );
  }
}