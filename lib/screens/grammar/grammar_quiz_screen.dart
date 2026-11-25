
import 'package:flutter/material.dart';

import '../../data/repositories/grammar_repository.dart';
import '../../models/grammar_question.dart';
import 'quiz_result_screen.dart';

class GrammarQuizScreen extends StatefulWidget {
  final int levelNumber;

  const GrammarQuizScreen({
    super.key,
    required this.levelNumber,
  });

  @override
  State<GrammarQuizScreen> createState() => _GrammarQuizScreenState();
}

class _GrammarQuizScreenState extends State<GrammarQuizScreen> {
  static const Color textColor = Color(0xFF202B45);
  static const Color mutedColor = Color(0xFF64748B);
  static const Color blue = Color(0xFF3457D5);

  final GrammarRepository repository = DummyGrammarRepository();

  late Future<List<GrammarQuestion>> questionsFuture;

  int currentQuestion = 0;
  int? selectedAnswer;
  int correctAnswers = 0;

  final List<String> weakTopics = [];
  final List<GrammarAnswer> answerRecords = [];

  @override
  void initState() {
    super.initState();

    questionsFuture = repository.getQuestions(
      level: widget.levelNumber,
    );
  }

  List<MapEntry<String, String>> getOptions(GrammarQuestion question) {
    final options = question.options.entries.toList();

    options.sort((a, b) => a.key.compareTo(b.key));

    return options;
  }

  void nextQuestion(List<GrammarQuestion> questions) {
    if (selectedAnswer == null) return;

    final question = questions[currentQuestion];
    final options = getOptions(question);

    final selectedOption = options[selectedAnswer!].key;
    final isCorrect = selectedOption == question.correctOption;

    if (isCorrect) {
      correctAnswers++;
    } else {
      if (!weakTopics.contains(question.materialTitle)) {
        weakTopics.add(question.materialTitle);
      }
    }

    answerRecords.add(
      GrammarAnswer(
        questionId: question.id,
        competencyId: question.competencyId,
        materialId: question.materialId,
        selectedOption: selectedOption,
        isCorrect: isCorrect,
      ),
    );

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
      });
    } else {
      showQuizResult(questions);
    }
  }

  Future<void> showQuizResult(
    List<GrammarQuestion> questions,
  ) async {
    final wrongAnswers = questions.length - correctAnswers;

    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => QuizResultScreen(
          correctAnswers: correctAnswers,
          wrongAnswers: wrongAnswers,
          totalQuestions: questions.length,
          weakTopics: weakTopics,
        ),
      ),
    );

    if (result == true && mounted) {
      Navigator.pop(context, true);
    }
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
          child: FutureBuilder<List<GrammarQuestion>>(
            future: questionsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (snapshot.hasError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      'Gagal memuat soal.\n${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: textColor,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),
                );
              }

              final questions = snapshot.data ?? [];

              if (questions.isEmpty) {
                return const Center(
                  child: Text(
                    'Soal untuk level ini belum tersedia.',
                    style: TextStyle(
                      color: textColor,
                      fontFamily: 'Poppins',
                    ),
                  ),
                );
              }

              return _buildQuizContent(questions);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildQuizContent(List<GrammarQuestion> questions) {
    final question = questions[currentQuestion];

    return Column(
      children: [
        _buildHeader(),

        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 23, 16, 24),
            child: Column(
              children: [
                _buildInstruction(),

                const SizedBox(height: 17),

                _buildQuestionCard(question),

                const SizedBox(height: 17),

                Align(
                  alignment: Alignment.centerRight,
                  child: _buildNextButton(questions),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 115,
      child: Stack(
        children: [
          Positioned(
            left: 20,
            right: 20,
            top: 33,
            child: Column(
              children: [
                const Text(
                  'Quiz',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 22,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Level ${widget.levelNumber}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: mutedColor,
                    fontSize: 12,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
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

  Widget _buildInstruction() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 19,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: const Color(0x33FBF1E2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Align(
        alignment: Alignment.centerLeft,
        child: Text(
          'Petunjuk\n'
          'Pilih jawaban yang paling tepat.\n'
          'Kerjakan semua soal untuk menyelesaikan kuis level ini.',
          style: TextStyle(
            color: textColor,
            fontSize: 12,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w400,
            height: 1.35,
          ),
        ),
      ),
    );
  }

  Widget _buildQuestionCard(GrammarQuestion question) {
    final options = getOptions(question);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        border: Border.all(
          width: 1,
          color: const Color(0xFFD9E0EF),
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 28,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFEAE7FF),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.help_outline_rounded,
                  size: 14,
                  color: blue,
                ),
                const SizedBox(width: 5),
                Text(
                  'Question ${currentQuestion + 1}',
                  style: const TextStyle(
                    color: textColor,
                    fontSize: 10,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: Text(
              question.text,
              style: const TextStyle(
                color: textColor,
                fontSize: 18,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),
          ),

          const SizedBox(height: 16),

          ...List.generate(options.length, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildOption(
                index: index,
                label: options[index].key,
                answer: options[index].value,
              ),
            );
          }),

          const SizedBox(height: 1),

          Container(
            width: 156,
            height: 85,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFF6F8FC),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Image.asset(
              'images/husky_senyum.png',
              width: 80,
              height: 80,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption({
    required int index,
    required String label,
    required String answer,
  }) {
    final isSelected = selectedAnswer == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedAnswer = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: double.infinity,
        height: 49,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0x33EAE7FF)
              : Colors.white.withValues(alpha: 0.10),
          border: Border.all(
            width: isSelected ? 1.3 : 1,
            color: isSelected
                ? blue
                : const Color(0xFFD9E0EF),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white
                    : const Color(0xFFF6F8FC),
                shape: BoxShape.circle,
                border: Border.all(
                  width: 1,
                  color: isSelected
                      ? blue
                      : const Color(0xFFD9E0EF),
                ),
              ),
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected ? blue : textColor,
                  fontSize: 13,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Text(
                answer,
                style: const TextStyle(
                  color: textColor,
                  fontSize: 14,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            if (isSelected)
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: blue,
                size: 21,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildNextButton(List<GrammarQuestion> questions) {
    return SizedBox(
      width: 102,
      height: 44,
      child: ElevatedButton(
        onPressed: selectedAnswer == null
            ? null
            : () => nextQuestion(questions),
        style: ElevatedButton.styleFrom(
          backgroundColor: blue,
          disabledBackgroundColor: const Color(0xFF8993AC),
          foregroundColor: Colors.white,
          elevation: 3,
          shadowColor: Colors.black.withValues(alpha: 0.25),
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: const Text(
          'Lanjut',
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
