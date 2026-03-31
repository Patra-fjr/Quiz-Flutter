import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PrayerScreen extends StatefulWidget {
  const PrayerScreen({super.key});

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen> {
  late Future<Map<String, dynamic>> _prayerTimes;

  @override
  void initState() {
    super.initState();
    _prayerTimes = fetchPrayerSchedule();
  }

  Future<Map<String, dynamic>> fetchPrayerSchedule() async {
    // Kita gunakan API public yang sudah terbukti 100% jalan
    DateTime now = DateTime.now();
    String year = now.year.toString();
    String month = now.month.toString().padLeft(2, '0');
    String day = now.day.toString().padLeft(2, '0');

    // ID 1301 adalah Kota Jakarta
    final url = Uri.parse('https://api.myquran.com/v2/sholat/jadwal/1301/$year/$month/$day');
    
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        return jsonResponse['data']['jadwal'];
      } else {
        throw Exception('Gagal mengambil data dari API public');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan koneksi internet atau CORS');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC), // Background abu-abu kebiruan modern
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Color(0xFF1A1B41)),
        title: const Text(
          'Prayer Times',
          style: TextStyle(
            color: Color(0xFF1A1B41),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _prayerTimes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF00B4D8)),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  'Error:\n${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.redAccent),
                ),
              ),
            );
          } else if (snapshot.hasData) {
            final jadwal = snapshot.data!;
            
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 16),
                  
                  // KARTU HEADER MODERN
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1A1B41), Color(0xFF00B4D8)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00B4D8).withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'TODAY\'S PRAYER TIMES',
                          style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1),
                        ),
                        const SizedBox(height: 16),
                        const Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.white, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Jakarta, Indonesia',
                              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          jadwal['tanggal'] ?? '-', // Disesuaikan dengan struktur API MyQuran
                          style: const TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // LIST JADWAL
                  Expanded(
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      children: [
                        _buildTimeCard('Imsak', jadwal['imsak'], Icons.nights_stay_outlined),
                        _buildTimeCard('Subuh', jadwal['subuh'], Icons.wb_twilight_rounded),
                        _buildTimeCard('Terbit', jadwal['terbit'], Icons.wb_sunny_outlined),
                        _buildTimeCard('Dzuhur', jadwal['dzuhur'], Icons.wb_sunny_rounded),
                        _buildTimeCard('Ashar', jadwal['ashar'], Icons.cloud_outlined),
                        _buildTimeCard('Maghrib', jadwal['maghrib'], Icons.nights_stay_outlined),
                        _buildTimeCard('Isya', jadwal['isya'], Icons.nights_stay_rounded),
                        const SizedBox(height: 100), 
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
          return const Center(child: Text('Tidak ada data jadwal tersedia.'));
        },
      ),
    );
  }

  Widget _buildTimeCard(String name, String? time, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF00B4D8).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: const Color(0xFF00B4D8), size: 20),
              ),
              const SizedBox(width: 16),
              Text(
                name,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1A1B41)),
              ),
            ],
          ),
          Text(
            time ?? '--:--',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A1B41)),
          ),
        ],
      ),
    );
  }
}