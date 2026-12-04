
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

import '../home/home_screen.dart';
import '../chatbot/chatbot_screen.dart';
import '../tryout/tryout_screen.dart';
import '../profile/profile_screen.dart';
import '../camera/camera_page.dart';

import '../../widgets/bottom_navbar.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    ChatbotScreen(),
    TryoutScreen(),
    ProfileScreen(),
  ];

  // Membuka halaman kamera
  Future<void> openCamera() async {
    try {
      final cameras = await availableCameras();

      if (!mounted) return;

      if (cameras.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Kamera tidak ditemukan.'),
          ),
        );
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CameraPage(
            cameras: cameras,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal membuka kamera: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),

      // Tombol kamera disembunyikan pada halaman Tryout
      floatingActionButton: currentIndex == 2
          ? null
          : FloatingActionButton(
              onPressed: openCamera,
              backgroundColor:
                  const Color.fromARGB(255, 99, 99, 197),
              foregroundColor: Colors.white,
              elevation: 6,
              shape: const CircleBorder(),
              child: const Icon(
                Icons.camera_alt_rounded,
                size: 26,
              ),
            ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.endFloat,

      // Navigasi utama tetap empat menu
      bottomNavigationBar: SizedBox(
        height: 89,
        child: BottomNavbar(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}
