import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'study_time_screen.dart';

class ReasonScreen extends StatefulWidget {
  const ReasonScreen({super.key});

  @override
  State<ReasonScreen> createState() => _ReasonScreenState();
}

class _ReasonScreenState extends State<ReasonScreen> {
  static const Color primaryBlue = Color(0xFF4D6BD4);
  static const Color darkBlue = Color(0xFF202B45);

  final List<String> reasons = [
    'pendidikan',
    'pekerjaan',
    'keseharian',
    'gabut',
    'nambah ilmu',
    'perjalanan',
    'lainya',
  ];

  final Set<String> selectedReasons = {};

  final String message = 'Apa tujuan kamu belajar bahasa inggris';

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

    typingTimer = Timer.periodic(const Duration(milliseconds: 45), (timer) {
      if (!mounted) return;

      setState(() {
        currentCharacter++;
      });

      if (currentCharacter >= message.length) {
        timer.cancel();
      }
    });
  }

  void toggleReason(String reason) {
    setState(() {
      if (selectedReasons.contains(reason)) {
        selectedReasons.remove(reason);
      } else {
        selectedReasons.add(reason);
      }
    });
  }

  void handleNext() {
    if (isTyping) {
      typingTimer?.cancel();

      setState(() {
        currentCharacter = message.length;
      });

      return;
    }

    if (selectedReasons.isEmpty) return;

    debugPrint('Alasan belajar: $selectedReasons');

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const StudyTimeScreen()),
    );
  } 

  @override
  void dispose() {
    typingTimer?.cancel();
    super.dispose();
  }

  Widget buildReasonItem(String reason) {
    final bool isSelected = selectedReasons.contains(reason);

    return GestureDetector(
      onTap: () => toggleReason(reason),
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 9),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Color(0xFF929BA8), Color(0xFF393C42)],
          ),
          border: Border.all(color: Colors.white, width: 0.8),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                reason,
                style: GoogleFonts.arimo(
                  color: const Color(0xFFFBF1E2),
                  fontSize: 14,
                ),
              ),
            ),

            // Checkbox
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: isSelected ? primaryBlue : Colors.white,
                border: Border.all(color: const Color(0xFFD9E0EF), width: 1),
                borderRadius: BorderRadius.circular(2),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 17, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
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
            colors: [Color(0xFFFFFFFF), Color(0xFF252B38)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 95),

                      // NOLA + Question Bubble
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ClipOval(
                            child: Image.asset(
                              'assets/images/nola_husky.png',
                              width: 33,
                              height: 33,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(width: 7),

                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(3),
                              ),
                              child: Text(
                                message.substring(0, currentCharacter),
                                style: GoogleFonts.arimo(
                                  color: darkBlue,
                                  fontSize: 14,
                                  height: 1.2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 38),

                      // Reason Options
                      ...reasons.map(
                        (reason) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: buildReasonItem(reason),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Next Button
              Padding(
                padding: const EdgeInsets.fromLTRB(19, 10, 19, 12),
                child: SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: selectedReasons.isNotEmpty ? handleNext : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      disabledBackgroundColor: primaryBlue.withOpacity(0.45),
                      foregroundColor: Colors.white,
                      disabledForegroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: Text('next', style: GoogleFonts.poppins(fontSize: 15)),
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
