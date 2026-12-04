
import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';
import '../../data/dummy/dummy_vocabularies.dart';
import '../../data/repositories/vocabulary_repository.dart';
import '../../models/vocabulary.dart';
import '../../models/vocabulary_drawer.dart';

class VocabularyDrawerDetailScreen extends StatefulWidget {
  final int drawerId;

  const VocabularyDrawerDetailScreen({
    super.key,
    required this.drawerId,
  });

  @override
  State<VocabularyDrawerDetailScreen> createState() =>
      _VocabularyDrawerDetailScreenState();
}

class _VocabularyDrawerDetailScreenState
    extends State<VocabularyDrawerDetailScreen> {
  final repository = VocabularyRepository.instance;

  @override
  void initState() {
    super.initState();
    repository.initialize();
  }

  Future<void> finishDrawer(VocabularyDrawer drawer) async {
    final isLight =
        AppThemeController.instance.themeMode == ThemeMode.light;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor:
              isLight ? const Color(0xFFFCFFFF) : null,
          title: Text(
            'Selesaikan laci?',
            style: TextStyle(
              color: isLight
                  ? const Color(0xFF202B45)
                  : null,
            ),
          ),
          content: Text(
            'Laci yang selesai akan menjadi koleksi permanen. '
            'Kata di dalamnya tidak dapat dihapus lagi.',
            style: TextStyle(
              color: isLight
                  ? const Color(0xFF64748B)
                  : null,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, false),
              child: const Text('Batal'),
            ),
            FilledButton(
              style: isLight
                  ? FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF5268D9),
                      foregroundColor: Colors.white,
                    )
                  : null,
              onPressed: () =>
                  Navigator.pop(dialogContext, true),
              child: const Text('Selesai'),
            ),
          ],
        );
      },
    );

    if (confirm != true || !mounted) return;

    await repository.completeDrawer(drawer.id);
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppThemeController.instance;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final isLight =
            controller.themeMode == ThemeMode.light;

        // TEXT COLORS
        const textColor = Color(0xFF202B45);
        const mutedColor = Color(0xFF64748B);

        // BACKGROUND
        // Mengikuti Light Mode halaman Vocabulary
        final backgroundColors = isLight
            ? const [
                Color(0xFF0593C6),
                Color(0xFFFCFFFF),
              ]
            : const [
                Color(0xFFF6F8FC),
                Color(0xFF252B38),
              ];

        // GLASS CARD
        // Mengikuti gradient card halaman Vocabulary
        final cardGradient = isLight
            ? LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Colors.white.withValues(alpha: 0.62),
                  Colors.white.withValues(alpha: 0.30),
                ],
              )
            : LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Colors.white.withValues(alpha: 0.10),
                  Colors.white.withValues(alpha: 0.10),
                ],
              );

        // CARD BORDER
        final cardBorder = isLight
            ? Colors.white.withValues(alpha: 0.88)
            : const Color(0xFFD9E0EF);

        // PROGRESS BACKGROUND
        final progressBackground = isLight
            ? Colors.white.withValues(alpha: 0.72)
            : const Color(0xFFD9E0EF);

        return ValueListenableBuilder<List<VocabularyDrawer>>(
          valueListenable: repository.drawers,
          builder: (context, drawers, child) {
            VocabularyDrawer? drawer;

            for (final item in drawers) {
              if (item.id == widget.drawerId) {
                drawer = item;
                break;
              }
            }

            if (drawer == null) {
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
                  child: Center(
                    child: Text(
                      'Laci tidak ditemukan.',
                      style: TextStyle(
                        color: textColor,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),
                ),
              );
            }

            final selectedDrawer = drawer;

            final words = dummyVocabularies
                .where(
                  (vocabulary) =>
                      selectedDrawer.vocabularyIds.contains(
                        vocabulary.id,
                      ),
                )
                .toList();

            return Scaffold(
              backgroundColor: backgroundColors.last,
              body: SafeArea(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: backgroundColors,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      // HEADER
                      SizedBox(
                        height: 65,
                        child: Stack(
                          children: [
                            Positioned(
                              left: 15,
                              top: 20,
                              child: GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: const Icon(
                                  Icons.arrow_back,
                                  color: mutedColor,
                                  size: 23,
                                ),
                              ),
                            ),
                            Positioned(
                              left: 48,
                              top: 20,
                              child: Text(
                                selectedDrawer.name,
                                style: const TextStyle(
                                  color: textColor,
                                  fontSize: 24,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // PROGRESS INFORMATION
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          20, 0, 20, 12,
                        ),
                        child: Row(
                          children: [
                            Text(
                              '${selectedDrawer.count} / '
                              '${selectedDrawer.target} kata',
                              style: const TextStyle(
                                color: textColor,
                                fontFamily: 'Poppins',
                                fontSize: 12,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              selectedDrawer.isCompleted
                                  ? 'Selesai'
                                  : 'Aktif',
                              style: const TextStyle(
                                color: Color(0xFF5268D9),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // PROGRESS BAR
                      if (!selectedDrawer.isCompleted)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            20, 0, 20, 12,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: selectedDrawer.progress,
                              minHeight: 5,
                              backgroundColor: progressBackground,
                              color: const Color(0xFF5268D9),
                            ),
                          ),
                        ),

                      // WORD LIST
                      Expanded(
                        child: words.isEmpty
                            ? Center(
                                child: Text(
                                  'Belum ada kata di laci ini.',
                                  style: const TextStyle(
                                    color: textColor,
                                    fontSize: 12,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                              )
                            : ListView.builder(
                                padding: const EdgeInsets.fromLTRB(
                                  19.5, 4, 19.5, 20,
                                ),
                                itemCount: words.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                      bottom: 8.5,
                                    ),
                                    child: DrawerWordCard(
                                      vocabulary: words[index],
                                      textColor: textColor,
                                      mutedColor: mutedColor,
                                      cardGradient: cardGradient,
                                      cardBorder: cardBorder,
                                    ),
                                  );
                                },
                              ),
                      ),

                      // COMPLETE BUTTON
                      if (!selectedDrawer.isCompleted)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            20, 8, 20, 18,
                          ),
                          child: SizedBox(
                            width: double.infinity,
                            height: 44,
                            child: ElevatedButton(
                              onPressed: () =>
                                  finishDrawer(selectedDrawer),
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color(0xFF5268D9),
                                foregroundColor: Colors.white,
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(24),
                                ),
                              ),
                              child: const Text(
                                'Selesai',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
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
      },
    );
  }
}

class DrawerWordCard extends StatelessWidget {
  final Vocabulary vocabulary;
  final Color textColor;
  final Color mutedColor;
  final LinearGradient cardGradient;
  final Color cardBorder;

  const DrawerWordCard({
    super.key,
    required this.vocabulary,
    required this.textColor,
    required this.mutedColor,
    required this.cardGradient,
    required this.cardBorder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 63,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: cardGradient,
        border: Border.all(
          color: cardBorder,
          width: 0.8,
        ),
        borderRadius: BorderRadius.circular(7),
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
          // WORD
          Positioned(
            left: 14,
            top: 7,
            child: Text(
              vocabulary.word,
              style: TextStyle(
                color: textColor,
                fontSize: 12,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          // PRONUNCIATION
          Positioned(
            left: 14,
            top: 25,
            child: Text(
              vocabulary.pronunciation,
              style: TextStyle(
                color: mutedColor,
                fontSize: 7,
                fontFamily: 'Inter',
              ),
            ),
          ),

          // PART OF SPEECH
          Positioned(
            left: 14,
            top: 37,
            child: Text(
              '[${vocabulary.partOfSpeech}]',
              style: TextStyle(
                color: mutedColor,
                fontSize: 7,
              ),
            ),
          ),

          // TRANSLATION
          Positioned(
            left: 14,
            top: 47,
            child: Text(
              vocabulary.translation,
              style: TextStyle(
                color: textColor,
                fontSize: 10,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
