import 'package:flutter/material.dart';
import '../../core/theme/app_theme_controller.dart';
import '../vocabulary/vocabulary_screen.dart';
import '../grammar/grammar_screen.dart';
import '../speaking/speaking_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppThemeController.instance;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final bool isLight =
            controller.themeMode == ThemeMode.light;

        // BACKGROUND GRADIENT
        // DARK MODE TETAP ASLI
        final LinearGradient backgroundGradient = isLight
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0593C6),
                  Color(0xFFFCFFFF),
                ],
              )
            : const LinearGradient(
                begin: Alignment(0.50, 0.0),
                end: Alignment(0.50, 1.0),
                colors: [
                  Color.fromARGB(255, 235, 235, 235),
                  Color.fromARGB(255, 128, 127, 127),
                  Color.fromARGB(255, 62, 65, 68),
                  Color.fromARGB(255, 22, 26, 33),
                ],
                stops: [
                  0.0,
                  0.22,
                  0.72,
                  1.0,
                ],
              );

        // HERO GLASS
        final Color heroBackgroundColor = isLight
            ? const Color(0x33C7EDF4)
            : const Color.fromARGB(51, 88, 95, 112);

        final Color heroCardColor = isLight
            ? const Color(0x66DDF7FA)
            : const Color.fromARGB(80, 98, 107, 118);

        // LIGHT MODE COLOR PALETTE
        // DARK MODE TIDAK DIUBAH
        final Color statisticContainerColor = isLight
            ? const Color(0x66DDF7FA)
            : const Color(0x66B8C1CD);

        final Color sectionBackgroundColor = isLight
            ? const Color(0x33C7EDF4)
            : const Color(0x33252B38);

        final Color featureCardColor = isLight
            ? const Color(0x66DDF7FA)
            : const Color(0x66B8C1CD);

        final Color featureActionCardColor = isLight
            ? const Color(0x66E8F8FC)
            : const Color(0x33E5E9EF);

        final Color statisticPillColor = isLight
            ? const Color(0xCC397D98)
            : const Color(0x33929EAE);

        final Color startLearningColor = isLight
            ? const Color(0xFF0593C6)
            : const Color(0xFF808080);

        return LayoutBuilder(
          builder: (context, constraints) {
            final double scale = constraints.maxWidth / 402;

            return ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: backgroundGradient,
                      ),
                    ),
                  ),

                  SingleChildScrollView(
                    child: SizedBox(
                      width: constraints.maxWidth,
                      height: 1030 * scale,
                      child: Transform.scale(
                        scale: scale,
                        alignment: Alignment.topLeft,
                        child: SizedBox(
                          width: 402,
                          height: 1030,
                          child: Stack(
                            children: [

                              // HEADER
                              Positioned(
                                left: 19,
                                top: 21,
                                child: SizedBox(
                                  width: 290,
                                  child: Text(
                                    'Good Morning (nama user)',
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 22,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 19,
                                top: 59,
                                child: SizedBox(
                                  width: 240,
                                  child: Text(
                                    'Ready to learn English today?',
                                    style: const TextStyle(
                                      color: Color(0xFF696969),
                                      fontSize: 14,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ),

                              // HERO BACKGROUND
                              Positioned(
                                left: 14,
                                top: 100,
                                child: Container(
                                  width: 375,
                                  height: 370,
                                  decoration: ShapeDecoration(
                                    color: heroBackgroundColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 24,
                                top: 118,
                                child: Container(
                                  width: 355,
                                  height: 165,
                                  decoration: ShapeDecoration(
                                    color: heroCardColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),

                              // START LEARNING
                              Positioned(
                                left: 29,
                                top: 235.51,
                                child: Container(
                                  width: 102,
                                  height: 34.27,
                                  decoration: ShapeDecoration(
                                    color: startLearningColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 45,
                                top: 245,
                                child: SizedBox(
                                  width: 81,
                                  child: Text(
                                    'Start learning',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w700,
                                      height: 1.25,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 35,
                                top: 144,
                                child: SizedBox(
                                  width: 180,
                                  height: 50,
                                  child: Text(
                                    'Let’s start right now!',
                                    style: const TextStyle(
                                      color: Color(0xFF1A1A1A),
                                      fontSize: 20,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w700,
                                      height: 1.25,
                                    ),
                                  ),
                                ),
                              ),

                              // STATISTIC CONTAINER
                              Positioned(
                                left: 20,
                                top: 316,
                                child: Container(
                                  width: 211,
                                  height: 143,
                                  decoration: ShapeDecoration(
                                    color: statisticContainerColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 36,
                                top: 327,
                                child: SizedBox(
                                  width: 69,
                                  child: Text(
                                    'Your Statistic',
                                    style: const TextStyle(
                                      color: Color(0xFF1A1A1A),
                                      fontSize: 15,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w700,
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                              ),

                              // EXPLORE FEATURES BACKGROUND
                              Positioned(
                                left: 13,
                                top: 521,
                                child: Container(
                                  width: 376,
                                  height: 364,
                                  decoration: ShapeDecoration(
                                    color: sectionBackgroundColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),

                              // VOCABULARY BACKGROUND
                              Positioned(
                                left: 18,
                                top: 528,
                                child: Container(
                                  width: 366,
                                  height: 111,
                                  decoration: ShapeDecoration(
                                    color: featureCardColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),

                              // GRAMMAR BACKGROUND
                              Positioned(
                                left: 18,
                                top: 649,
                                child: Container(
                                  width: 366,
                                  height: 109,
                                  decoration: ShapeDecoration(
                                    color: featureCardColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),

                              // SPEAKING BACKGROUND
                              Positioned(
                                left: 18,
                                top: 768,
                                child: Container(
                                  width: 366,
                                  height: 110,
                                  decoration: ShapeDecoration(
                                    color: featureCardColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),

                              // EXPLORE FEATURES TITLE
                              Positioned(
                                left: 15,
                                top: 492,
                                child: SizedBox(
                                  width: 365,
                                  height: 24,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Explore Features',
                                        style: TextStyle(
                                          color: Color(0xFF1A1A1A),
                                          fontSize: 14,
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              // VOCABULARY
                              Positioned(
                                left: 23,
                                top: 536,
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const VocabularyScreen(),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: 206,
                                    height: 95,
                                    decoration: ShapeDecoration(
                                      color: featureActionCardColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(10),
                                      ),
                                      shadows: const [
                                        BoxShadow(
                                          color: Color(0x3F000000),
                                          blurRadius: 4,
                                          offset: Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 36,
                                top: 575,
                                child: SizedBox(
                                  width: 110,
                                  child: Text(
                                    'Vocabulary',
                                    style: const TextStyle(
                                      color: Color(0xFF1A1A1A),
                                      fontSize: 21,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 291,
                                top: 548,
                                child: SizedBox(
                                  width: 68,
                                  height: 57,
                                  child: Text(
                                    'Discover new words\nand expand your\nknowledge.',
                                    style: const TextStyle(
                                      color: Color(0xFF050505),
                                      fontSize: 9,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 142,
                                top: 543,
                                child: Container(
                                  width: 151,
                                  height: 96.44,
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'images/nola_vocab-removebg-preview.png',
                                      ),
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),

                              // GRAMMAR
                              Positioned(
                                left: 171,
                                top: 657,
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const GrammarScreen(),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: 206,
                                    height: 95,
                                    decoration: ShapeDecoration(
                                      color: featureActionCardColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(10),
                                      ),
                                      shadows: const [
                                        BoxShadow(
                                          color: Color(0x3F000000),
                                          blurRadius: 4,
                                          offset: Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 250,
                                top: 690,
                                child: SizedBox(
                                  width: 110,
                                  child: Text(
                                    'Grammar',
                                    style: const TextStyle(
                                      color: Color(0xFF1A1A1A),
                                      fontSize: 25,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 34,
                                top: 679,
                                child: SizedBox(
                                  width: 91,
                                  child: Text(
                                    'Learn the rules\nand build better\nsentences.',
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 10,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 132,
                                top: 649,
                                child: Container(
                                  width: 113,
                                  height: 103,
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'images/nola_grammar-removebg-preview.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),

                              // SPEAKING
                              Positioned(
                                left: 23,
                                top: 776,
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const SpeakingScreen(),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: 206,
                                    height: 95,
                                    decoration: ShapeDecoration(
                                      color: featureActionCardColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(10),
                                      ),
                                      shadows: const [
                                        BoxShadow(
                                          color: Color(0x3F000000),
                                          blurRadius: 4,
                                          offset: Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 36,
                                top: 810,
                                child: SizedBox(
                                  width: 135,
                                  height: 46,
                                  child: Text(
                                    'Speaking',
                                    style: const TextStyle(
                                      color: Color(0xFF1A1A1A),
                                      fontSize: 22,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 247,
                                top: 790,
                                child: SizedBox(
                                  width: 67,
                                  height: 57,
                                  child: Text(
                                    'Practice your \npronuciation and\nspeak with confidence',
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 10,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 136,
                                top: 768,
                                child: Container(
                                  width: 105,
                                  height: 110,
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'images/nola_speaking-removebg-preview.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),

                              // CONTINUE LEARNING
                              Positioned(
                                left: 15,
                                top: 893,
                                child: SizedBox(
                                  width: 127,
                                  height: 24,
                                  child: Text(
                                    'Continue Learning',
                                    style: const TextStyle(
                                      color: Color(0xFF1A1A1A),
                                      fontSize: 14,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 13,
                                top: 924,
                                child: Container(
                                  width: 376,
                                  height: 88,
                                  decoration: ShapeDecoration(
                                    color: sectionBackgroundColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),

                              // GRAMMAR CARD
                              Positioned(
                                left: 23,
                                top: 930.52,
                                child: Container(
                                  width: 160,
                                  height: 73,
                                  decoration: ShapeDecoration(
                                    color: featureCardColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 58,
                                top: 942,
                                child: Text(
                                  'Grammar',
                                  style: const TextStyle(
                                    color: Color(0xFF1A1A1A),
                                    fontSize: 20,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 27,
                                top: 966,
                                child: SizedBox(
                                  width: 125,
                                  height: 12,
                                  child: Text(
                                    'Simple Present - Beginner',
                                    style: TextStyle(
                                      color: Colors.black.withValues(
                                        alpha: 0.50,
                                      ),
                                      fontSize: 10,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 108,
                                top: 984.08,
                                child: SizedBox(
                                  width: 70.98,
                                  height: 12,
                                  child: Text(
                                    '44% Complited',
                                    style: TextStyle(
                                      color: Colors.black.withValues(
                                        alpha: 0.50,
                                      ),
                                      fontSize: 8,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),

                              // SPEAKING CARD
                              Positioned(
                                left: 220,
                                top: 930.52,
                                child: Container(
                                  width: 160,
                                  height: 73,
                                  decoration: ShapeDecoration(
                                    color: featureCardColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 255,
                                top: 942,
                                child: Text(
                                  'Speaking',
                                  style: const TextStyle(
                                    color: Color(0xFF1A1A1A),
                                    fontSize: 20,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 224,
                                top: 967.03,
                                child: SizedBox(
                                  width: 125,
                                  height: 12,
                                  child: Text(
                                    'Simple Present - Beginner',
                                    style: TextStyle(
                                      color: Colors.black.withValues(
                                        alpha: 0.50,
                                      ),
                                      fontSize: 10,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 303.79,
                                top: 984,
                                child: SizedBox(
                                  width: 59,
                                  height: 12,
                                  child: Text(
                                    '44% Complited',
                                    style: TextStyle(
                                      color: Colors.black.withValues(
                                        alpha: 0.50,
                                      ),
                                      fontSize: 8,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),

                              // NOLA MASCOT
                              Positioned(
                                left: 172,
                                top: 230,
                                child: Container(
                                  transform: Matrix4.identity()
                                    ..translate(0.0, 0.0)
                                    ..rotateZ(-0.03),
                                  width: 215,
                                  height: 248,
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'images/husky_hai-removebg-preview.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),

                              // STATISTIC CARDS
                              Positioned(
                                left: 108,
                                top: 393,
                                child: _statCard(
                                  backgroundColor: statisticPillColor,
                                ),
                              ),

                              Positioned(
                                left: 36,
                                top: 393,
                                child: _statCard(
                                  backgroundColor: statisticPillColor,
                                ),
                              ),

                              Positioned(
                                left: 108,
                                top: 326,
                                child: _statCard(
                                  backgroundColor: statisticPillColor,
                                ),
                              ),

                              // STATISTIC LABELS
                              Positioned(
                                left: 43,
                                top: 429,
                                child: _statText('Lessons'),
                              ),

                              Positioned(
                                left: 120,
                                top: 429,
                                child: _statText('Quizes'),
                              ),

                              Positioned(
                                left: 120,
                                top: 359,
                                child: _statText('Hours'),
                              ),

                              // STATISTIC ICON PLACEHOLDERS
                              Positioned(
                                left: 45,
                                top: 396,
                                child: _emptyIcon(),
                              ),

                              Positioned(
                                left: 113,
                                top: 330,
                                child: _emptyIcon(),
                              ),

                              Positioned(
                                left: 115,
                                top: 397,
                                child: _emptyIcon(),
                              ),

                              // STATISTIC VALUES
                              Positioned(
                                left: 61,
                                top: 405,
                                child: _statValue('2'),
                              ),

                              Positioned(
                                left: 132,
                                top: 338,
                                child: _statValue('4'),
                              ),

                              Positioned(
                                left: 132,
                                top: 405,
                                child: _statValue('6'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // STAT CARD
  Widget _statCard({
    required Color backgroundColor,
  }) {
    return Container(
      width: 60,
      height: 57,
      decoration: ShapeDecoration(
        color: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        shadows: const [
          BoxShadow(
            color: Color(0x3F000000),
            blurRadius: 0,
            offset: Offset(0, 4),
          ),
        ],
      ),
    );
  }

  // STAT TEXT
  Widget _statText(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w400,
      ),
    );
  }

  // STAT VALUE
  Widget _statValue(String value) {
    return Text(
      value,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 15,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w700,
        height: 1.25,
      ),
    );
  }

  // EMPTY ICON
  Widget _emptyIcon() {
    return Container(
      width: 15,
      height: 15,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(),
      child: const Stack(),
    );
  }
}