import 'package:flutter/material.dart';

class Praktikum13Spacing extends StatefulWidget {
  const Praktikum13Spacing({super.key});

  @override
  State<Praktikum13Spacing> createState() => _Praktikum13SpacingState();
}

class _Praktikum13SpacingState extends State<Praktikum13Spacing> {
  final TextEditingController teksPertamaController = TextEditingController();
  final TextEditingController teksKeduaController = TextEditingController();

  // Variabel untuk kontrol jarak dinamis
  double _currentSpacing = 20.0;
  double _currentPadding = 20.0;

  @override
  void dispose() {
    teksPertamaController.dispose();
    teksKeduaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text(
          'Spacing & Padding',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoSection(),
            const SizedBox(height: 32),

            // Kontrol Interaktif
            _buildControlPanel(),
            const SizedBox(height: 32),

            // Input Fields
            _buildTextField(
              teksPertamaController,
              'Teks Atas',
              Icons.align_vertical_top_rounded,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              teksKeduaController,
              'Teks Bawah',
              Icons.align_vertical_bottom_rounded,
            ),

            const SizedBox(height: 40),
            const Text(
              "Live Preview:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
            const SizedBox(height: 12),

            // HASIL TAMPILAN DENGAN SPACING DINAMIS
            _buildPreviewCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Mengatur White Space',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Padding mengatur jarak di DALAM elemen, sedangkan SizedBox mengatur jarak di LUAR/ANTAR elemen.',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildControlPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          _buildSliderRow(
            'Padding',
            _currentPadding,
            (val) => setState(() => _currentPadding = val),
          ),
          const Divider(),
          _buildSliderRow(
            'SizedBox',
            _currentSpacing,
            (val) => setState(() => _currentSpacing = val),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderRow(
    String label,
    double value,
    Function(double) onChanged,
  ) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(
          child: Slider(
            value: value,
            min: 0,
            max: 100,
            activeColor: Colors.blueAccent,
            onChanged: onChanged,
          ),
        ),
        Text(
          value.toInt().toString(),
          style: const TextStyle(fontFamily: 'monospace'),
        ),
      ],
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        suffixIcon: IconButton(
          icon: const Icon(Icons.clear_rounded),
          onPressed: () => setState(() => controller.clear()),
        ),
      ),
      onChanged: (_) => setState(() {}),
    );
  }

  Widget _buildPreviewCard() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Colors.blueAccent, width: 2),
      ),
      child: Padding(
        padding: EdgeInsets.all(_currentPadding), // PADDING DINAMIS
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTextItem(
              teksPertamaController.text.isEmpty
                  ? 'Teks Pertama'
                  : teksPertamaController.text,
              true,
            ),

            // SIZEDBOX DINAMIS
            SizedBox(height: _currentSpacing),

            _buildTextItem(
              teksKeduaController.text.isEmpty
                  ? 'Teks Kedua'
                  : teksKeduaController.text,
              false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextItem(String text, bool isPrimary) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isPrimary ? Colors.blue.shade50 : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          fontWeight: isPrimary ? FontWeight.bold : FontWeight.normal,
          color: isPrimary ? Colors.blue.shade700 : Colors.black87,
        ),
      ),
    );
  }
}
