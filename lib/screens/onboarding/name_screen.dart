
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'study_time_screen.dart';

class NameScreen extends StatefulWidget {
  const NameScreen({super.key});

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen> {
  static const Color primaryBlue = Color(0xFF4D6BD4);
  static const Color darkBlue = Color(0xFF202B45);

  final TextEditingController nameController =
      TextEditingController();

  final String message = 'Kamu biasa di panggil apa?';

  int currentCharacter = 0;
  Timer? typingTimer;

  bool get isTyping => currentCharacter < message.length;

  @override
  void initState() {
    super.initState();
    startTyping();
  }

  void startTyping() {
    typingTimer?.cancel();

    typingTimer = Timer.periodic(
      const Duration(milliseconds: 45),
      (timer) {
        if (!mounted) return;

        setState(() {
          currentCharacter++;
        });

        if (currentCharacter >= message.length) {
          timer.cancel();
        }
      },
    );
  }

  void handleNext() {
    if (isTyping) {
      typingTimer?.cancel();

      setState(() {
        currentCharacter = message.length;
      });

      return;
    }

    final name = nameController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Masukkan nama kamu terlebih dahulu'),
        ),
      );
      return;
    }

    debugPrint('Nama pengguna: $name');

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const StudyTimeScreen(),
      ),
    );
  }
  @override
  void dispose() {
    typingTimer?.cancel();
    nameController.dispose();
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
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 65),

                      // Mascot and question bubble
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ClipOval(
                            child: Image.asset(
                              'assets/images/husky_mikir.png',
                              width: 34,
                              height: 34,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(width: 7),

                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(3),
                              ),
                              child: Text(
                                message.substring(
                                  0,
                                  currentCharacter,
                                ),
                                style: GoogleFonts.arimo(
                                  color: darkBlue,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 48),

                      // Name Input
                      Container(
                        height: 40,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xFF929BA8),
                              Color(0xFF393C42),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: Colors.white,
                            width: 0.8,
                          ),
                        ),
                        child: TextField(
                          controller: nameController,
                          textCapitalization:
                              TextCapitalization.words,
                          style: GoogleFonts.arimo(
                            color: const Color(0xFFFBF1E2),
                            fontSize: 16,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Masukkan nama kamu',
                            hintStyle: GoogleFonts.arimo(
                              color: const Color(0xFFFBF1E2),
                              fontSize: 16,
                            ),
                            contentPadding:
                                const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Next Button
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  19,
                  10,
                  19,
                  12,
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: handleNext,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: Text(
                      'Next',
                      style: GoogleFonts.arimo(
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
