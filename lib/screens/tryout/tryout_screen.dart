
import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';
import 'tryout_question_screen.dart';

class TryoutScreen extends StatelessWidget {
  const TryoutScreen({super.key});

  static const Color blue = Color(0xFF3457D5);

  @override
  Widget build(BuildContext context) {
    final themeController = AppThemeController.instance;

    return AnimatedBuilder(
      animation: themeController,
      builder: (context, child) {
        final isLight =
            themeController.themeMode == ThemeMode.light;

        // BACKGROUND
        final backgroundGradient = isLight
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0593C6),
                  Color(0xFFFCFFFF),
                ],
              )
            : const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFF6F8FC),
                  Color(0xFF252B38),
                ],
              );

        // TEXT COLORS
        final textColor = isLight
            ? const Color(0xFF1A1A1A)
            : const Color(0xFF202B45);

        final mutedColor = isLight
            ? const Color(0xFF696969)
            : const Color(0xFF64748B);

        // GLASS CARD
        final cardColor = isLight
            ? const Color(0x66B8C1CD)
            : Colors.white.withValues(alpha: 0.10);

        final cardBorder = isLight
            ? Colors.white.withValues(alpha: 0.85)
            : const Color(0xFFD9E0EF);

        final dividerColor = isLight
            ? const Color(0x665B6674)
            : const Color(0xFFD9E0EF);

        return Scaffold(
          backgroundColor: isLight
              ? const Color(0xFFFCFFFF)
              : const Color(0xFF252B38),
          body: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: backgroundGradient,
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 100),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 18),

                      // HEADER
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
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
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Riwayat tryout belum tersedia.',
                                  ),
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.history_rounded,
                              color: mutedColor,
                              size: 22,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // ILLUSTRATION
                      Center(
                        child: SizedBox(
                          height: 180,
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
                                    color: blue,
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
                                    borderRadius:
                                        BorderRadius.circular(12),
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
                      Center(
                        child: Text(
                          'TOEFL-Style Practice',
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

                      Center(
                        child: Text(
                          'Practice English questions\n'
                          'based on TOEFL format',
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

                      const SizedBox(height: 28),

                      // INFORMATION CARD
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 18,
                        ),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(11),
                          border: Border.all(
                            color: cardBorder,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            _InfoItem(
                              icon: Icons.calendar_month_rounded,
                              text: '100 Questions',
                              textColor: textColor,
                              iconColor: blue,
                            ),
                            const SizedBox(height: 12),
                            _InfoItem(
                              text: 'Estimated Time 200 Minutes',
                              textColor: textColor,
                              iconColor: blue,
                            ),
                            const SizedBox(height: 12),
                            _InfoItem(
                              text: 'Various question types',
                              textColor: textColor,
                              iconColor: blue,
                            ),
                            const SizedBox(height: 12),
                            _InfoItem(
                              text: 'Auto result & explanation',
                              textColor: textColor,
                              iconColor: blue,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // START BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const TryoutQuestionScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: blue,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(13),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment:
                                MainAxisAlignment.center,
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
                        color: dividerColor,
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData? icon;
  final String text;
  final Color textColor;
  final Color iconColor;

  const _InfoItem({
    this.icon,
    required this.text,
    required this.textColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon != null) ...[
          Icon(
            icon,
            size: 16,
            color: iconColor,
          ),
          const SizedBox(width: 10),
        ] else
          const SizedBox(width: 26),

        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
