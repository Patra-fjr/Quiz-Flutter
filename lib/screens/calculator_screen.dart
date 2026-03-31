import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  
  double _bmiResult = 0.0;
  String _bmiStatus = '';
  Color _statusColor = Colors.grey;
  bool _hasCalculated = false;

  void _calculateBMI() {
    double? height = double.tryParse(_heightController.text);
    double? weight = double.tryParse(_weightController.text);

    if (height != null && weight != null && height > 0) {
      double heightInMeter = height / 100;
      double bmi = weight / (heightInMeter * heightInMeter);
      
      String status;
      Color color;
      
      // Logika untuk menentukan status dan warna dinamis
      if (bmi < 18.5) {
        status = "Underweight";
        color = Colors.orangeAccent;
      } else if (bmi >= 18.5 && bmi <= 24.9) {
        status = "Normal Range";
        color = const Color(0xFF00B4D8); // Cyan untuk Normal
      } else if (bmi >= 25 && bmi <= 29.9) {
        status = "Overweight";
        color = Colors.orangeAccent;
      } else {
        status = "Obese";
        color = Colors.redAccent;
      }

      setState(() {
        _bmiResult = bmi;
        _bmiStatus = status;
        _statusColor = color;
        // Trigger animasinya
        _hasCalculated = true; 
      });
      
      FocusScope.of(context).unfocus();
    } else {
      // Notifikasi bergaya modern kalau input salah
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please enter valid height and weight!'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC), // Tema background selaras
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Color(0xFF1A1B41)),
        title: const Text(
          'Calculator',
          style: TextStyle(color: Color(0xFF1A1B41), fontWeight: FontWeight.bold, fontSize: 16),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(), // Efek mantul saat di-scroll
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Health\nAtelier.',
              style: TextStyle(
                fontSize: 36, 
                fontWeight: FontWeight.w900, 
                height: 1.1, 
                color: Color(0xFF1A1B41),
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Monitor your physical equilibrium with our minimal diagnostic tools.',
              style: TextStyle(color: Colors.grey.shade600, height: 1.5, fontSize: 14),
            ),
            const SizedBox(height: 32),

            // Input Tinggi
            _buildInputField(
              controller: _heightController,
              label: 'DIMENSIONS',
              hint: 'Height (cm)',
              icon: Icons.height_rounded,
            ),
            const SizedBox(height: 24),
            
            // Input Berat
            _buildInputField(
              controller: _weightController,
              label: 'MASS',
              hint: 'Weight (kg)',
              icon: Icons.monitor_weight_rounded,
            ),
            const SizedBox(height: 40),

            // Tombol Kalkulasi Modern
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A1B41),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  elevation: 8,
                  shadowColor: const Color(0xFF1A1B41).withOpacity(0.3),
                ),
                onPressed: _calculateBMI,
                child: const Text(
                  'Calculate Result',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // CARD HASIL DENGAN ANIMASI
            AnimatedOpacity(
              opacity: _hasCalculated ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOutCubic,
                // Efek melayang dari bawah (50px) ke posisi awal (0)
                transform: Matrix4.translationValues(0, _hasCalculated ? 0 : 50, 0),
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: _statusColor.withOpacity(0.3), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: _statusColor.withOpacity(0.15),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'CURRENT INDEX', 
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.5),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          _bmiResult.toStringAsFixed(1),
                          style: TextStyle(fontSize: 64, fontWeight: FontWeight.w900, color: _statusColor),
                        ),
                        const SizedBox(width: 4),
                        const Text('kg/m²', style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    
                    // Status Badge Dinamis
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: _statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.monitor_heart_outlined, color: _statusColor, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            _bmiStatus.toUpperCase(),
                            style: TextStyle(
                              color: _statusColor,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 120), // Spasi kosong untuk Bottom Nav
          ],
        ),
      ),
    );
  }

  // Widget custom biar Textfield-nya rapi dan estetik
  Widget _buildInputField({required TextEditingController controller, required String label, required String hint, required IconData icon}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.06),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1A1B41)),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey.shade400, fontWeight: FontWeight.normal),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
              prefixIcon: Icon(icon, color: const Color(0xFF00B4D8)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            ),
          ),
        ),
      ],
    );
  }
}