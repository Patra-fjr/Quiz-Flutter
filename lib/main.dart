import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/calculator_screen.dart';
import 'screens/portofolio_screen.dart';
import 'screens/prayer_screen.dart';

void main() {
  runApp(const SelfManagementApp());
}

class SelfManagementApp extends StatelessWidget {
  const SelfManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Self Management App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Tema warna baru: Midnight Blue & Cyan
        primaryColor: const Color(0xFF1A1B41),
        scaffoldBackgroundColor: const Color(0xFFF4F7FC), // Background abu-abu kebiruan yang sangat soft
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A1B41),
          secondary: const Color(0xFF00E5FF),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto', // Pastikan font terlihat clean
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    CalculatorScreen(),
    PortofolioScreen(),
    PrayerScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      // Membuat gaya Bottom Nav yang lebih modern (Floating effect)
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF1A1B41).withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            elevation: 0,
            selectedItemColor: const Color(0xFF00B4D8), // Warna Cyan menyala
            unselectedItemColor: Colors.grey.shade400,
            showSelectedLabels: true,
            showUnselectedLabels: false, // Hanya munculkan teks pada menu yang aktif
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.space_dashboard_outlined), activeIcon: Icon(Icons.space_dashboard_rounded), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.calculate_outlined), activeIcon: Icon(Icons.calculate_rounded), label: 'Calc'),
              BottomNavigationBarItem(icon: Icon(Icons.work_outline), activeIcon: Icon(Icons.work_rounded), label: 'Projects'),
              BottomNavigationBarItem(icon: Icon(Icons.access_time), activeIcon: Icon(Icons.access_time_filled), label: 'Prayer'),
            ],
          ),
        ),
      ),
    );
  }
}