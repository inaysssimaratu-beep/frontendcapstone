
import 'package:flutter/material.dart';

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

    return Scaffold(
      backgroundColor: const Color(0xFF252B38),
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFF6F8FC),
                Color(0xFF252B38),
              ],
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
                          color: CategoryDetailScreen.mutedColor,
                          size: 23,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 48,
                      top: 20,
                      child: Text(
                        widget.category.name,
                        style: const TextStyle(
                          color: CategoryDetailScreen.textColor,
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
                    ? const Center(
                        child: Text(
                          'Belum ada kosakata di kategori ini.',
                          style: TextStyle(
                            color: CategoryDetailScreen.textColor,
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
  }
}

class VocabularyDetailCard extends StatelessWidget {
  final Vocabulary vocabulary;

  const VocabularyDetailCard({
    super.key,
    required this.vocabulary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 63,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        border: Border.all(
          color: const Color(0xFFD9E0EF),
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
              style: const TextStyle(
                color: Color(0xFF202B45),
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
              style: const TextStyle(
                color: Color(0xFF64748B),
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
              style: const TextStyle(
                color: Color(0xFF64748B),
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
              style: const TextStyle(
                color: Color(0xFF202B45),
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
