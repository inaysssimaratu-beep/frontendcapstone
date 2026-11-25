
import 'dart:async';
import 'package:flutter/material.dart';
import '../navigation/main_navigation.dart';

class FinishScreen extends StatefulWidget {
  const FinishScreen({super.key});

  @override
  State<FinishScreen> createState() => _FinishScreenState();
}

class _FinishScreenState extends State<FinishScreen> {
  final String message =
      'Mantap selesai mari mulai\nperjalanan belajar anda';

  int currentCharacter = 0;
  Timer? typingTimer;

  @override
  void initState() {
    super.initState();
    startTyping();
  }

  void startTyping() {
    typingTimer = Timer.periodic(
      const Duration(milliseconds: 45),
      (timer) {
        if (currentCharacter < message.length) {
          if (!mounted) return;

          setState(() {
            currentCharacter++;
          });
        } else {
          timer.cancel();
        }
      },
    );
  }

  void nextPage() {
    // Tampilkan seluruh tulisan jika animasi belum selesai.
    if (currentCharacter < message.length) {
      typingTimer?.cancel();

      setState(() {
        currentCharacter = message.length;
      });

      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const MainNavigation(),
      ),
    );
  }

  @override
  void dispose() {
    typingTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF6F8FC),
              Color(0xFF252B38),
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: [
                  // Pesan Nola dengan efek mengetik.
                  Positioned(
                    left: 40,
                    top: constraints.maxHeight * 0.36,
                    child: Container(
                      width: 254,
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        message.substring(0, currentCharacter),
                        style: const TextStyle(
                          color: Color(0xFF202B45),
                          fontSize: 18,
                          fontFamily: 'Poppins',
                          height: 1.15,
                        ),
                      ),
                    ),
                  ),

                  // Maskot Nola.
                  Positioned(
                    left: 25,
                    top: constraints.maxHeight * 0.47,
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/nola_husky.png',
                        width: 130,
                        height: 125,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // Tombol Next.
                  Positioned(
                    left: 15,
                    right: 15,
                    bottom: 12,
                    child: SizedBox(
                      height: 40,
                      child: ElevatedButton(
                        onPressed: nextPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4D6BD4),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        child: const Text(
                          'next',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Arimo',
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
