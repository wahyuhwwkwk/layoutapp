import 'package:flutter/material.dart';

class Praktikum12Row extends StatefulWidget {
  const Praktikum12Row({super.key});

  @override
  State<Praktikum12Row> createState() => _Praktikum12RowState();
}

class _Praktikum12RowState extends State<Praktikum12Row> {
  List<IconItem> icons = [
    IconItem(
      icon: Icons.home_rounded,
      label: 'Beranda',
      color: const Color(0xFFF59E0B),
    ),
    IconItem(
      icon: Icons.favorite_rounded,
      label: 'Suka',
      color: const Color(0xFFEF4444),
    ),
    IconItem(
      icon: Icons.settings_suggest_rounded,
      label: 'Setelan',
      color: const Color(0xFF6366F1),
    ),
  ];

  final List<Map<String, dynamic>> availableIcons = [
    {'icon': Icons.home, 'name': 'Home'},
    {'icon': Icons.star, 'name': 'Bintang'},
    {'icon': Icons.rocket_launch, 'name': 'Roket'},
    {'icon': Icons.bolt, 'name': 'Kilat'},
    {'icon': Icons.shopping_bag, 'name': 'Tas'},
    {'icon': Icons.person, 'name': 'User'},
  ];

  void _addIcon() {
    setState(() {
      int nextIdx = icons.length + 1;
      icons.add(
        IconItem(
          icon: Icons.add_reaction_rounded,
          label: 'Item $nextIdx',
          color: Colors.teal,
        ),
      );
    });
  }

  void _editLabel(int index) {
    TextEditingController controller = TextEditingController(
      text: icons[index].label,
    );
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Ubah Label'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: 'Nama icon...',
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => icons[index].label = controller.text);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E293B),
            ),
            child: const Text('Simpan', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFCFB),
      appBar: AppBar(
        title: const Text(
          'Materi Row',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
      ),
      body: Column(
        children: [
          _buildHeader(),
          const SizedBox(height: 40),
          _buildHorizontalScrollArea(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addIcon,
        backgroundColor: const Color(0xFF1E293B),
        icon: const Icon(Icons.add_circle_outline, color: Colors.white),
        label: const Text(
          'Tambah Icon',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      margin: const EdgeInsets.all(24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.swap_horizontal_circle_outlined,
            color: Colors.white,
            size: 40,
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sumbu Horizontal',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Gunakan Row untuk navigasi atau kategori yang menyamping.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalScrollArea() {
    if (icons.isEmpty) return const Center(child: Text("Klik + untuk memulai"));

    return SizedBox(
      height: 200, // Menentukan tinggi area Row agar bisa discroll
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: icons.length,
        itemBuilder: (context, index) {
          final item = icons[index];
          return Container(
            width: 150,
            margin: const EdgeInsets.only(right: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: item.color.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: item.color.withOpacity(0.1),
                  child: Icon(item.icon, color: item.color, size: 30),
                ),
                const SizedBox(height: 16),
                Text(
                  item.label,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () => _editLabel(index),
                      icon: const Icon(Icons.edit_outlined, size: 18),
                    ),
                    IconButton(
                      onPressed: () => setState(() => icons.removeAt(index)),
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.red,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class IconItem {
  IconData icon;
  String label;
  Color color;
  IconItem({required this.icon, required this.label, required this.color});
}
