
import 'dart:ui';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';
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
  static const Color darkTextColor = Color(0xFF202B45);
  static const Color darkMutedColor = Color(0xFF64748B);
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

  // CONTINUE LEARNING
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

  // FINAL QUIZ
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
    final controller = AppThemeController.instance;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final isLight = controller.themeMode == ThemeMode.light;

        // TEXT COLORS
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
              child: FutureBuilder<List<GrammarMaterial>>(
                future: materialsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: blue,
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          'Gagal memuat materi.\n${snapshot.error}',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: textColor,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    );
                  }

                  final materials = snapshot.data ?? [];

                  if (materials.isEmpty) {
                    return Center(
                      child: Text(
                        'Materi untuk level ini belum tersedia.',
                        style: TextStyle(
                          color: textColor,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    );
                  }

                  return _buildLevelContent(
                    materials,
                    isLight: isLight,
                    textColor: textColor,
                    mutedColor: mutedColor,
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  // LEVEL CONTENT
  Widget _buildLevelContent(
    List<GrammarMaterial> materials, {
    required bool isLight,
    required Color textColor,
    required Color mutedColor,
  }) {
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

                // LEVEL TITLE
                Text(
                  'Level ${widget.levelNumber}',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),

                Text(
                  widget.levelTitle,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    color: mutedColor,
                  ),
                ),

                const SizedBox(height: 14),

                // ABOUT LEVEL
                _buildGlassPanel(
                  isLight: isLight,
                  radius: 14,
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    'Tentang level ini\n'
                    'Pelajari semua materi secara berurutan, '
                    'kemudian kerjakan satu kuis di akhir level.\n'
                    '${materials.length} materi · Kuis akhir level',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      height: 1.45,
                      color: textColor,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // LEARNING PATH TITLE
                Align(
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

                // MATERIAL LIST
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
                      isLight: isLight,
                      textColor: textColor,
                      mutedColor: mutedColor,
                    ),
                  );
                }),

                const SizedBox(height: 12),

                // CONTINUE BUTTON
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
                      foregroundColor:
                          isLight ? Colors.white : Colors.black,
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

  // GLASS PANEL
  Widget _buildGlassPanel({
    required Widget child,
    required bool isLight,
    required double radius,
    required EdgeInsetsGeometry padding,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 12,
          sigmaY: 12,
        ),
        child: Container(
          width: double.infinity,
          padding: padding,
          decoration: BoxDecoration(
            color: isLight
                ? const Color(0x66B8C1CD)
                : const Color(0x33EAE7FF),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: isLight
                  ? Colors.white.withValues(alpha: 0.65)
                  : Colors.transparent,
              width: 0.8,
            ),
            boxShadow: isLight
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : [],
          ),
          child: child,
        ),
      ),
    );
  }

  // LESSON CARD
  Widget _buildLessonCard({
    required String title,
    required IconData icon,
    required bool isCompleted,
    required bool isCurrent,
    required bool isLocked,
    required bool isLight,
    required Color textColor,
    required Color mutedColor,
  }) {
    final iconColor = isLocked
        ? mutedColor
        : const Color(0xFF3457D5);

    final cardColor = isLight
        ? const Color(0x66B8C1CD)
        : Colors.white.withValues(alpha: 0.10);

    final cardBorder = isCurrent
        ? blue
        : isLight
            ? Colors.white.withValues(alpha: 0.75)
            : const Color(0xFFD9E0EF);

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 10,
          sigmaY: 10,
        ),
        child: Container(
          width: double.infinity,
          height: 73,
          decoration: BoxDecoration(
            color: cardColor,
            border: Border.all(
              color: cardBorder,
              width: isCurrent ? 1.5 : 0.8,
            ),
            borderRadius: BorderRadius.circular(8),
            boxShadow: isLight
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Row(
            children: [
              const SizedBox(width: 8),

              // STATUS INDICATOR
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? blue
                      : isLight
                          ? const Color(0xFFEAF0FF)
                          : const Color(0xFFEAE7FF),
                  shape: BoxShape.circle,
                  border: isCurrent
                      ? Border.all(
                          color: blue,
                          width: 2.5,
                        )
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

              // LESSON ICON
              Container(
                width: 33,
                height: 33,
                decoration: BoxDecoration(
                  color: isLight
                      ? Colors.white.withValues(alpha: 0.50)
                      : const Color(0xFFEAE7FF),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: iconColor,
                ),
              ),

              const SizedBox(width: 12),

              // LESSON TITLE
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isLocked ? mutedColor : textColor,
                  ),
                ),
              ),

              // CURRENT LABEL
              if (isCurrent)
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isLight
                        ? const Color(0xFFEAF0FF)
                        : const Color(0xFFEAE7FF),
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
        ),
      ),
    );
  }
}
