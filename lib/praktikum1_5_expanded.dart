import 'package:flutter/material.dart';

class Praktikum15Expanded extends StatelessWidget {
  const Praktikum15Expanded({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Materi Expanded & Flex',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Bagian Atas: Pembagian Rata (Flex 1 semua)
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "1. Pembagian Rata (Flex: 1)",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 100,
            child: Row(
              children: [
                Expanded(child: _buildBox("A", Colors.red)),
                Expanded(child: _buildBox("B", Colors.green)),
                Expanded(child: _buildBox("C", Colors.blue)),
              ],
            ),
          ),

          const Divider(height: 40),

          // Bagian Bawah: Pembagian Rasio (Flex Berbeda)
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "2. Pembagian Rasio (Flex: 1, 2, 3)",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 100,
            child: Row(
              children: [
                // Mengambil 1 bagian
                Expanded(flex: 1, child: _buildBox("1/6", Colors.orange)),
                // Mengambil 2 bagian
                Expanded(flex: 2, child: _buildBox("2/6", Colors.purple)),
                // Mengambil 3 bagian (Paling besar)
                Expanded(flex: 3, child: _buildBox("3/6", Colors.pink)),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(24.0),
            child: Text(
              "Catatan: Expanded harus diletakkan langsung di dalam Row atau Column.",
              style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget untuk membuat kotak berwarna
  Widget _buildBox(String text, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
