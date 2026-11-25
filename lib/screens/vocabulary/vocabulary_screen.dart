
import 'package:flutter/material.dart';

import '../../models/vocabulary_category.dart';
import '../../models/vocabulary.dart';
import '../../data/dummy/dummy_categories.dart';
import '../../data/dummy/dummy_vocabularies.dart';
import 'all_category_screen.dart';
import 'category_detail_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class VocabularyScreen extends StatefulWidget {
  const VocabularyScreen({super.key});

  @override
  State<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen> {
  final TextEditingController searchController = TextEditingController();

  String searchQuery = '';

  final Color textColor = const Color(0xFF202B45);
  final Color mutedColor = const Color(0xFF64748B);
  final Color borderColor = const Color(0xFFD9E0EF);

  List<VocabularyCategory> get filteredCategories {
    if (searchQuery.isEmpty) return dummyCategories;

    return dummyCategories.where((category) {
      return category.name.toLowerCase().contains(searchQuery);
    }).toList();
  }

  List<Vocabulary> get filteredVocabularies {
    if (searchQuery.isEmpty) {
      return dummyVocabularies.take(4).toList();
    }

    return dummyVocabularies.where((vocabulary) {
      return vocabulary.word.toLowerCase().contains(searchQuery) ||
          vocabulary.translation.toLowerCase().contains(searchQuery);
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void openCategory(VocabularyCategory category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryDetailScreen(category: category),
      ),
    );
  }

  IconData categoryIcon(String icon) {
    switch (icon) {
      case 'daily_life':
        return Icons.home_rounded;
      case 'education':
        return Icons.menu_book_rounded;
      case 'food':
        return Icons.lunch_dining_rounded;
      case 'travel':
        return Icons.luggage_rounded;
      case 'technology':
        return Icons.devices_rounded;
      case 'work':
        return Icons.work_rounded;
      case 'health':
        return Icons.health_and_safety_rounded;
      case 'nature':
        return Icons.eco_rounded;
      case 'sports':
        return Icons.sports_basketball_rounded;
      case 'shopping':
        return Icons.shopping_bag_rounded;
      case 'transportation':
        return Icons.directions_bus_rounded;
      case 'science':
        return Icons.science_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  Color categoryColor(int index) {
    const colors = [
      Color(0xFFEAE7FF),
      Color(0xFFDFF5EA),
      Color(0xFFE4EDFF),
      Color(0xFFEAE7FF),
    ];

    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final categories = filteredCategories.take(12).toList();
    final vocabularies = filteredVocabularies;

    return Scaffold(
      backgroundColor: const Color(0xFF252B38),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final scale = constraints.maxWidth / 402;

            return Center(
              child: SizedBox(
                width: 402 * scale,
                height: constraints.maxHeight,
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment(0.50, 0.0),
                      end: Alignment(0.50, 1.0),
                      colors: [
                        Color(0xFFF6F8FC),
                        Color(0xFF252B38),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(24 * scale),
                  ),
                  child: SingleChildScrollView(
                    child: SizedBox(
                      height: 735 * scale,
                      child: Stack(
                        children: [
                          // HEADER
                          Positioned(
                            left: 19 * scale,
                            top: 12 * scale,
                            child: GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Icon(
                                Icons.arrow_back,
                                size: 23 * scale,
                                color: mutedColor,
                              ),
                            ),
                          ),

                          Positioned(
                            left: 48 * scale,
                            top: 17 * scale,
                            child: Text(
                              'Vocabulary',
                              style: TextStyle(
                                color: textColor,
                                fontSize: 24 * scale,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          // SEARCH BAR
                          Positioned(
                            left: 19 * scale,
                            top: 68.5 * scale,
                            width: 364 * scale,
                            height: 28.5 * scale,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: borderColor,
                                  width: 0.8,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: TextField(
                                controller: searchController,
                                onChanged: (value) {
                                  setState(() {
                                    searchQuery =
                                        value.toLowerCase().trim();
                                  });
                                },
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 11 * scale,
                                ),
                                decoration: InputDecoration(
                                  prefixIcon: Icon(
                                    Icons.search,
                                    size: 15 * scale,
                                    color: mutedColor,
                                  ),
                                  hintText:
                                      'Search vocabulary / Category...',
                                  hintStyle: TextStyle(
                                    color: mutedColor,
                                    fontSize: 10 * scale,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.only(
                                    bottom: 13 * scale,
                                  ),
                                  prefixIconConstraints: BoxConstraints(
                                    minWidth: 35 * scale,
                                    minHeight: 20 * scale,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // RECENT CATEGORY TITLE
                          Positioned(
                            left: 27 * scale,
                            top: 113 * scale,
                            child: Text(
                              'Recent Category',
                              style: TextStyle(
                                color: textColor,
                                fontSize: 14 * scale,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),

                          // SEE ALL
                          Positioned(
                            right: 22 * scale,
                            top: 115 * scale,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const AllCategoryScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                'See All ›',
                                style: TextStyle(
                                  color: const Color(0xFF3457D5),
                                  fontSize: 10 * scale,
                                ),
                              ),
                            ),
                          ),

                          // CATEGORY GRID
                          Positioned(
                            left: 23 * scale,
                            top: 143.5 * scale,
                            width: 366 * scale,
                            height: 240 * scale,
                            child: GridView.builder(
                              padding: EdgeInsets.zero,
                              physics:
                                  const NeverScrollableScrollPhysics(),
                              itemCount: categories.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4,
                                crossAxisSpacing: 13 * scale,
                                mainAxisSpacing: 9 * scale,
                                childAspectRatio: 81 / 71,
                              ),
                              itemBuilder: (context, index) {
                                final category = categories[index];

                                final wordCount = dummyVocabularies
                                    .where(
                                      (v) => v.categoryId == category.id,
                                    )
                                    .length;

                                return GestureDetector(
                                  onTap: () => openCategory(category),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: const Color(0x33B8C1CD),
                                      border: Border.all(
                                        color: borderColor,
                                        width: 0.8,
                                      ),
                                      borderRadius:
                                          BorderRadius.circular(7),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 25 * scale,
                                          height: 23 * scale,
                                          decoration: BoxDecoration(
                                            color: categoryColor(index),
                                            borderRadius:
                                                BorderRadius.circular(5),
                                          ),
                                          child: Icon(
                                            categoryIcon(category.icon),
                                            size: 16 * scale,
                                            color: const Color(0xFF5268D9),
                                          ),
                                        ),
                                        SizedBox(height: 5 * scale),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 2 * scale,
                                          ),
                                          child: Text(
                                            category.name,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              color: textColor,
                                              fontSize: 9 * scale,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          '$wordCount words',
                                          style: TextStyle(
                                            color: mutedColor,
                                            fontSize: 7 * scale,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                          // POPULAR VOCABULARY TITLE
                          Positioned(
                            left: 23 * scale,
                            top: 393 * scale,
                            child: Text(
                              'Popular Vocabulary',
                              style: GoogleFonts.poppins(
                                color: textColor,
                                fontSize: 14 * scale,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),

                          // VOCABULARY LIST
                          Positioned(
                            left: 19 * scale,
                            top: 424 * scale,
                            width: 364 * scale,
                            height: 270 * scale,
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: vocabularies.length,
                              itemBuilder: (context, index) {
                                final vocabulary = vocabularies[index];

                                return Padding(
                                  padding: EdgeInsets.only(
                                    bottom: 7 * scale,
                                  ),
                                  child: VocabularyListCard(
                                    vocabulary: vocabulary,
                                    scale: scale,
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class VocabularyListCard extends StatelessWidget {
  final Vocabulary vocabulary;
  final double scale;

  const VocabularyListCard({
    super.key,
    required this.vocabulary,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 364 * scale,
      height: 59.5 * scale,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFF929BA8),
            Color(0xFF393D42),
          ],
        ),
        border: Border.all(
          color: const Color(0xFFD9E0EF),
          width: 0.8,
        ),
        borderRadius: BorderRadius.circular(16 * scale),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 14 * scale,
            top: 7 * scale,
            child: Text(
              vocabulary.word,
              style: TextStyle(
                color: const Color(0xFF202B45),
                fontSize: 12 * scale,
                fontFamily: 'Poppins',
              ),
            ),
          ),

          Positioned(
            left: 14 * scale,
            top: 21 * scale,
            child: Text(
              vocabulary.pronunciation,
              style: TextStyle(
                color: const Color(0xFF64748B),
                fontSize: 7 * scale,
              ),
            ),
          ),

          Positioned(
            left: 14 * scale,
            top: 31 * scale,
            child: Text(
              '[noun]',
              style: TextStyle(
                color: const Color(0xFF64748B),
                fontSize: 7 * scale,
              ),
            ),
          ),

          Positioned(
            left: 14 * scale,
            top: 42 * scale,
            child: Text(
              vocabulary.translation,
              style: TextStyle(
                color: const Color(0xFF202B45),
                fontSize: 11 * scale,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          Positioned(
            right: 12 * scale,
            top: 15 * scale,
            child: ValueListenableBuilder<Set<int>>(
              valueListenable: favoriteVocabularyIds,
              builder: (context, favorites, child) {
                final isFavorite =
                    favorites.contains(vocabulary.id);

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    final updated = Set<int>.from(favorites);

                    if (isFavorite) {
                      updated.remove(vocabulary.id);
                    } else {
                      updated.add(vocabulary.id);
                    }

                    favoriteVocabularyIds.value = updated;
                  },
                  child: Icon(
                    isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: const Color.fromARGB(255, 213, 52, 52),
                    size: 19 * scale,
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
