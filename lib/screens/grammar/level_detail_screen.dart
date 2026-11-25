
import 'package:flutter/material.dart';

import '../../data/repositories/grammar_repository.dart';
import '../../models/grammar_material.dart';
import 'grammar_detail_screen.dart';
import 'grammar_quiz_screen.dart';
import 'level_complete_screen.dart';

class LevelDetailScreen extends StatefulWidget {
  final String levelTitle;
  final int levelNumber;
  final String? nextLevelTitle;

  const LevelDetailScreen({
    super.key,
    required this.levelTitle,
    required this.levelNumber,
    this.nextLevelTitle,
  });

  @override
  State<LevelDetailScreen> createState() => _LevelDetailScreenState();
}

class _LevelDetailScreenState extends State<LevelDetailScreen> {
  static const Color textColor = Color(0xFF202B45);
  static const Color mutedColor = Color(0xFF64748B);
  static const Color blue = Color(0xFF0593C6);

  final GrammarRepository repository = DummyGrammarRepository();

  late Future<List<GrammarMaterial>> materialsFuture;

  int currentLessonIndex = 0;
  bool isProcessing = false;

  final List<IconData> lessonIcons = [
    Icons.menu_book_rounded,
    Icons.library_books_rounded,
    Icons.edit_note_rounded,
    Icons.view_list_rounded,
    Icons.article_rounded,
  ];

  @override
  void initState() {
    super.initState();
    materialsFuture = repository.getMaterials(
      level: widget.levelNumber,
    );
  }

  Future<void> continueLearning(
    List<GrammarMaterial> materials,
  ) async {
    if (isProcessing || currentLessonIndex >= materials.length) return;

    setState(() {
      isProcessing = true;
    });

    final selectedMaterial = materials[currentLessonIndex];

    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => GrammarDetailScreen(
          material: selectedMaterial,
        ),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      setState(() {
        currentLessonIndex++;
      });

      if (currentLessonIndex == materials.length) {
        await startFinalQuiz();
        return;
      }
    }

    if (mounted) {
      setState(() {
        isProcessing = false;
      });
    }
  }

  Future<void> startFinalQuiz() async {
    final quizResult = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => GrammarQuizScreen(
          levelNumber: widget.levelNumber,
),
      ),
    );

    if (!mounted || quizResult != true) {
      if (mounted) {
        setState(() {
          isProcessing = false;
        });
      }
      return;
    }

    final action = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => LevelCompleteScreen(
          levelNumber: widget.levelNumber,
          levelTitle: widget.levelTitle,
          nextLevelTitle: widget.nextLevelTitle,
        ),
      ),
    );

    if (!mounted) return;

    if (action == 'retry') {
      setState(() {
        currentLessonIndex = 0;
        isProcessing = false;
      });
    } else if (action == 'next') {
      Navigator.pop(context, true);
    } else {
      setState(() {
        isProcessing = false;
      });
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
          child: FutureBuilder<List<GrammarMaterial>>(
            future: materialsFuture,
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
                      'Gagal memuat materi.\n${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: textColor,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),
                );
              }

              final materials = snapshot.data ?? [];

              if (materials.isEmpty) {
                return const Center(
                  child: Text(
                    'Materi untuk level ini belum tersedia.',
                    style: TextStyle(
                      color: textColor,
                      fontFamily: 'Poppins',
                    ),
                  ),
                );
              }

              return _buildLevelContent(materials);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLevelContent(List<GrammarMaterial> materials) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight - 36,
            ),
            child: Column(
              children: [
                const SizedBox(height: 4),

                Text(
                  'Level ${widget.levelNumber}',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),

                Text(
                  widget.levelTitle,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    color: mutedColor,
                  ),
                ),

                const SizedBox(height: 14),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0x33EAE7FF),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    'Tentang level ini\n'
                    'Pelajari semua materi secara berurutan, '
                    'kemudian kerjakan satu kuis di akhir level.\n'
                    '${materials.length} materi · Kuis akhir level',
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      height: 1.45,
                      color: textColor,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Your Learning Path',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                ...List.generate(materials.length, (index) {
                  final material = materials[index];

                  final isCompleted = index < currentLessonIndex;
                  final isCurrent = index == currentLessonIndex;
                  final isLocked = index > currentLessonIndex;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildLessonCard(
                      title: material.title,
                      icon: lessonIcons[index % lessonIcons.length],
                      isCompleted: isCompleted,
                      isCurrent: isCurrent,
                      isLocked: isLocked,
                    ),
                  );
                }),

                const SizedBox(height: 12),

                SizedBox(
                  width: 214,
                  height: 42,
                  child: ElevatedButton(
                    onPressed: currentLessonIndex >= materials.length ||
                            isProcessing
                        ? null
                        : () => continueLearning(materials),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xCC0593C6),
                      disabledBackgroundColor: Colors.grey,
                      foregroundColor: Colors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: Text(
                      currentLessonIndex >= materials.length
                          ? 'Materi Selesai'
                          : 'Lanjutkan belajar',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLessonCard({
    required String title,
    required IconData icon,
    required bool isCompleted,
    required bool isCurrent,
    required bool isLocked,
  }) {
    final iconColor = isLocked ? mutedColor : const Color(0xFF3457D5);

    return Container(
      width: double.infinity,
      height: 73,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        border: Border.all(
          color: isCurrent
              ? const Color(0xFFEAE7FF)
              : const Color(0xFFD9E0EF),
          width: isCurrent ? 1.5 : 0.8,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const SizedBox(width: 8),

          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: isCompleted ? blue : const Color(0xFFEAE7FF),
              shape: BoxShape.circle,
              border: isCurrent
                  ? Border.all(color: blue, width: 2.5)
                  : null,
            ),
            child: isCompleted
                ? const Icon(
                    Icons.check,
                    size: 17,
                    color: Colors.white,
                  )
                : null,
          ),

          const SizedBox(width: 10),

          Container(
            width: 33,
            height: 33,
            decoration: BoxDecoration(
              color: const Color(0xFFEAE7FF),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Icon(
              icon,
              size: 20,
              color: iconColor,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              maxLines: 2,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isLocked ? mutedColor : textColor,
              ),
            ),
          ),

          if (isCurrent)
            Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFEAE7FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Current',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 9,
                  color: Color(0xFF3457D5),
                ),
              ),
            ),

          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
