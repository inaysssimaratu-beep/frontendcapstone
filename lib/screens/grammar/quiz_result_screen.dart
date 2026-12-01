
import 'dart:ui';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';

class QuizResultScreen extends StatelessWidget {
  final int correctAnswers;
  final int wrongAnswers;
  final int totalQuestions;
  final List<String> weakTopics;
  final VoidCallback? onRetryWeakTopics;

  const QuizResultScreen({
    super.key,
    this.correctAnswers = 8,
    this.wrongAnswers = 2,
    this.totalQuestions = 10,
    this.weakTopics = const ['Adjective', 'Adverb'],
    this.onRetryWeakTopics,
  });

  static const Color textColor = Color(0xFF202B45);
  static const Color mutedColor = Color(0xFF64748B);
  static const Color blue = Color(0xFF3457D5);

  int get score {
    if (totalQuestions <= 0) return 0;
    return ((correctAnswers / totalQuestions) * 100).round();
  }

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
                    currentTextColor: currentTextColor,
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        18, 12, 18, 24,
                      ),
                      child: Column(
                        children: [
                          _buildResultCard(
                            isLight: isLight,
                            currentTextColor: currentTextColor,
                            currentMutedColor: currentMutedColor,
                          ),

                          const SizedBox(height: 32),

                          _buildActionButtons(
                            context,
                            isLight: isLight,
                          ),
                        ],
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
    required Color currentTextColor,
  }) {
    return SizedBox(
      height: 108,
      child: Stack(
        children: [
          Positioned(
            left: 20,
            right: 20,
            top: 42,
            child: Text(
              'Quiz Result',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: currentTextColor,
                fontSize: 22,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // GLASS CONTAINER
  Widget _glassContainer({
    required Widget child,
    required bool isLight,
    required EdgeInsetsGeometry padding,
    double radius = 12,
    Color? darkColor,
  }) {
    final container = Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: isLight
            ? const Color(0x66B8C1CD)
            : darkColor ?? Colors.white.withValues(alpha: 0.10),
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

  // RESULT CARD
  Widget _buildResultCard({
    required bool isLight,
    required Color currentTextColor,
    required Color currentMutedColor,
  }) {
    return _glassContainer(
      isLight: isLight,
      radius: 12,
      padding: const EdgeInsets.fromLTRB(19, 35, 19, 19),
      darkColor: Colors.white.withValues(alpha: 0.10),
      child: Column(
        children: [
          _buildStatistics(
            isLight: isLight,
            currentTextColor: currentTextColor,
          ),

          const SizedBox(height: 32),

          _buildFeedback(
            isLight: isLight,
            currentTextColor: currentTextColor,
          ),

          const SizedBox(height: 12),

          _buildWeakTopics(
            isLight: isLight,
            currentTextColor: currentTextColor,
            currentMutedColor: currentMutedColor,
          ),
        ],
      ),
    );
  }

  // STATISTICS
  Widget _buildStatistics({
    required bool isLight,
    required Color currentTextColor,
  }) {
    return Row(
      children: [
        Expanded(
          child: _buildStatItem(
            value: correctAnswers.toString(),
            label: 'Benar',
            color: const Color(0x33E0F1FD),
            isLight: isLight,
            currentTextColor: currentTextColor,
          ),
        ),

        const SizedBox(width: 18),

        Expanded(
          child: _buildStatItem(
            value: wrongAnswers.toString(),
            label: 'Salah',
            color: const Color(0x33EAE7FF),
            isLight: isLight,
            currentTextColor: currentTextColor,
          ),
        ),

        const SizedBox(width: 18),

        Expanded(
          child: _buildStatItem(
            value: score.toString(),
            label: 'Skor',
            color: const Color(0x33FBF1E2),
            isLight: isLight,
            currentTextColor: currentTextColor,
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem({
    required String value,
    required String label,
    required Color color,
    required bool isLight,
    required Color currentTextColor,
  }) {
    return Container(
      height: 105,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: isLight
            ? const Color(0x66B8C1CD)
            : color,
        borderRadius: BorderRadius.circular(9),
        border: isLight
            ? Border.all(
                color: Colors.white.withValues(alpha: 0.65),
                width: 0.7,
              )
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            value,
            style: TextStyle(
              color: currentTextColor,
              fontSize: 24,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
            ),
          ),

          Text(
            label,
            style: TextStyle(
              color: currentTextColor,
              fontSize: 15,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }

  // FEEDBACK
  Widget _buildFeedback({
    required bool isLight,
    required Color currentTextColor,
  }) {
    final String feedback;

    if (score >= 90) {
      feedback =
          'Luar biasa!\n'
          'Kamu sudah memahami materi dengan sangat baik. '
          'Pertahankan kemampuanmu!';
    } else if (score >= 70) {
      feedback =
          'Hampir sempurna\n'
          'Kamu sudah memahami sebagian besar materi. '
          'Ulangi bagian yang masih perlu ditingkatkan ya.';
    } else {
      feedback =
          'Tetap semangat!\n'
          'Kamu masih perlu berlatih. Coba pelajari kembali '
          'materi yang belum kamu kuasai.';
    }

    return _glassContainer(
      isLight: isLight,
      radius: 8,
      padding: const EdgeInsets.all(15),
      darkColor: const Color(0x33626B78),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          feedback,
          style: TextStyle(
            color: currentTextColor,
            fontSize: 13,
            fontFamily: 'Poppins',
            height: 1.6,
          ),
        ),
      ),
    );
  }

  // WEAK TOPICS
  Widget _buildWeakTopics({
    required bool isLight,
    required Color currentTextColor,
    required Color currentMutedColor,
  }) {
    return _glassContainer(
      isLight: isLight,
      radius: 12,
      padding: const EdgeInsets.all(10),
      darkColor: const Color(0x33929EAE),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Perlu diulang',
            style: TextStyle(
              color: currentTextColor,
              fontSize: 14,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 12),

          if (weakTopics.isEmpty)
            Text(
              'Tidak ada materi yang perlu diulang.',
              style: TextStyle(
                color: currentTextColor,
                fontSize: 11,
                fontFamily: 'Poppins',
              ),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: weakTopics.map((topic) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isLight
                        ? const Color(0x33D37676)
                        : const Color(0x33D37676),
                    borderRadius: BorderRadius.circular(6),
                    border: isLight
                        ? Border.all(
                            color: Colors.white.withValues(alpha: 0.35),
                            width: 0.5,
                          )
                        : null,
                  ),
                  child: Text(
                    topic,
                    style: TextStyle(
                      color: currentTextColor,
                      fontSize: 11,
                      fontFamily: 'Poppins',
                    ),
                  ),
                );
              }).toList(),
            ),

          const SizedBox(height: 10),

          Align(
            alignment: Alignment.centerRight,
            child: Icon(
              Icons.pets_rounded,
              size: 70,
              color: isLight
                  ? const Color(0xFF3457D5)
                  : const Color(0xFF3457D5),
            ),
          ),
        ],
      ),
    );
  }

  // ACTION BUTTONS
  Widget _buildActionButtons(
    BuildContext context, {
    required bool isLight,
  }) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: onRetryWeakTopics ??
                () {
                  Navigator.pop(context, false);
                },
            style: ElevatedButton.styleFrom(
              backgroundColor: blue,
              foregroundColor: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
            ),
            child: const Text(
              'Ulangi materi lemah',
              style: TextStyle(
                fontSize: 15,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isLight
                  ? const Color(0xFF484C4F)
                  : const Color(0xCC484C4F),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
            ),
            child: const Text(
              'Selesaikan',
              style: TextStyle(
                fontSize: 15,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
