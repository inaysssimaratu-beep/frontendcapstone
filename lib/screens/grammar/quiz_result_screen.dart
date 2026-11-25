
import 'package:flutter/material.dart';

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
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
                  child: Column(
                    children: [
                      _buildResultCard(),
                      const SizedBox(height: 32),
                      _buildActionButtons(context),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 108,
      child: Stack(
        children: [
          Positioned(
            left: 20,
            right: 20,
            top: 42,
            child: const Text(
              'Quiz Result',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textColor,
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

  Widget _buildResultCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(19, 35, 19, 19),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildStatistics(),

          const SizedBox(height: 32),

          _buildFeedback(),

          const SizedBox(height: 12),

          _buildWeakTopics(),
        ],
      ),
    );
  }

  Widget _buildStatistics() {
    return Row(
      children: [
        Expanded(
          child: _buildStatItem(
            value: correctAnswers.toString(),
            label: 'Benar',
            color: const Color(0x33E0F1FD),
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: _buildStatItem(
            value: wrongAnswers.toString(),
            label: 'Salah',
            color: const Color(0x33EAE7FF),
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: _buildStatItem(
            value: score.toString(),
            label: 'Skor',
            color: const Color(0x33FBF1E2),
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem({
    required String value,
    required String label,
    required Color color,
  }) {
    return Container(
      height: 105,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 24,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: textColor,
              fontSize: 15,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedback() {
    final String feedback;

    if (score >= 90) {
      feedback =
          'Luar biasa!\nKamu sudah memahami materi dengan sangat baik. Pertahankan kemampuanmu!';
    } else if (score >= 70) {
      feedback =
          'Hampir sempurna\nKamu sudah memahami sebagian besar materi. Ulangi bagian yang masih perlu ditingkatkan ya.';
    } else {
      feedback =
          'Tetap semangat!\nKamu masih perlu berlatih. Coba pelajari kembali materi yang belum kamu kuasai.';
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0x33626B78),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        feedback,
        style: const TextStyle(
          color: textColor,
          fontSize: 13,
          fontFamily: 'Poppins',
          height: 1.6,
        ),
      ),
    );
  }

  Widget _buildWeakTopics() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0x33929EAE),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Perlu diulang',
            style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 12),

          if (weakTopics.isEmpty)
            const Text(
              'Tidak ada materi yang perlu diulang.',
              style: TextStyle(
                color: textColor,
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
                    color: const Color(0x33D37676),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    topic,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 11,
                      fontFamily: 'Poppins',
                    ),
                  ),
                );
              }).toList(),
            ),

          const SizedBox(height: 10),

          const Align(
            alignment: Alignment.centerRight,
            child: Icon(
              Icons.pets_rounded,
              size: 70,
              color: Color(0xFF3457D5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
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
              backgroundColor: const Color(0xCC484C4F),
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
