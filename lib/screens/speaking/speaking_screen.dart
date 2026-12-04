
import 'package:flutter/material.dart';
import '../../core/theme/app_theme_controller.dart';
import '../../data/dummy/speaking_dummy_data.dart';
import '../../models/speaking_lesson.dart';
import 'speaking_detail_screen.dart';

class SpeakingScreen extends StatefulWidget {
  const SpeakingScreen({super.key});

  @override
  State<SpeakingScreen> createState() => _SpeakingScreenState();
}

class _SpeakingScreenState extends State<SpeakingScreen> {
  static const Color textColor = Color(0xFF202B45);
  static const Color mutedColor = Color(0xFF64748B);
  static const Color blue = Color(0xFF0593C6);

  // Materi pertama selesai, materi kedua aktif.
  int completedCount = 0;
  int currentLessonIndex = 0;

  List<SpeakingLesson> get materials => SpeakingDummyData.lessons;

  Future<void> openLesson(int index) async {
    setState(() {
      currentLessonIndex = index;
    });

    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => SpeakingDetailScreen(
          lesson: materials[index],
        ),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      setState(() {
        if (index >= completedCount) {
          completedCount = index + 1;
        }

        currentLessonIndex = completedCount < materials.length
            ? completedCount
            : materials.length - 1;
      });
    } else {
      setState(() {});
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

        // BACKGROUND
        final backgroundColors = isLight
            ? const [
                Color(0xFF0593C6),
                Color(0xFFDFF5FA),
              ]
            : const [
                Color(0xFFF6F8FC),
                Color(0xFF252B38),
              ];

        // MATERIAL CARD
        final cardBackground = isLight
            ? Colors.white.withValues(alpha: 0.18)
            : Colors.white.withValues(alpha: 0.10);

        final cardBorder = isLight
            ? Colors.white.withValues(alpha: 0.85)
            : const Color(0xFFD9E0EF).withValues(alpha: 0.8);

        return Scaffold(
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HEADER
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      16, 18, 20, 0,
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 19,
                            color: mutedColor,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Speaking Practice',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 21,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // SUBTITLE
                  const Padding(
                    padding: EdgeInsets.fromLTRB(
                      16, 22, 16, 18,
                    ),
                    child: Text(
                      'Ready to learn English today?',
                      style: TextStyle(
                        color: mutedColor,
                        fontSize: 13,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),

                  // MATERIAL LIST
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        16, 0, 16, 24,
                      ),
                      itemCount: materials.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final lesson = materials[index];

                        final bool isCompleted =
                            index < completedCount;

                        final bool isCurrent =
                            index == currentLessonIndex;

                        return _buildMaterialCard(
                          lesson: lesson,
                          isCompleted: isCompleted,
                          isCurrent: isCurrent,
                          cardBackground: cardBackground,
                          cardBorder: cardBorder,
                          onTap: () => openLesson(index),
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

  Widget _buildMaterialCard({
    required SpeakingLesson lesson,
    required bool isCompleted,
    required bool isCurrent,
    required Color cardBackground,
    required Color cardBorder,
    required VoidCallback onTap,
  }) {
    final Color indicatorColor = isCompleted
        ? const Color(0xFF8CF79C)
        : blue;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: cardBackground,
          border: Border.all(
            color: cardBorder,
            width: 0.8,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 40,
              decoration: BoxDecoration(
                color: indicatorColor,
                borderRadius: BorderRadius.circular(3),
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: textColor,
                      fontSize: 13,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    lesson.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: mutedColor,
                      fontSize: 10,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            Icon(
              isCompleted
                  ? Icons.check_rounded
                  : Icons.arrow_forward_rounded,
              color: isCompleted
                  ? const Color(0xFF8CF79C)
                  : blue,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
