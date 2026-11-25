
import 'package:flutter/material.dart';
import '../../models/grammar_material.dart';

class GrammarDetailScreen extends StatelessWidget {
  final GrammarMaterial material;

  const GrammarDetailScreen({
    super.key,
    required this.material,
  });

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
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: _buildContent(context),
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
                  style: const TextStyle(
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
                  style: const TextStyle(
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
              color: const Color(0xFFD9E0EF),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Penjelasan materi
          _buildDescriptionCard(),

          const SizedBox(height: 22),

          // Poin penting
          if (material.keyPoints.isNotEmpty) ...[
            _buildSectionTitle('Poin Penting'),
            const SizedBox(height: 14),
            ...material.keyPoints.asMap().entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _buildKeyPointCard(
                  entry.key + 1,
                  entry.value,
                ),
              ),
            ),
          ],

          const SizedBox(height: 12),

          // Contoh
          if (material.examples.isNotEmpty) ...[
            _buildSectionTitle('Contoh'),
            const SizedBox(height: 14),
            ...material.examples.asMap().entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _buildExampleCard(
                  entry.key + 1,
                  entry.value,
                ),
              ),
            ),
          ],

          const SizedBox(height: 12),

          // Kesalahan umum
          if (material.commonMistakes.isNotEmpty) ...[
            _buildSectionTitle('Kesalahan Umum'),
            const SizedBox(height: 14),
            ...material.commonMistakes.map(
              (mistake) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildMistakeCard(
                  mistake.incorrect,
                  mistake.correct,
                ),
              ),
            ),
          ],

          const SizedBox(height: 12),

          // Tips TOEFL
          _buildSectionTitle('Tips TOEFL ITP'),
          const SizedBox(height: 14),
          _buildTipsCard(),

          const SizedBox(height: 24),

          // Tombol menyelesaikan materi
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
                  foregroundColor: Colors.black,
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

  Widget _buildDescriptionCard() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 111),
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      decoration: BoxDecoration(
        color: const Color(0x33D9D9D9),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        material.introduction,
        style: const TextStyle(
          color: textColor,
          fontSize: 12,
          fontFamily: 'Poppins',
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: textColor,
        fontSize: 15,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
    );
  }

  Widget _buildKeyPointCard(int number, String content) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          width: 0.7,
          color: const Color(0xFFD9E0EF),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0x33D9D9D9),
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
              style: const TextStyle(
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

  Widget _buildExampleCard(int number, String example) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          width: 0.7,
          color: const Color(0xFFD9E0EF),
        ),
      ),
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
              style: const TextStyle(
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

  Widget _buildMistakeCard(String incorrect, String correct) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          width: 0.7,
          color: const Color(0xFFD9E0EF),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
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
            style: const TextStyle(
              color: textColor,
              fontSize: 11,
              fontFamily: 'Poppins',
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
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
            style: const TextStyle(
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

  Widget _buildTipsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0x33D9D9D9),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          width: 0.7,
          color: const Color(0xFFD9E0EF),
        ),
      ),
      child: Text(
        material.toeflTips,
        style: const TextStyle(
          color: textColor,
          fontSize: 11,
          fontFamily: 'Poppins',
          height: 1.5,
        ),
      ),
    );
  }
}
