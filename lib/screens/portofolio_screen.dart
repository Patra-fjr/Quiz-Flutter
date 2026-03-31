import 'package:flutter/material.dart';

class PortofolioScreen extends StatelessWidget {
  const PortofolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC), // Background selaras dengan tema baru
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Color(0xFF1A1B41)),
        title: const Text(
          'Portfolio',
          style: TextStyle(
            color: Color(0xFF1A1B41),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text(
              'Featured Works',
              style: TextStyle(
                fontSize: 32, 
                fontWeight: FontWeight.bold, 
                color: Color(0xFF1A1B41), 
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'A curated selection of digital experiences and technical solutions built with modern frameworks.',
              style: TextStyle(color: Colors.grey.shade600, height: 1.5, fontSize: 14),
            ),
            const SizedBox(height: 32),

            // Proyek 1: CodeIgniter 4
            _buildPortfolioCard(
              title: 'Web App Management',
              techStack: ['PHP', 'CodeIgniter 4', 'MySQL'],
              description: 'Aplikasi manajemen data berbasis web dengan arsitektur MVC yang solid dan antarmuka responsif.',
              imageUrl: 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?q=80&w=600&auto=format&fit=crop',
            ),
            
            // Proyek 2: Spring Boot
            _buildPortfolioCard(
              title: 'Academic REST API',
              techStack: ['Java', 'Spring Boot', 'RESTful'],
              description: 'Layanan backend tangguh untuk memproses data akademik dengan struktur endpoint yang aman dan terukur.',
              imageUrl: 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?q=80&w=600&auto=format&fit=crop',
            ),

            // Proyek 3: Docker
            _buildPortfolioCard(
              title: 'Microservices Environment',
              techStack: ['Docker', 'DevOps', 'Containers'],
              description: 'Implementasi environment deployment menggunakan container untuk memastikan efisiensi dan skalabilitas sistem.',
              imageUrl: 'https://images.unsplash.com/photo-1605745341112-85968b19335b?q=80&w=600&auto=format&fit=crop',
            ),
            
            // Spasi ekstra di bawah agar konten terakhir tidak tertutup Bottom Nav yang melayang
            const SizedBox(height: 120), 
          ],
        ),
      ),
    );
  }

  // Widget Helper untuk mencetak Card modern
  Widget _buildPortfolioCard({
    required String title,
    required List<String> techStack,
    required String description,
    required String imageUrl,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A1B41).withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar dengan Overlay Gradient
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: Stack(
              children: [
                Image.network(
                  imageUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                // Efek gelap transparan dari bawah gambar ke atas
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        const Color(0xFF1A1B41).withOpacity(0.8),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Konten Teks dan Tombol
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1A1B41)),
                ),
                const SizedBox(height: 16),
                
                // Deretan Badge Teknologi (Otomatis menyesuaikan isi List)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: techStack.map((tech) => _buildTechChip(tech)).toList(),
                ),
                
                const SizedBox(height: 16),
                Text(
                  description,
                  style: TextStyle(color: Colors.grey.shade600, height: 1.6, fontSize: 14),
                ),
                const SizedBox(height: 24),
                
                // Tombol Modern
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF4F7FC), // Warna abu-abu kebiruan
                      foregroundColor: const Color(0xFF00B4D8), // Teks Cyan
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      // Aksi ketika tombol ditekan
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('View Details', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward_rounded, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // Widget khusus untuk membuat desain Badge Teknologi
  Widget _buildTechChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF00B4D8).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF00B4D8).withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF00B4D8),
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}