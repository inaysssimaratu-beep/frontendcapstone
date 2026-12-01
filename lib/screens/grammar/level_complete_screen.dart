
import 'dart:ui';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';

class LevelCompleteScreen extends StatelessWidget {
  final int levelNumber;
  final String levelTitle;
  final String? nextLevelTitle;

  const LevelCompleteScreen({
    super.key,
    this.levelNumber = 1,
    this.levelTitle = 'Basic Sentence',
    this.nextLevelTitle = 'To Be',
  });

  static const Color textColor = Color(0xFF202B45);
  static const Color blue = Color(0xFF3457D5);

  @override
  Widget build(BuildContext context) {
    final controller = AppThemeController.instance;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final isLight = controller.themeMode == ThemeMode.light;

        final currentTextColor = isLight
            ? const Color(0xFF1A1A1A)
            : const Color(0xFFF6F8FC);

        final currentMutedColor = isLight
            ? const Color(0xFF696969)
            : const Color(0xFFB0BAC9);

        final backgroundColors = isLight
            ? const [
                Color(0xFF0593C6),
                Color(0xFFFCFFFF),
              ]
            : const [
                Color(0xFFF6F8FC),
                Color(0xFF252B38),
              ];

        final hasNextLevel = nextLevelTitle != null;

        return Scaffold(
          backgroundColor: backgroundColors.last,
          body: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: backgroundColors,
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // HEADER
                  SizedBox(
                    height: 76,
                    child: Center(
                      child: Text(
                        'Level Complete',
                        style: TextStyle(
                          color: currentTextColor,
                          fontSize: 18,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),

                  // CONTENT
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        18, 8, 18, 24,
                      ),
                      child: _buildCompleteCard(
                        isLight: isLight,
                        currentTextColor: currentTextColor,
                        currentMutedColor: currentMutedColor,
                        hasNextLevel: hasNextLevel,
                        context: context,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // GLASS CONTAINER
  Widget _glassContainer({
    required Widget child,
    required bool isLight,
    required EdgeInsetsGeometry padding,
    double radius = 12,
  }) {
    final container = Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: isLight
            ? const Color(0x66B8C1CD)
            : Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(radius),
        border: isLight
            ? Border.all(
                color: Colors.white.withValues(alpha: 0.70),
                width: 0.8,
              )
            : null,
        boxShadow: isLight
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 7,
                  offset: const Offset(0, 3),
                ),
              ]
            : [],
      ),
      child: child,
    );

    if (!isLight) return container;

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 14,
          sigmaY: 14,
        ),
        child: container,
      ),
    );
  }

  // COMPLETE CARD
  Widget _buildCompleteCard({
    required BuildContext context,
    required bool isLight,
    required Color currentTextColor,
    required Color currentMutedColor,
    required bool hasNextLevel,
  }) {
    return _glassContainer(
      isLight: isLight,
      radius: 12,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
      child: Column(
        children: [
          // HUSKY IMAGE
          Container(
            width: 156,
            height: 85,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isLight
                  ? Colors.white.withValues(alpha: 0.25)
                  : const Color(0xFFF6F8FC),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Image.asset(
              'images/husky_kacamata.png',
              width: 80,
              height: 80,
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(height: 14),

          // LEVEL TITLE
          Text(
            'Level $levelNumber selesai',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: currentTextColor,
              fontSize: 14,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            '$levelTitle berhasil kamu selesaikan!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: currentMutedColor,
              fontSize: 10,
              fontFamily: 'Poppins',
            ),
          ),

          const SizedBox(height: 18),

          // STATISTICS
          Row(
            children: [
              Expanded(
                child: _buildStat(
                  '+120',
                  'XP',
                  isLight: isLight,
                  currentTextColor: currentTextColor,
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: _buildStat(
                  '100%',
                  'Materi',
                  isLight: isLight,
                  currentTextColor: currentTextColor,
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: _buildStat(
                  '5/5',
                  'Materi',
                  isLight: isLight,
                  currentTextColor: currentTextColor,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // NEXT LEVEL BUTTON
          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context, 'next');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: Text(
                hasNextLevel
                    ? 'Lanjut ke Level ${levelNumber + 1}: $nextLevelTitle'
                    : 'Kembali ke Grammar Journey',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 11,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          const SizedBox(height: 9),

          // RETRY BUTTON
          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context, 'retry');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: const Text(
                'Ulangi Level',
                style: TextStyle(
                  fontSize: 11,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // STAT ITEM
  Widget _buildStat(
    String value,
    String label, {
    required bool isLight,
    required Color currentTextColor,
  }) {
    return Container(
      height: 55,
      padding: const EdgeInsets.symmetric(
        horizontal: 4,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: isLight
            ? const Color(0x66B8C1CD)
            : const Color(0x33FFFFFF),
        borderRadius: BorderRadius.circular(7),
        border: isLight
            ? Border.all(
                color: Colors.white.withValues(alpha: 0.65),
                width: 0.7,
              )
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: TextStyle(
              color: isLight ? currentTextColor : Colors.white,
              fontSize: 13,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
          ),

          Text(
            label,
            style: TextStyle(
              color: isLight ? currentTextColor : Colors.white,
              fontSize: 9,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}
