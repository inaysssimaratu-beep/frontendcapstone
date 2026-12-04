
import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';

class TryoutResultScreen extends StatelessWidget {
  final int correctAnswers;
  final int wrongAnswers;
  final int totalQuestions;
  final int elapsedSeconds;
  final Map<int, int> answers;
  final List<Map<String, dynamic>> questions;

  const TryoutResultScreen({
    super.key,
    required this.correctAnswers,
    required this.wrongAnswers,
    required this.totalQuestions,
    required this.elapsedSeconds,
    required this.answers,
    required this.questions,
  });

  static const Color blue = Color(0xFF3457D5);
  static const Color green = Color(0xFF16A36A);
  static const Color red = Color(0xFFD9534F);

  int get accuracy {
    if (totalQuestions == 0) return 0;
    return ((correctAnswers / totalQuestions) * 100).round();
  }

  String get formattedTime {
    final minutes = elapsedSeconds ~/ 60;
    final seconds = elapsedSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  String get feedback {
    if (accuracy >= 90) {
      return 'Excellent!\nKamu berhasil menjawab sebagian besar soal dengan benar. Pertahankan kemampuanmu!';
    } else if (accuracy >= 70) {
      return 'Good Job!\nKamu sudah memahami sebagian besar soal. Terus tingkatkan kemampuan bahasa Inggrismu!';
    } else {
      return 'Keep Learning!\nJangan menyerah. Pelajari kembali materi yang belum kamu kuasai dan coba lagi!';
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeController = AppThemeController.instance;

    return AnimatedBuilder(
      animation: themeController,
      builder: (context, child) {
        final isLight =
            themeController.themeMode == ThemeMode.light;

        // BACKGROUND SAMA DENGAN TRYOUT SCREEN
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

        final feedbackColor = isLight
            ? Colors.white.withValues(alpha: 0.45)
            : const Color(0x33D9D9D9);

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
              child: Column(
                children: [
                  // HEADER
                  SizedBox(
                    height: 65,
                    child: Center(
                      child: Text(
                        'TOEFL Result',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 22,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        18, 12, 18, 24,
                      ),
                      child: Column(
                        children: [
                          // RESULT CARD
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: cardColor,
                              border: Border.all(
                                color: cardBorder,
                              ),
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.emoji_events_rounded,
                                  size: 65,
                                  color: Color(0xFFE5AD45),
                                ),

                                const SizedBox(height: 8),

                                Text(
                                  'Tryout Completed!',
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 19,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  '$correctAnswers dari $totalQuestions '
                                  'jawaban benar',
                                  style: TextStyle(
                                    color: mutedColor,
                                    fontSize: 11,
                                    fontFamily: 'Poppins',
                                  ),
                                ),

                                const SizedBox(height: 24),

                                // ACCURACY
                                Text(
                                  '$accuracy%',
                                  style: const TextStyle(
                                    color: blue,
                                    fontSize: 42,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),

                                Text(
                                  'Accuracy',
                                  style: TextStyle(
                                    color: mutedColor,
                                    fontSize: 12,
                                    fontFamily: 'Poppins',
                                  ),
                                ),

                                const SizedBox(height: 22),

                                // STATISTICS
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildStat(
                                        correctAnswers.toString(),
                                        'Benar',
                                        const Color(0xFFDFF5EA),
                                        green,
                                        textColor,
                                      ),
                                    ),

                                    const SizedBox(width: 9),

                                    Expanded(
                                      child: _buildStat(
                                        wrongAnswers.toString(),
                                        'Salah',
                                        const Color(0xFFFCE4E4),
                                        red,
                                        textColor,
                                      ),
                                    ),

                                    const SizedBox(width: 9),

                                    Expanded(
                                      child: _buildStat(
                                        formattedTime,
                                        'Waktu',
                                        const Color(0xFFEAE7FF),
                                        blue,
                                        textColor,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 20),

                                // FEEDBACK
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: feedbackColor,
                                    borderRadius:
                                        BorderRadius.circular(9),
                                  ),
                                  child: Text(
                                    feedback,
                                    style: TextStyle(
                                      color: textColor,
                                      fontSize: 12,
                                      fontFamily: 'Poppins',
                                      height: 1.6,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 22),

                          // REVIEW TITLE
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Review Jawaban',
                              style: TextStyle(
                                color: textColor,
                                fontSize: 16,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          // REVIEW LIST
                          ...List.generate(
                            questions.length,
                            (index) {
                              return Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 10,
                                ),
                                child: _buildReviewCard(
                                  index,
                                  textColor,
                                  mutedColor,
                                  cardColor,
                                  cardBorder,
                                  feedbackColor,
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 15),

                          // BACK BUTTON
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: blue,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(24),
                                ),
                              ),
                              child: const Text(
                                'Kembali ke Tryout',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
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

  Widget _buildStat(
    String value,
    String label,
    Color background,
    Color foreground,
    Color textColor,
  ) {
    return Container(
      height: 75,
      padding: const EdgeInsets.symmetric(
        horizontal: 4,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: TextStyle(
              color: foreground,
              fontSize: 17,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 10,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(
    int index,
    Color textColor,
    Color mutedColor,
    Color cardColor,
    Color cardBorder,
    Color feedbackColor,
  ) {
    final question = questions[index];
    final options = question['options'] as List<String>;

    final correctIndex = question['answer'] as int;
    final selectedIndex = answers[index];

    final isCorrect = selectedIndex == correctIndex;

    final explanation =
        question['explanation']?.toString();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: cardColor,
        border: Border.all(
          color: cardBorder,
        ),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // QUESTION HEADER
          Row(
            children: [
              Text(
                'Question ${index + 1}',
                style: TextStyle(
                  color: textColor,
                  fontSize: 11,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700,
                ),
              ),

              const Spacer(),

              Icon(
                isCorrect
                    ? Icons.check_circle_rounded
                    : Icons.cancel_rounded,
                color: isCorrect ? green : red,
                size: 17,
              ),

              const SizedBox(width: 4),

              Text(
                isCorrect ? 'Benar' : 'Salah',
                style: TextStyle(
                  color: isCorrect ? green : red,
                  fontSize: 10,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // QUESTION
          Text(
            question['question'] as String,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 12),

          // USER ANSWER
          Text(
            'Jawaban kamu:',
            style: TextStyle(
              color: mutedColor,
              fontSize: 10,
              fontFamily: 'Poppins',
            ),
          ),

          const SizedBox(height: 3),

          Text(
            selectedIndex != null &&
                    selectedIndex >= 0 &&
                    selectedIndex < options.length
                ? '${String.fromCharCode(65 + selectedIndex)}. '
                    '${options[selectedIndex]}'
                : 'Belum dijawab',
            style: TextStyle(
              color: isCorrect ? green : red,
              fontSize: 11,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
          ),

          // CORRECT ANSWER
          if (!isCorrect) ...[
            const SizedBox(height: 9),

            Text(
              'Jawaban benar:',
              style: TextStyle(
                color: mutedColor,
                fontSize: 10,
                fontFamily: 'Poppins',
              ),
            ),

            const SizedBox(height: 3),

            Text(
              '${String.fromCharCode(65 + correctIndex)}. '
              '${options[correctIndex]}',
              style: const TextStyle(
                color: green,
                fontSize: 11,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
              ),
            ),
          ],

          // EXPLANATION
          if (explanation != null &&
              explanation.trim().isNotEmpty) ...[
            const SizedBox(height: 13),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: feedbackColor,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.lightbulb_outline_rounded,
                        color: blue,
                        size: 16,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Explanation',
                        style: TextStyle(
                          color: blue,
                          fontSize: 11,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 7),

                  Text(
                    explanation,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 11,
                      fontFamily: 'Poppins',
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
