
import 'package:flutter/material.dart';
import 'already_account_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  static const Color primaryBlue = Color(0xFF4D6BD4);
  static const Color lightPurple = Color(0xFFEAE7FF);
  static const Color darkBlue = Color(0xFF202B45);
  static const Color mutedText = Color(0xFF64748B);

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
              return Column(
                children: [
                  const Spacer(flex: 4),

                  Image.asset(
                    'assets/images/husky_hai-removebg-preview.png',
                    width: 130,
                    height: 145,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'NOLA',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w400,
                      color: darkBlue,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 32),

                  const Text(
                    'Kamus Bahasa Inggris Digital',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color.fromARGB(255, 228, 228, 228),
                    ),
                  ),

                  const Spacer(flex: 5),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: 47,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const AlreadyAccountScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryBlue,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text('Mulai'),
                          ),
                        ),

                        const SizedBox(height: 18),

                        const Text(
                          'By continuing, you agree to our Terms of Service and Privacy Policy.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 9,
                            color: mutedText,
                          ),
                        ),

                        const SizedBox(height: 10),
                      ],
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
