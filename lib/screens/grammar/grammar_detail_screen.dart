
import 'dart:ui';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';
import '../../models/grammar_material.dart';

class GrammarDetailScreen extends StatelessWidget {
  final GrammarMaterial material;

  const GrammarDetailScreen({
    super.key,
    required this.material,
  });

  static const Color darkTextColor = Color(0xFF202B45);
  static const Color darkMutedColor = Color(0xFF64748B);
  static const Color blue = Color(0xFF3457D5);

  @override
  Widget build(BuildContext context) {
    final controller = AppThemeController.instance;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final isLight = controller.themeMode == ThemeMode.light;

        final textColor = isLight
            ? const Color(0xFF1A1A1A)
            : darkTextColor;

        final mutedColor = isLight
            ? const Color(0xFF696969)
            : darkMutedColor;

        // BACKGROUND
        final backgroundColors = isLight
            ? const [
                Color(0xFF0593C6),
                Color(0xFFFCFFFF),
              ]
            : const [
                Color(0xFFF6F8FC),
                Color(0xFF252B38),
              ];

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
                  _buildHeader(
                    textColor: textColor,
                    mutedColor: mutedColor,
                    isLight: isLight,
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(bottom: 30),
                      child: _buildContent(
                        context,
                        isLight: isLight,
                        textColor: textColor,
                        mutedColor: mutedColor,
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

  // HEADER
  Widget _buildHeader({
    required Color textColor,
    required Color mutedColor,
    required bool isLight,
  }) {
    return SizedBox(
      height: 132,
      child: Stack(
        children: [
          Positioned(
            left: 16,
            right: 16,
            top: 46,
            child: Column(
              children: [
                Text(
                  material.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 19,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),

                Text(
                  material.topic,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: mutedColor,
                    fontSize: 10,
                    fontFamily: 'Poppins',
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            left: 16,
            right: 16,
            bottom: 0,
            child: Container(
              height: 1,
              color: isLight
                  ? Colors.white.withValues(alpha: 0.65)
                  : const Color(0xFFD9E0EF),
            ),
          ),
        ],
      ),
    );
  }

  // MAIN CONTENT
  Widget _buildContent(
    BuildContext context, {
    required bool isLight,
    required Color textColor,
    required Color mutedColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // INTRODUCTION
          _buildDescriptionCard(
            isLight: isLight,
            textColor: textColor,
          ),

          const SizedBox(height: 22),

          // KEY POINTS
          if (material.keyPoints.isNotEmpty) ...[
            _buildSectionTitle(
              'Poin Penting',
              textColor,
            ),

            const SizedBox(height: 14),

            ...material.keyPoints.asMap().entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _buildKeyPointCard(
                  entry.key + 1,
                  entry.value,
                  isLight: isLight,
                  textColor: textColor,
                ),
              ),
            ),
          ],

          const SizedBox(height: 12),

          // EXAMPLES
          if (material.examples.isNotEmpty) ...[
            _buildSectionTitle(
              'Contoh',
              textColor,
            ),

            const SizedBox(height: 14),

            ...material.examples.asMap().entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _buildExampleCard(
                  entry.key + 1,
                  entry.value,
                  isLight: isLight,
                  textColor: textColor,
                ),
              ),
            ),
          ],

          const SizedBox(height: 12),

          // COMMON MISTAKES
          if (material.commonMistakes.isNotEmpty) ...[
            _buildSectionTitle(
              'Kesalahan Umum',
              textColor,
            ),

            const SizedBox(height: 14),

            ...material.commonMistakes.map(
              (mistake) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildMistakeCard(
                  mistake.incorrect,
                  mistake.correct,
                  isLight: isLight,
                  textColor: textColor,
                  mutedColor: mutedColor,
                ),
              ),
            ),
          ],

          const SizedBox(height: 12),

          // TOEFL TIPS
          _buildSectionTitle(
            'Tips TOEFL ITP',
            textColor,
          ),

          const SizedBox(height: 14),

          _buildTipsCard(
            isLight: isLight,
            textColor: textColor,
          ),

          const SizedBox(height: 24),

          // COMPLETE MATERIAL BUTTON
          Center(
            child: SizedBox(
              width: 214,
              height: 42,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, true);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xC10593C6),
                  foregroundColor: isLight
                      ? Colors.white
                      : Colors.black,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: const Text(
                  'Selesaikan Materi',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // GLASS CARD
  Widget _buildGlassCard({
    required Widget child,
    required bool isLight,
    required EdgeInsetsGeometry padding,
    required double radius,
    required Color darkColor,
    Color? darkBorder,
  }) {
    final decoration = BoxDecoration(
      color: isLight
          ? const Color(0x66B8C1CD)
          : darkColor,
      borderRadius: BorderRadius.circular(radius),
      border: isLight
          ? Border.all(
              color: Colors.white.withValues(alpha: 0.70),
              width: 0.7,
            )
          : darkBorder != null
              ? Border.all(
                  color: darkBorder,
                  width: 0.7,
                )
              : null,
      boxShadow: isLight
          ? [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.055),
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ]
          : [],
    );

    final container = Container(
      width: double.infinity,
      padding: padding,
      decoration: decoration,
      child: child,
    );

    if (!isLight) {
      return container;
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 12,
          sigmaY: 12,
        ),
        child: container,
      ),
    );
  }

  // DESCRIPTION CARD
  Widget _buildDescriptionCard({
    required bool isLight,
    required Color textColor,
  }) {
    return _buildGlassCard(
      isLight: isLight,
      radius: 10,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      darkColor: const Color(0x33D9D9D9),
      child: Text(
        material.introduction,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontFamily: 'Poppins',
          height: 1.5,
        ),
      ),
    );
  }

  // SECTION TITLE
  Widget _buildSectionTitle(
    String title,
    Color textColor,
  ) {
    return Text(
      title,
      style: TextStyle(
        color: textColor,
        fontSize: 15,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
    );
  }

  // KEY POINT CARD
  Widget _buildKeyPointCard(
    int number,
    String content, {
    required bool isLight,
    required Color textColor,
  }) {
    return _buildGlassCard(
      isLight: isLight,
      radius: 9,
      padding: const EdgeInsets.all(13),
      darkColor: Colors.white.withValues(alpha: 0.10),
      darkBorder: const Color(0xFFD9E0EF),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isLight
                  ? Colors.white.withValues(alpha: 0.45)
                  : const Color(0x33D9D9D9),
              borderRadius: BorderRadius.circular(7),
            ),
            child: Text(
              '$number',
              style: const TextStyle(
                color: blue,
                fontSize: 13,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              content,
              style: TextStyle(
                color: textColor,
                fontSize: 11,
                fontFamily: 'Poppins',
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // EXAMPLE CARD
  Widget _buildExampleCard(
    int number,
    String example, {
    required bool isLight,
    required Color textColor,
  }) {
    return _buildGlassCard(
      isLight: isLight,
      radius: 9,
      padding: const EdgeInsets.all(13),
      darkColor: Colors.white.withValues(alpha: 0.10),
      darkBorder: const Color(0xFFD9E0EF),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.lightbulb_outline,
            color: blue,
            size: 19,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              example,
              style: TextStyle(
                color: textColor,
                fontSize: 11,
                fontFamily: 'Poppins',
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // COMMON MISTAKE CARD
  Widget _buildMistakeCard(
    String incorrect,
    String correct, {
    required bool isLight,
    required Color textColor,
    required Color mutedColor,
  }) {
    return _buildGlassCard(
      isLight: isLight,
      radius: 9,
      padding: const EdgeInsets.all(13),
      darkColor: Colors.white.withValues(alpha: 0.10),
      darkBorder: const Color(0xFFD9E0EF),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Kurang tepat:',
            style: TextStyle(
              color: mutedColor,
              fontSize: 10,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            incorrect,
            style: TextStyle(
              color: textColor,
              fontSize: 11,
              fontFamily: 'Poppins',
              height: 1.4,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            'Yang benar:',
            style: TextStyle(
              color: mutedColor,
              fontSize: 10,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            correct,
            style: TextStyle(
              color: textColor,
              fontSize: 11,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // TOEFL TIPS CARD
  Widget _buildTipsCard({
    required bool isLight,
    required Color textColor,
  }) {
    return _buildGlassCard(
      isLight: isLight,
      radius: 10,
      padding: const EdgeInsets.all(14),
      darkColor: const Color(0x33D9D9D9),
      darkBorder: const Color(0xFFD9E0EF),
      child: Text(
        material.toeflTips,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontFamily: 'Poppins',
          height: 1.5,
        ),
      ),
    );
  }
}
