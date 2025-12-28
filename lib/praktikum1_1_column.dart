import 'package:flutter/material.dart';

class Praktikum11Column extends StatefulWidget {
  const Praktikum11Column({super.key});

  @override
  State<Praktikum11Column> createState() => _Praktikum11ColumnState();
}

class _Praktikum11ColumnState extends State<Praktikum11Column> {
  List<WidgetItem> items = [
    WidgetItem(
      title: 'Widget 1',
      subtitle: 'Langkah awal menyusun vertikal',
      icon: Icons.looks_one,
      color: const Color(0xFFF43F5E),
    ),
    WidgetItem(
      title: 'Widget 2',
      subtitle: 'Item diletakkan di bawah item 1',
      icon: Icons.looks_two,
      color: const Color(0xFFFB7185),
    ),
    WidgetItem(
      title: 'Widget 3',
      subtitle: 'Terus bertambah ke arah bawah',
      icon: Icons.looks_3,
      color: const Color(0xFFFDA4AF),
    ),
  ];

  // Helper untuk snackbar yang lebih cantik
  void _showCustomSnackBar(String message, IconData icon, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Text(message, style: const TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _addWidget() {
    setState(() {
      int newNumber = items.length + 1;
      items.add(
        WidgetItem(
          title: 'Widget $newNumber',
          subtitle: 'Eksplorasi elemen ke-$newNumber',
          icon: _getIconForNumber(newNumber),
          color: _getColorForNumber(newNumber),
        ),
      );
    });
    _showCustomSnackBar(
      'Widget baru berhasil ditambahkan!',
      Icons.add_task_rounded,
      const Color(0xFF10B981),
    );
  }

  void _editWidget(int index) {
    TextEditingController titleController = TextEditingController(
      text: items[index].title,
    );
    TextEditingController subtitleController = TextEditingController(
      text: items[index].subtitle,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          'Edit Informasi',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Judul Widget',
                filled: true,
                fillColor: Colors.grey.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: const Icon(Icons.edit_note_rounded),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: subtitleController,
              decoration: InputDecoration(
                labelText: 'Deskripsi',
                filled: true,
                fillColor: Colors.grey.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: const Icon(Icons.description_outlined),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                items[index].title = titleController.text;
                items[index].subtitle = subtitleController.text;
              });
              Navigator.pop(context);
              _showCustomSnackBar(
                'Data diperbarui',
                Icons.check_circle_outline,
                Colors.blueAccent,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF43F5E),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Simpan', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _deleteWidget(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Hapus Widget?'),
        content: const Text('Data yang dihapus tidak dapat dikembalikan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              setState(() => items.removeAt(index));
              Navigator.pop(context);
              _showCustomSnackBar(
                'Widget telah dihapus',
                Icons.delete_sweep_outlined,
                Colors.redAccent,
              );
            },
            child: const Text(
              'Hapus',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForNumber(int number) {
    List<IconData> icons = [
      Icons.star,
      Icons.rocket_launch,
      Icons.favorite,
      Icons.bolt,
      Icons.eco,
    ];
    return icons[number % icons.length];
  }

  Color _getColorForNumber(int number) {
    List<Color> colors = [
      const Color(0xFFF43F5E),
      const Color(0xFF8B5CF6),
      const Color(0xFF3B82F6),
      const Color(0xFF10B981),
    ];
    return colors[number % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Materi Column',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        surfaceTintColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF43F5E).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${items.length} Items',
                  style: const TextStyle(
                    color: Color(0xFFF43F5E),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: items.isEmpty ? _buildEmptyState() : _buildList(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addWidget,
        backgroundColor: const Color(0xFF1E293B),
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text(
          'Tambah Data',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.layers_clear_outlined,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          const Text(
            'List Kosong',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const Text(
            'Mulai dengan menambahkan widget baru',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildList() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _buildInfoBoard(),
        const SizedBox(height: 32),
        const Text(
          "Daftar Widget (Vertikal)",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 16),
        ...items.asMap().entries.map(
          (entry) => _buildItemCard(entry.value, entry.key),
        ),
        const SizedBox(height: 80), // Padding bawah agar tidak tertutup FAB
      ],
    );
  }

  Widget _buildInfoBoard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF43F5E), Color(0xFFFB7185)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF43F5E).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline_rounded, color: Colors.white, size: 32),
          SizedBox(height: 16),
          Text(
            'Konsep Utama',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Column menyusun anak-anaknya (children) secara tegak lurus dari atas ke bawah. Sangat cocok untuk form atau list informasi.',
            style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildItemCard(WidgetItem item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: item.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(item.icon, color: item.color),
        ),
        title: Text(
          item.title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          item.subtitle,
          style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () => _editWidget(index),
              icon: const Icon(
                Icons.edit_outlined,
                size: 20,
                color: Colors.blueGrey,
              ),
            ),
            IconButton(
              onPressed: () => _deleteWidget(index),
              icon: const Icon(
                Icons.delete_outline_rounded,
                size: 20,
                color: Colors.redAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Model tetap sama
class WidgetItem {
  String title;
  String subtitle;
  IconData icon;
  Color color;
  WidgetItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}
