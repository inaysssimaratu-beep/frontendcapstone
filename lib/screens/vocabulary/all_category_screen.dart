
import 'package:flutter/material.dart';

import '../../data/dummy/dummy_categories.dart';
import '../../data/dummy/dummy_vocabularies.dart';
import '../../models/vocabulary_category.dart';
import 'category_detail_screen.dart';

class AllCategoryScreen extends StatefulWidget {
  const AllCategoryScreen({super.key});

  @override
  State<AllCategoryScreen> createState() => _AllCategoryScreenState();
}

class _AllCategoryScreenState extends State<AllCategoryScreen> {
  final TextEditingController searchController = TextEditingController();

  String searchQuery = '';

  final Color textColor = const Color(0xFF202B45);
  final Color mutedColor = const Color(0xFF64748B);
  final Color borderColor = const Color(0xFFD9E0EF);

  List<VocabularyCategory> get filteredCategories {
    if (searchQuery.isEmpty) {
      return dummyCategories;
    }

    return dummyCategories.where((category) {
      return category.name.toLowerCase().contains(searchQuery);
    }).toList();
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
        return Icons.sports_soccer_rounded;
      case 'shopping':
        return Icons.shopping_bag_rounded;
      case 'transportation':
        return Icons.directions_car_rounded;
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

  void openCategory(VocabularyCategory category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryDetailScreen(category: category),
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categories = filteredCategories;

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
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(19, 15, 19, 18),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        Icons.arrow_back,
                        color: mutedColor,
                        size: 23,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'All Category',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              // Search
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 19),
                child: Container(
                  height: 40,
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
                        searchQuery = value.toLowerCase().trim();
                      });
                    },
                    style: TextStyle(
                      color: textColor,
                      fontSize: 12,
                    ),
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.search,
                        color: mutedColor,
                        size: 18,
                      ),
                      hintText: 'Search Category...',
                      hintStyle: TextStyle(
                        color: mutedColor,
                        fontSize: 11,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 10,
                      ),
                      suffixIcon: searchQuery.isNotEmpty
                          ? IconButton(
                              icon: Icon(
                                Icons.close,
                                size: 16,
                                color: mutedColor,
                              ),
                              onPressed: () {
                                searchController.clear();
                                setState(() {
                                  searchQuery = '';
                                });
                              },
                            )
                          : null,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Jumlah kategori
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 23),
                child: Row(
                  children: [
                    Text(
                      'Explore Categories',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${categories.length} Categories',
                      style: TextStyle(
                        color: mutedColor,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Category Grid
              Expanded(
                child: categories.isEmpty
                    ? Center(
                        child: Text(
                          'Kategori tidak ditemukan',
                          style: TextStyle(
                            color: mutedColor,
                            fontSize: 12,
                          ),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(
                          23,
                          0,
                          23,
                          25,
                        ),
                        itemCount: categories.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 13,
                          mainAxisSpacing: 12,
                          childAspectRatio: 81 / 85,
                        ),
                        itemBuilder: (context, index) {
                          final category = categories[index];

                          final wordCount = dummyVocabularies
                              .where(
                                (vocabulary) =>
                                    vocabulary.categoryId == category.id,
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
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 27,
                                    height: 25,
                                    decoration: BoxDecoration(
                                      color: categoryColor(index),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Icon(
                                      categoryIcon(category.icon),
                                      size: 17,
                                      color: const Color(0xFF5268D9),
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 3,
                                    ),
                                    child: Text(
                                      category.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: textColor,
                                        fontSize: 9,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '$wordCount words',
                                    style: TextStyle(
                                      color: mutedColor,
                                      fontSize: 7,
                                    ),
                                  ),
                                ],
                              ),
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
