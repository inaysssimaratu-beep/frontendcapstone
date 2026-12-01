
import 'dart:ui';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';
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

  List<MapEntry<String, String>> getOptions(
    GrammarQuestion question,
  ) {
    final options = question.options.entries.toList();
    options.sort((a, b) => a.key.compareTo(b.key));
    return options;
  }

  // NEXT QUESTION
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

  // QUIZ RESULT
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
    final controller = AppThemeController.instance;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final isLight = controller.themeMode == ThemeMode.light;

        final currentTextColor = isLight
            ? const Color(0xFF1A1A1A)
            : textColor;

        final currentMutedColor = isLight
            ? const Color(0xFF696969)
            : mutedColor;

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
              child: FutureBuilder<List<GrammarQuestion>>(
                future: questionsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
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
                          style: TextStyle(
                            color: currentTextColor,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    );
                  }

                  final questions = snapshot.data ?? [];

                  if (questions.isEmpty) {
                    return Center(
                      child: Text(
                        'Soal untuk level ini belum tersedia.',
                        style: TextStyle(
                          color: currentTextColor,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    );
                  }

                  return _buildQuizContent(
                    questions,
                    isLight: isLight,
                    currentTextColor: currentTextColor,
                    currentMutedColor: currentMutedColor,
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  // QUIZ CONTENT
  Widget _buildQuizContent(
    List<GrammarQuestion> questions, {
    required bool isLight,
    required Color currentTextColor,
    required Color currentMutedColor,
  }) {
    final question = questions[currentQuestion];

    return Column(
      children: [
        _buildHeader(
          isLight: isLight,
          currentTextColor: currentTextColor,
          currentMutedColor: currentMutedColor,
        ),

        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 23, 16, 24),
            child: Column(
              children: [
                _buildInstruction(
                  isLight: isLight,
                  currentTextColor: currentTextColor,
                ),

                const SizedBox(height: 17),

                _buildQuestionCard(
                  question,
                  isLight: isLight,
                  currentTextColor: currentTextColor,
                ),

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

  // HEADER
  Widget _buildHeader({
    required bool isLight,
    required Color currentTextColor,
    required Color currentMutedColor,
  }) {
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
                Text(
                  'Quiz',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: currentTextColor,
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
                  style: TextStyle(
                    color: currentMutedColor,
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
              color: isLight
                  ? Colors.white.withValues(alpha: 0.7)
                  : const Color(0xFFD9E0EF),
            ),
          ),
        ],
      ),
    );
  }

  // GLASS SURFACE
  Widget _buildGlassSurface({
    required Widget child,
    required bool isLight,
    required EdgeInsetsGeometry padding,
    required double radius,
    required Color darkColor,
    Color? darkBorder,
  }) {
    final container = Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: isLight
            ? const Color(0x66B8C1CD)
            : darkColor,
        borderRadius: BorderRadius.circular(radius),
        border: isLight
            ? Border.all(
                color: Colors.white.withValues(alpha: 0.70),
                width: 0.8,
              )
            : darkBorder != null
                ? Border.all(
                    color: darkBorder,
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

  // INSTRUCTION
  Widget _buildInstruction({
    required bool isLight,
    required Color currentTextColor,
  }) {
    return _buildGlassSurface(
      isLight: isLight,
      radius: 12,
      padding: const EdgeInsets.symmetric(
        horizontal: 19,
        vertical: 12,
      ),
      darkColor: const Color(0x33FBF1E2),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          'Petunjuk\n'
          'Pilih jawaban yang paling tepat.\n'
          'Kerjakan semua soal untuk menyelesaikan kuis level ini.',
          style: TextStyle(
            color: currentTextColor,
            fontSize: 12,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w400,
            height: 1.35,
          ),
        ),
      ),
    );
  }

  // QUESTION CARD
  Widget _buildQuestionCard(
    GrammarQuestion question, {
    required bool isLight,
    required Color currentTextColor,
  }) {
    final options = getOptions(question);

    return _buildGlassSurface(
      isLight: isLight,
      radius: 12,
      padding: const EdgeInsets.all(14),
      darkColor: Colors.white.withValues(alpha: 0.10),
      darkBorder: const Color(0xFFD9E0EF),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // QUESTION NUMBER
          Container(
            height: 28,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: isLight
                  ? const Color(0x33929EAE)
                  : const Color(0xFFEAE7FF),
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
                  style: TextStyle(
                    color: currentTextColor,
                    fontSize: 10,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // QUESTION TEXT
          SizedBox(
            width: double.infinity,
            child: Text(
              question.text,
              style: TextStyle(
                color: currentTextColor,
                fontSize: 18,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // ANSWER OPTIONS
          ...List.generate(options.length, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildOption(
                index: index,
                label: options[index].key,
                answer: options[index].value,
                isLight: isLight,
                currentTextColor: currentTextColor,
              ),
            );
          }),

          const SizedBox(height: 1),

          // HUSKY IMAGE
          Container(
            width: 156,
            height: 85,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isLight
                  ? Colors.white.withValues(alpha: 0.20)
                  : const Color(0xFFF6F8FC),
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

  // ANSWER OPTION
  Widget _buildOption({
    required int index,
    required String label,
    required String answer,
    required bool isLight,
    required Color currentTextColor,
  }) {
    final isSelected = selectedAnswer == index;

    final backgroundColor = isLight
        ? isSelected
            ? blue.withValues(alpha: 0.14)
            : const Color(0x66B8C1CD)
        : isSelected
            ? const Color(0x33EAE7FF)
            : Colors.white.withValues(alpha: 0.10);

    final borderColor = isSelected
        ? blue
        : isLight
            ? Colors.white.withValues(alpha: 0.80)
            : const Color(0xFFD9E0EF);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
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
          color: backgroundColor,
          border: Border.all(
            width: isSelected ? 1.3 : 1,
            color: borderColor,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            // OPTION LABEL
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isLight
                    ? Colors.white.withValues(alpha: 0.65)
                    : isSelected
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
                  color: isSelected ? blue : currentTextColor,
                  fontSize: 13,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(width: 14),

            // ANSWER TEXT
            Expanded(
              child: Text(
                answer,
                style: TextStyle(
                  color: currentTextColor,
                  fontSize: 14,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            // SELECTED INDICATOR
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

  // NEXT BUTTON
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
