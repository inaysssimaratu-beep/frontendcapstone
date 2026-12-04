import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';
import '../../models/vocabulary_category.dart';
import '../../models/vocabulary.dart';
import '../../data/dummy/dummy_vocabularies.dart';
import '../../data/repositories/vocabulary_repository.dart';
import 'vocabulary_drawer_actions.dart';

class CategoryDetailScreen extends StatefulWidget {
  final VocabularyCategory category;

  const CategoryDetailScreen({
    super.key,
    required this.category,
  });

  static const Color textColor = Color(0xFF202B45);
  static const Color mutedColor = Color(0xFF64748B);
  static const Color borderColor = Color(0xFFD9E0EF);

  @override
  State<CategoryDetailScreen> createState() =>
      _CategoryDetailScreenState();
}

class _CategoryDetailScreenState
    extends State<CategoryDetailScreen> {

  @override
  void initState() {
    super.initState();
    VocabularyRepository.instance.initialize();
  }

  @override
  Widget build(BuildContext context) {
    final vocabularies = dummyVocabularies
        .where((item) => item.categoryId == widget.category.id)
        .toList();

    final controller = AppThemeController.instance;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final isLight = controller.themeMode == ThemeMode.light;

        // TEXT COLORS
        final textColor = isLight
            ? const Color(0xFF1A1A1A)
            : CategoryDetailScreen.textColor;

        final mutedColor = isLight
            ? const Color(0xFF696969)
            : CategoryDetailScreen.mutedColor;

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

        // GLASS CARD
        final cardColor = isLight
            ? const Color(0x66B8C1CD)
            : Colors.white.withValues(alpha: 0.10);

        final borderColor = isLight
            ? Colors.white.withValues(alpha: 0.70)
            : CategoryDetailScreen.borderColor;

        return Scaffold(
          backgroundColor: backgroundColors.last,
          body: SafeArea(
            child: Container(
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
                            child: Icon(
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
                            widget.category.name,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 24,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                              height: 1.25,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // VOCABULARY LIST
                  Expanded(
                    child: vocabularies.isEmpty
                        ? Center(
                            child: Text(
                              'Belum ada kosakata di kategori ini.',
                              style: TextStyle(
                                color: textColor,
                                fontFamily: 'Poppins',
                                fontSize: 12,
                              ),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(
                              19.5,
                              11,
                              19.5,
                              20,
                            ),
                            itemCount: vocabularies.length,
                            itemBuilder: (context, index) {
                              final vocabulary = vocabularies[index];

                              return Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 8.5,
                                ),
                                child: VocabularyDetailCard(
                                  vocabulary: vocabulary,
                                  textColor: textColor,
                                  mutedColor: mutedColor,
                                  cardColor: cardColor,
                                  borderColor: borderColor,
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
}

class VocabularyDetailCard extends StatelessWidget {
  final Vocabulary vocabulary;

  final Color textColor;
  final Color mutedColor;
  final Color cardColor;
  final Color borderColor;

  const VocabularyDetailCard({
    super.key,
    required this.vocabulary,
    required this.textColor,
    required this.mutedColor,
    required this.cardColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 63,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: cardColor,
        border: Border.all(
          color: borderColor,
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
                height: 1.25,
              ),
            ),
          ),

          // PRONUNCIATION
          Positioned(
            left: 14,
            top: 24,
            child: Text(
              vocabulary.pronunciation,
              style: TextStyle(
                color: mutedColor,
                fontSize: 7,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                height: 1.29,
              ),
            ),
          ),

          // PART OF SPEECH
          Positioned(
            left: 14,
            top: 35,
            child: Text(
              '[${vocabulary.partOfSpeech}]',
              style: TextStyle(
                color: mutedColor,
                fontSize: 7,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          // TRANSLATION
          Positioned(
            left: 14,
            top: 46,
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

          // FAVORITE / VOCABULARY DRAWER
          Positioned(
            right: 12,
            top: 20,
            child: ValueListenableBuilder<Set<int>>(
              valueListenable:
                  VocabularyRepository.instance.favoriteVocabularyIds,
              builder: (context, favorites, child) {
                final isFavorite =
                    favorites.contains(vocabulary.id);

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    toggleVocabularyInDrawer(
                      context,
                      vocabulary.id,
                    );
                  },
                  child: Icon(
                    isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: const Color.fromRGBO(255, 35, 35, 1),
                    size: 19,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}