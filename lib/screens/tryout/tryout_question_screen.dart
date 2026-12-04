
import 'dart:async';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';
import 'tryout_result_screen.dart';

class TryoutQuestionScreen extends StatefulWidget {
  const TryoutQuestionScreen({super.key});

  @override
  State<TryoutQuestionScreen> createState() =>
      _TryoutQuestionScreenState();
}

class _TryoutQuestionScreenState
    extends State<TryoutQuestionScreen> {
  static const Color blue = Color(0xFF3457D5);

  int currentQuestion = 0;
  int? selectedAnswer;
  int elapsedSeconds = 0;

  Timer? timer;

  final List<Map<String, dynamic>> questions = [
    {
      'question':
          'soal tryout\nbahbahbajbafjdsfjsfsdifjsdofjdsfd\nsofjsodfnskfsoaf i love u so much',
      'options': [
        'i dont love you',
        'hbjbsjkns',
        'jnbkjsblkf',
        'hagdeuwghed',
      ],
      'answer': 0,
      'explanation':
          'The subject "She" requires a verb with -s in the simple present tense. Therefore, "She goes to school" is correct.',
    },
    {
      'question': 'Choose the correct sentence.',
      'options': [
        'She go to school',
        'She goes to school',
        'She going school',
        'She gone to school',
      ],
      'answer': 1,
      'explanation':
          'The subject "She" requires a verb with -s in the simple present tense. Therefore, "She goes to school" is correct.',
    },
    {
      'question': 'What is the opposite of "Beautiful"?',
      'options': [
        'Pretty',
        'Lovely',
        'Ugly',
        'Wonderful',
      ],
      'answer': 2,
    },
    {
      'question': 'Choose the correct word: I ___ a student.',
      'options': ['Am', 'Is', 'Are', 'Be'],
      'answer': 0,
    },
    {
      'question': 'What is the past tense of "Go"?',
      'options': ['Goed', 'Gone', 'Going', 'Went'],
      'answer': 3,
    },
    {
      'question': 'Choose the correct article: ___ apple.',
      'options': ['A', 'An', 'Thee', 'No article'],
      'answer': 1,
    },
    {
      'question': 'Which word is a noun?',
      'options': [
        'Beautiful',
        'Quickly',
        'Happiness',
        'Run',
      ],
      'answer': 2,
    },
    {
      'question': 'Choose the correct sentence.',
      'options': [
        'They is happy',
        'They are happy',
        'They am happy',
        'They be happy',
      ],
      'answer': 1,
    },
    {
      'question': 'What is the synonym of "Begin"?',
      'options': [
        'Start',
        'Finish',
        'Stop',
        'Close',
      ],
      'answer': 0,
    },
    {
      'question':
          'Choose the correct form: He ___ English every day.',
      'options': [
        'Study',
        'Studying',
        'Studies',
        'Studied',
      ],
      'answer': 2,
    },
  ];

  final Map<int, int> answers = {};

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (!mounted) return;

        setState(() {
          elapsedSeconds++;
        });
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  String get formattedTime {
    final minutes = elapsedSeconds ~/ 60;
    final seconds = elapsedSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}.'
        '${seconds.toString().padLeft(2, '0')}';
  }

  void selectAnswer(int index) {
    setState(() {
      selectedAnswer = index;
      answers[currentQuestion] = index;
    });
  }

  void nextQuestion() {
    if (selectedAnswer == null) return;

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = answers[currentQuestion];
      });
    } else {
      timer?.cancel();

      final correctAnswers =
          questions.asMap().entries.where((entry) {
        return answers[entry.key] == entry.value['answer'];
      }).length;

      final wrongAnswers =
          questions.length - correctAnswers;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => TryoutResultScreen(
            correctAnswers: correctAnswers,
            wrongAnswers: wrongAnswers,
            totalQuestions: questions.length,
            elapsedSeconds: elapsedSeconds,
            answers: Map<int, int>.from(answers),
            questions:
                List<Map<String, dynamic>>.from(questions),
          ),
        ),
      );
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

        final dividerColor = isLight
            ? const Color(0x665B6674)
            : const Color(0xFFD9E0EF);

        // ANSWER OPTIONS
        final optionColor = isLight
            ? Colors.white.withValues(alpha: 0.72)
            : Colors.white;

        final question = questions[currentQuestion];
        final options = question['options'] as List<String>;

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
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      8, 4, 18, 12,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 19,
                            color: textColor,
                          ),
                        ),

                        Text(
                          'TryOut',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 21,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const Spacer(),

                        Icon(
                          Icons.access_time_rounded,
                          color: mutedColor,
                          size: 17,
                        ),

                        const SizedBox(width: 5),

                        Text(
                          formattedTime,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 15,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Divider(
                    height: 1,
                    color: dividerColor,
                  ),

                  // SUBTITLE
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      'TOEFL Practice',
                      style: TextStyle(
                        color: mutedColor,
                        fontSize: 11,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),

                  // QUESTION NUMBER
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.only(
                        top: 8,
                        right: 18,
                        bottom: 14,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAE7FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.menu_book_rounded,
                            size: 14,
                            color: Color(0xFF202B45),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Question ${currentQuestion + 1}/${questions.length}',
                            style: const TextStyle(
                              color: Color(0xFF202B45),
                              fontSize: 11,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ILLUSTRATION
                  Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    height: 89,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDFF5EA),
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // QUESTION CARD
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.fromLTRB(
                        16, 0, 16, 12,
                      ),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: cardColor,
                        border: Border.all(
                          color: cardBorder,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(
                                8, 8, 8, 14,
                              ),
                              child: Text(
                                '${currentQuestion + 1}. ${question['question']}',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 14,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  height: 1.4,
                                ),
                              ),
                            ),

                            ...List.generate(
                              options.length,
                              (index) {
                                final isSelected =
                                    selectedAnswer == index;

                                return GestureDetector(
                                  onTap: () =>
                                      selectAnswer(index),
                                  child: Container(
                                    height: 52,
                                    margin: const EdgeInsets.only(
                                      bottom: 9,
                                    ),
                                    padding:
                                        const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? const Color(0xFFEAE7FF)
                                          : optionColor,
                                      border: Border.all(
                                        color: isSelected
                                            ? blue
                                            : cardBorder,
                                      ),
                                      borderRadius:
                                          BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 28,
                                          height: 28,
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? const Color(0xFFDFF5EA)
                                                : const Color(0xFFF6F8FC),
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: isSelected
                                                  ? blue
                                                  : const Color(0xFFD9E0EF),
                                            ),
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            String.fromCharCode(
                                              65 + index,
                                            ),
                                            style: const TextStyle(
                                              color: Color(0xFF202B45),
                                              fontSize: 12,
                                              fontFamily: 'Inter',
                                            ),
                                          ),
                                        ),

                                        const SizedBox(width: 10),

                                        Expanded(
                                          child: Text(
                                            options[index],
                                            style: TextStyle(
                                              color: textColor,
                                              fontSize: 11,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                        ),

                                        if (isSelected)
                                          const Icon(
                                            Icons.check_rounded,
                                            color: blue,
                                            size: 19,
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // NEXT BUTTON
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        16, 0, 18, 16,
                      ),
                      child: ElevatedButton(
                        onPressed: selectedAnswer == null
                            ? null
                            : nextQuestion,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue,
                          disabledBackgroundColor:
                              blue.withValues(alpha: 0.4),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 9,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          currentQuestion == questions.length - 1
                              ? 'Finish'
                              : 'Next',
                          style: const TextStyle(
                            fontSize: 14,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),

                  Divider(
                    height: 1,
                    color: dividerColor,
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
