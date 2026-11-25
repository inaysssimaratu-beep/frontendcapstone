
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'level_screen.dart';

class StudyTimeScreen extends StatefulWidget {
  const StudyTimeScreen({super.key});

  @override
  State<StudyTimeScreen> createState() => 
  _StudyTimeScreenState();
}

class _StudyTimeScreenState extends State<StudyTimeScreen> {
  static const Color primaryBlue = Color(0xFF4D6BD4);
  static const Color darkBlue = Color(0xFF202B45);

  final List<Map<String, String>> studyOptions = [
    {'name': 'Dikit', 'time': '10mnt/hari'},
    {'name': 'Jarang', 'time': '20mnt/hari'},
    {'name': 'Lumayan', 'time': '30mnt/hari'},
    {'name': 'Sering', 'time': '40mnt/hari'},
    {'name': 'Selalu', 'time': '50mnt/hari'},
  ];

  final String message = 'Apa target belajar harian mu?';

  String? selectedTime;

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

  void selectTime(String time) {
    setState(() {
      selectedTime = time;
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

    if (selectedTime == null) return;

    debugPrint('Target belajar: $selectedTime');

    // TODO: Simpan target waktu ke user profile.

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LevelScreen(),
      ),
    );
  }

  Widget buildOption(Map<String, String> option) {
    final bool isSelected = selectedTime == option['time'];

    return GestureDetector(
      onTap: () => selectTime(option['time']!),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: double.infinity,
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          gradient: isSelected
              ? null
              : const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color(0xFF929BA8),
                    Color(0xFF393C42),
                  ],
                ),
          color: isSelected ? primaryBlue : null,
          border: Border.all(
            color: Colors.white,
            width: 0.8,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              option['name']!,
              style: GoogleFonts.poppins(
                color: const Color(0xFFFBF1E2),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),

            Text(
              option['time']!,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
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
              Colors.white,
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
                      const SizedBox(height: 95),

                      // Mascot + Question
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ClipOval(
                            child: Image.asset(
                              'assets/images/nola_husky.png',
                              width: 45,
                              height: 45,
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
                                message.substring(
                                  0,
                                  currentCharacter,
                                ),
                                style: GoogleFonts.poppins(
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

                      // Study Time Options
                      ...studyOptions.map(
                        (option) => Padding(
                          padding: const EdgeInsets.only(
                            bottom: 5,
                          ),
                          child: buildOption(option),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Next Button
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  17,
                  10,
                  17,
                  12,
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: selectedTime != null
                        ? handleNext
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      disabledBackgroundColor:
                          primaryBlue.withOpacity(0.45),
                      foregroundColor: Colors.white,
                      disabledForegroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: Text(
                      'next',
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
