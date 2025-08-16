import 'package:flutter/material.dart';
import 'package:parkir/screen/map_screen.dart';
import 'package:parkir/screen/riwayat_screen.dart';

import '../screen/bayar_screen.dart';
import '../screen/dashboard_screen.dart';

class NavigatorScreen extends StatefulWidget {
  const NavigatorScreen({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _NavigatorScreenState createState() => _NavigatorScreenState();
}

class _NavigatorScreenState extends State<NavigatorScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const RiwayatScreen(),
    const BayarScreen(),
    const MapScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (int index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: '', // Teks kosong
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: '', // Teks kosong
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.wallet),
            label: '', // Teks kosong
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            label: '', // Teks kosong
          ),
        ],
        selectedItemColor: Colors.white, // Warna teks item yang dipilih
        unselectedItemColor: Colors.grey, // Warna teks item yang tidak dipilih
      ),
    );
  }
}
