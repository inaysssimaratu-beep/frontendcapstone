
import 'dart:ui';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';
import '../../models/grammar_lesson.dart';
import '../../models/grammar_level.dart';
import '../../data/dummy/dummy_grammar.dart';
import '../../data/repositories/grammar_repository.dart';
import 'level_detail_screen.dart';

class GrammarScreen extends StatefulWidget {
  const GrammarScreen({super.key});

  @override
  State<GrammarScreen> createState() => _GrammarScreenState();
}

class _GrammarScreenState extends State<GrammarScreen> {
  static const Color primaryColor = Color(0xFF0593C6);

  final GrammarRepository repository = DummyGrammarRepository();
  final Set<String> completedIds = {};

  late Future<List<GrammarLevel>> levelsFuture;
  List<GrammarLesson> journeyLessons = [];

  @override
  void initState() {
    super.initState();
    levelsFuture = repository.getLevels();
  }

  List<GrammarLesson> createJourneyLessons(
    List<GrammarLevel> levels,
  ) {
    return levels.map((level) {
      return GrammarLesson(
        id: 'level_${level.number}',
        title: 'Level ${level.number}',
        description:
            '${level.materialCount} materi baru. '
            'Pelajari seluruh materi di bawah sebelum '
            'mengerjakan tes akhir Level ${level.number}.',
        icon: '#${level.number}',
      );
    }).toList();
  }

  Future<void> startLesson(GrammarLesson lesson) async {
    final index = journeyLessons.indexOf(lesson);

    if (index < 0) return;

    final nextLevelTitle = index + 1 < journeyLessons.length
        ? journeyLessons[index + 1].title
        : null;

    final isCompleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => LevelDetailScreen(
          levelTitle: lesson.title,
          levelNumber: index + 1,
          nextLevelTitle: nextLevelTitle,
        ),
      ),
    );

    if (isCompleted == true && mounted) {
      setState(() {
        completedIds.add(lesson.id);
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
            : const Color(0xFF202B45);

        final mutedColor = isLight
            ? const Color(0xFF696969)
            : const Color(0xFF64748B);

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

        // GLASS COLORS
        final cardColor = isLight
            ? const Color(0x66B8C1CD)
            : Colors.white.withValues(alpha: 0.10);

        final borderColor = isLight
            ? Colors.white.withValues(alpha: 0.75)
            : const Color(0xFFD9E0EF);

        final activeBorderColor = isLight
            ? primaryColor
            : const Color(0xFFEAE7FF);

        final timelineColor = isLight
            ? Colors.white.withValues(alpha: 0.75)
            : const Color(0xFFD9E0EF);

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
                  ),

                  Expanded(
                    child: FutureBuilder<List<GrammarLevel>>(
                      future: levelsFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: primaryColor,
                            ),
                          );
                        }

                        if (snapshot.hasError) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.error_outline,
                                    color: isLight
                                        ? primaryColor
                                        : Colors.white,
                                    size: 36,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Gagal memuat Grammar Journey.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: textColor,
                                      fontFamily: 'Poppins',
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  ElevatedButton(
                                    onPressed: () {
                                      setState(() {
                                        levelsFuture =
                                            repository.getLevels();
                                      });
                                    },
                                    child: const Text('Coba Lagi'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        final levels = snapshot.data ?? [];

                        journeyLessons =
                            createJourneyLessons(levels);

                        if (journeyLessons.isEmpty) {
                          return Center(
                            child: Text(
                              'Belum ada level tersedia.',
                              style: TextStyle(
                                color: textColor,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          );
                        }

                        return SingleChildScrollView(
                          padding: const EdgeInsets.only(
                            bottom: 30,
                          ),
                          child: _buildTimeline(
                            isLight: isLight,
                            textColor: textColor,
                            mutedColor: mutedColor,
                            cardColor: cardColor,
                            borderColor: borderColor,
                            activeBorderColor: activeBorderColor,
                            timelineColor: timelineColor,
                          ),
                        );
                      },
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
  }) {
    return SizedBox(
      height: 97,
      child: Stack(
        children: [
          Positioned(
            left: 16,
            top: 5,
            child: GestureDetector(
              onTap: () => Navigator.maybePop(context),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 19,
                color: textColor,
              ),
            ),
          ),

          Positioned(
            left: 48,
            top: 2,
            child: Text(
              'Grammar Journey',
              style: TextStyle(
                color: textColor,
                fontSize: 24,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          Positioned(
            left: 48,
            top: 38,
            child: Text(
              'Learn English grammar step by step',
              style: TextStyle(
                color: mutedColor,
                fontSize: 14,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // GRAMMAR TIMELINE
  Widget _buildTimeline({
    required bool isLight,
    required Color textColor,
    required Color mutedColor,
    required Color cardColor,
    required Color borderColor,
    required Color activeBorderColor,
    required Color timelineColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Stack(
        children: [
          Positioned(
            left: 9.5,
            top: 20,
            bottom: 0,
            child: Container(
              width: 1.2,
              color: timelineColor,
            ),
          ),

          Column(
            children: [
              for (int i = 0; i < journeyLessons.length; i++)
                _buildLessonItem(
                  journeyLessons[i],
                  i,
                  isLight: isLight,
                  textColor: textColor,
                  mutedColor: mutedColor,
                  cardColor: cardColor,
                  borderColor: borderColor,
                  activeBorderColor: activeBorderColor,
                ),
            ],
          ),
        ],
      ),
    );
  }

  // LESSON ITEM
  Widget _buildLessonItem(
    GrammarLesson lesson,
    int index, {
    required bool isLight,
    required Color textColor,
    required Color mutedColor,
    required Color cardColor,
    required Color borderColor,
    required Color activeBorderColor,
  }) {
    final status = getGrammarLessonStatus(
      lesson: lesson,
      lessons: journeyLessons,
      completedIds: completedIds,
    );

    return Padding(
      padding: EdgeInsets.only(
        bottom: index == 2 ? 26 : 21,
      ),
      child: SizedBox(
        width: double.infinity,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 41,
              height: 112,
              child: Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.only(top: 11),
                  child: _buildStatusIndicator(status),
                ),
              ),
            ),

            Expanded(
              child: _buildLessonCard(
                lesson: lesson,
                status: status,
                isLight: isLight,
                textColor: textColor,
                mutedColor: mutedColor,
                cardColor: cardColor,
                borderColor: borderColor,
                activeBorderColor: activeBorderColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // STATUS INDICATOR
  Widget _buildStatusIndicator(
    GrammarLessonStatus status,
  ) {
    if (status == GrammarLessonStatus.completed) {
      return Container(
        width: 20,
        height: 20,
        decoration: const BoxDecoration(
          color: primaryColor,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.check,
          size: 13,
          color: Colors.white,
        ),
      );
    }

    if (status == GrammarLessonStatus.current) {
      return Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: primaryColor,
            width: 3,
          ),
        ),
      );
    }

    return Container(
      width: 20,
      height: 20,
      decoration: const BoxDecoration(
        color: Color(0xFFA8B2C4),
        shape: BoxShape.circle,
      ),
    );
  }

  // LESSON CARD
  Widget _buildLessonCard({
    required GrammarLesson lesson,
    required GrammarLessonStatus status,
    required bool isLight,
    required Color textColor,
    required Color mutedColor,
    required Color cardColor,
    required Color borderColor,
    required Color activeBorderColor,
  }) {
    final isCurrent = status == GrammarLessonStatus.current;
    final isCompleted = status == GrammarLessonStatus.completed;

    final levelNumber = int.tryParse(
          lesson.id.replaceFirst('level_', ''),
        ) ??
        1;

    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      height: 112,
      decoration: BoxDecoration(
        color: cardColor,
        border: Border.all(
          color: isCurrent
              ? activeBorderColor
              : borderColor,
          width: isCurrent ? 1.5 : 0.8,
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08202B45),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: 10,
            top: 11,
            child: _buildLessonIcon(
              levelNumber,
              isCurrent: isCurrent,
              isCompleted: isCompleted,
              isLight: isLight,
              mutedColor: mutedColor,
            ),
          ),

          Positioned(
            left: 60,
            top: 10,
            right: isCurrent ? 100 : 8,
            child: Text(
              lesson.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: textColor,
                fontSize: 14,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          Positioned(
            left: 60,
            top: 34,
            right: 8,
            child: Text(
              lesson.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: mutedColor,
                fontSize: 11.5,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                height: 1.3,
              ),
            ),
          ),

          if (isCurrent) ...[
            Positioned(
              right: 8,
              top: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 7,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAE7FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Current Lesson',
                  style: TextStyle(
                    color: Color(0xFF3457D5),
                    fontSize: 9,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ),

            Positioned(
              left: 60,
              bottom: 8,
              child: GestureDetector(
                onTap: () => startLesson(lesson),
                child: Container(
                  width: 122,
                  height: 27,
                  decoration: BoxDecoration(
                    color: const Color(0x890593C6),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Start Lesson',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      SizedBox(width: 7),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 11,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );

    // Glass blur hanya untuk Light Mode.
    // Dark Mode mempertahankan tampilan sebelumnya.
    if (!isLight) return card;

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 12,
          sigmaY: 12,
        ),
        child: card,
      ),
    );
  }

  // LESSON ICON
  Widget _buildLessonIcon(
    int levelNumber, {
    required bool isCurrent,
    required bool isCompleted,
    required bool isLight,
    required Color mutedColor,
  }) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: isCurrent
            ? const Color(0xFFEAE7FF)
            : isLight
                ? Colors.white.withValues(alpha: 0.55)
                : const Color(0xFFF6F8FC),
        borderRadius: BorderRadius.circular(7),
      ),
      alignment: Alignment.center,
      child: Text(
        '#$levelNumber',
        style: TextStyle(
          color: isCompleted ? primaryColor : mutedColor,
          fontSize: 14,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
