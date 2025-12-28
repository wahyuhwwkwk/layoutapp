import 'package:flutter/material.dart';
// Tetap gunakan import kamu
import 'praktikum1_1_column.dart';
import 'praktikum1_2_row.dart';
import 'praktikum1_3_spacing.dart';
import 'praktikum1_4_container.dart';
import 'praktikum1_5_expanded.dart';
import 'praktikum1_6_mini_project.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Layout App',
      theme: ThemeData(
        useMaterial3: true,
        // Menggunakan font sistem yang lebih bersih
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          primary: const Color(0xFF4F46E5), // Indigo yang lebih vibrant
          brightness: Brightness.light,
        ),
      ),
      home: const MenuPraktikum(),
    );
  }
}

class MenuPraktikum extends StatelessWidget {
  const MenuPraktikum({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.indigo.shade50, Colors.white, Colors.blue.shade50],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            physics: const BouncingScrollPhysics(),
            children: [
              _buildHeader(),
              const SizedBox(height: 32),
              _buildMenuCard(
                context,
                '1.1 Column',
                'Menyusun widget secara vertikal',
                Icons.view_column_rounded,
                Colors.blue,
                const Praktikum11Column(),
              ),
              _buildMenuCard(
                context,
                '1.2 Row',
                'Menyusun widget secara horizontal',
                Icons.view_stream_rounded,
                Colors.orange,
                const Praktikum12Row(),
              ),
              _buildMenuCard(
                context,
                '1.3 Spacing',
                'Mengatur jarak antar komponen',
                Icons.space_bar_rounded,
                Colors.green,
                const Praktikum13Spacing(),
              ),
              _buildMenuCard(
                context,
                '1.4 Container',
                'Eksplorasi box dekorasi & margin',
                Icons.layers_rounded,
                Colors.indigo,
                const Praktikum14Container(),
              ),
              _buildMenuCard(
                context,
                '1.5 Expanded',
                'Optimasi ruang yang tersedia',
                Icons.aspect_ratio_rounded,
                Colors.purple,
                const Praktikum15Expanded(),
              ),
              _buildMenuCard(
                context,
                '1.6 Mini Project',
                'Implementasi form pendaftaran',
                Icons.auto_awesome_motion_rounded,
                Colors.teal,
                const Praktikum16MiniProject(),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  "Flutter Layout v1.0",
                  style: TextStyle(
                    color: Colors.grey.withOpacity(0.5),
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.indigo.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            "👋 Selamat Datang, Wahyu!",
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF4F46E5),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Pilih Materi\nLayout Eksplorasi",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w900,
            height: 1.2,
            letterSpacing: -1,
            color: Color(0xFF1E293B),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => page),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Icon Section dengan Shadow Lembut
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(icon, color: color, size: 26),
                ),
                const SizedBox(width: 20),
                // Text Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade500,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                // Action Icon
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 14,
                  color: Colors.grey.shade300,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
