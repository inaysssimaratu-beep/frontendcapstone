
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'name_screen.dart';

class IntroductionScreen extends StatefulWidget {
  const IntroductionScreen({super.key});

  @override
  State<IntroductionScreen> createState() =>
      _IntroductionScreenState();
}

class _IntroductionScreenState extends State<IntroductionScreen> {
  static const Color primaryBlue = Color(0xFF4D6AD3);
  static const Color darkBlue = Color(0xFF202B45);

  final List<String> messages = [
    'Hai aku Nola, aku akan jadi '
        'pengajar pribadi bahasa '
        'inggris kamu',

    'Sebelum memulai semuanya '
        'saya akan menanyakan '
        'beberapa pertanyaan dulu',
  ];

  int currentMessage = 0;
  int currentCharacter = 0;

  Timer? typingTimer;

  bool get isTyping {
    return currentCharacter < messages[currentMessage].length;
  }

  @override
  void initState() {
    super.initState();
    startTyping();
  }

  void startTyping() {
    typingTimer?.cancel();

    currentCharacter = 0;

    typingTimer = Timer.periodic(
      const Duration(milliseconds: 45),
      (timer) {
        if (!mounted) return;

        setState(() {
          currentCharacter++;
        });

        if (currentCharacter >=
            messages[currentMessage].length) {
          timer.cancel();
        }
      },
    );
  }

  void handleNext() {
    if (isTyping) {
      typingTimer?.cancel();

      setState(() {
        currentCharacter = messages[currentMessage].length;
      });

      return;
    }

    if (currentMessage < messages.length - 1) {
      setState(() {
        currentMessage++;
        currentCharacter = 0;
      });

      startTyping();
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const NameScreen(),
        ),
      );
    }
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
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Chat Bubble
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFAFAFA),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          messages[currentMessage]
                              .substring(0, currentCharacter),
                          style: GoogleFonts.poppins(
                            color: darkBlue,
                            fontSize: 15,
                            height: 1.2,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // NOLA Mascot
                      ClipOval(
                        child: Image.asset(
                          'assets/images/nola_seneng.png',
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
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
