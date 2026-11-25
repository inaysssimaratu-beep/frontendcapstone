
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../onboarding/introduction_screen.dart';

class AlreadyAccountScreen extends StatelessWidget {
  const AlreadyAccountScreen({super.key});

  static const Color primaryBlue = Color(0xFF4D6BD4);
  static const Color darkBlue = Color(0xFF202B45);

  void handleGoogleSignIn(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const IntroductionScreen(),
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
            colors: [
              Color(0xFFF6F8FC),
              Color(0xFF252B38),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
            ),
            child: Column(
              children: [
                const Spacer(),

                // NOLA Mascot
                Image.asset(
                  'assets/images/signin_mascots.png',
                  width: 220,
                  height: 180,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 25),

                // Welcome Title
                Text(
                  'Selamat Datang!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.arimo(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: darkBlue,
                  ),
                ),

                const SizedBox(height: 10),

                // Description
                Text(
                  'Masuk atau daftar untuk melanjutkan '
                  'pengalaman belajar bahasa Inggris '
                  'bersama NOLA.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.arimo(
                    fontSize: 15,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 35),

                // Google Button (Dummy)
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      handleGoogleSignIn(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF6F8FC),
                      foregroundColor: darkBlue,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'G',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4285F4),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Lanjutkan dengan Google',
                          style: GoogleFonts.arimo(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Terms
                Text(
                  'Dengan melanjutkan, kamu menyetujui '
                  'Ketentuan Layanan dan Kebijakan Privasi NOLA.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.arimo(
                    fontSize: 11,
                    color: Colors.white70,
                    height: 1.5,
                  ),
                ),

                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
