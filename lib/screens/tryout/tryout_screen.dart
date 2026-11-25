
import 'package:flutter/material.dart';
import 'tryout_question_screen.dart';

class TryoutScreen extends StatelessWidget {
  const TryoutScreen({super.key});

  static const Color textColor = Color(0xFF202B45);
  static const Color mutedColor = Color(0xFF64748B);
  static const Color blue = Color(0xFF3457D5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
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
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18),

                // HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Tryout',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 27,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Riwayat tryout belum tersedia.'),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.history_rounded,
                        color: mutedColor,
                        size: 22,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // ILLUSTRATION
                Center(
                  child: SizedBox(
                    height: 190,
                    width: 260,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 130,
                          height: 130,
                          decoration: const BoxDecoration(
                            color: Color(0xFFEAE7FF),
                            shape: BoxShape.circle,
                          ),
                        ),

                        const Icon(
                          Icons.menu_book_rounded,
                          size: 115,
                          color: blue,
                        ),

                        Positioned(
                          right: 35,
                          bottom: 25,
                          child: Transform.rotate(
                            angle: -0.35,
                            child: const Icon(
                              Icons.edit_rounded,
                              size: 48,
                              color: Color(0xFF3457D5),
                            ),
                          ),
                        ),

                        Positioned(
                          right: 30,
                          top: 18,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDFF5EA),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: blue,
                                width: 1.5,
                              ),
                            ),
                            child: const Icon(
                              Icons.format_quote_rounded,
                              color: blue,
                              size: 25,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                // TITLE
                const Center(
                  child: Text(
                    'IELTS-Style Practice',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 23,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                const Center(
                  child: Text(
                    'Try various English question\nbased on IELTS format',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: mutedColor,
                      fontSize: 12,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      height: 1.3,
                    ),
                  ),
                ),

                const SizedBox(height: 55),

                // INFORMATION CARD
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 18,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: const Color(0xFFD9E0EF),
                      width: 1,
                    ),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _InfoItem(
                        icon: Icons.calendar_month_rounded,
                        text: '100 Questions',
                      ),
                      SizedBox(height: 12),
                      _InfoItem(
                        text: 'Estimated Time 200 Minutes',
                      ),
                      SizedBox(height: 12),
                      _InfoItem(
                        text: 'Various question types',
                      ),
                      SizedBox(height: 12),
                      _InfoItem(
                        text: 'Auto result & explanation',
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // START BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TryoutQuestionScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Start Tryout',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 19,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                Container(
                  width: double.infinity,
                  height: 1,
                  color: const Color(0xFFD9E0EF),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData? icon;
  final String text;

  const _InfoItem({
    this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon != null) ...[
          Icon(
            icon,
            size: 16,
            color: const Color(0xFF3457D5),
          ),
          const SizedBox(width: 10),
        ] else
          const SizedBox(width: 26),

        Text(
          text,
          style: const TextStyle(
            color: Color(0xFF202B45),
            fontSize: 12,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
