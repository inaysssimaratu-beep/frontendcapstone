
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/app_theme_controller.dart';

import '../../models/vocabulary_category.dart';
import '../../models/vocabulary.dart';
import '../../models/vocabulary_drawer.dart';

import '../../data/dummy/dummy_categories.dart';
import '../../data/dummy/dummy_vocabularies.dart';
import '../../data/repositories/vocabulary_repository.dart';

import 'all_category_screen.dart';
import 'category_detail_screen.dart';
import 'vocabulary_drawer_detail_screen.dart';
import 'vocabulary_drawer_actions.dart';

class VocabularyScreen extends StatefulWidget {
  const VocabularyScreen({super.key});

  @override
  State<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen> {
  final TextEditingController searchController =
      TextEditingController();

  final VocabularyRepository repository =
      VocabularyRepository.instance;

  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    repository.initialize();
  }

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

  // OPEN CATEGORY
  void openCategory(VocabularyCategory category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryDetailScreen(category: category),
      ),
    );
  }

  // OPEN DRAWER
  void openDrawer(VocabularyDrawer drawer) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VocabularyDrawerDetailScreen(
          drawerId: drawer.id,
        ),
      ),
    );
  }

  // CREATE DRAWER
  Future<void> createDrawer() async {
    final target = await showDialog<int>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Buat laci hafalan'),
          content: const Text(
            'Pilih target jumlah kata untuk laci baru.',
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, 10),
              child: const Text('10 kata'),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, 20),
              child: const Text('20 kata'),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, 30),
              child: const Text('30 kata'),
            ),
          ],
        );
      },
    );

    if (target == null || !mounted) return;

    try {
      await repository.createDrawer(target);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.toString()),
          ),
        );
      }
    }
  }

  // CATEGORY ICON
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

  // CATEGORY COLOR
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
    final controller = AppThemeController.instance;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final isLight = controller.themeMode == ThemeMode.light;

        // Warna teks tetap sama dengan desain Vocabulary saat ini.
        final textColor = const Color(0xFF202B45);
        final mutedColor = const Color(0xFF64748B);

        // Warna yang berubah hanya mengikuti mode tema.
        final borderColor = isLight
            ? Colors.white.withValues(alpha: 0.82)
            : const Color(0xFFD9E0EF);

        final backgroundColors = isLight
            ? const [
                Color(0xFF0593C6),
                Color(0xFFFCFFFF),
              ]
            : const [
                Color(0xFFF6F8FC),
                Color(0xFF252B38),
              ];

        final searchBackground = isLight
            ? Colors.white.withValues(alpha: 0.78)
            : Colors.white;

        final categoryBackground = isLight
            ? Colors.white.withValues(alpha: 0.30)
            : const Color(0x33B8C1CD);

        return Scaffold(
          backgroundColor: backgroundColors.last,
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
                        gradient: LinearGradient(
                          begin: const Alignment(0.50, 0.0),
                          end: const Alignment(0.50, 1.0),
                          colors: backgroundColors,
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
                                    color: searchBackground,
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
                                          color: categoryBackground,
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
                                                color:
                                                    const Color(0xFF5268D9),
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
                                                overflow:
                                                    TextOverflow.ellipsis,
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

                              // DRAWER COLLECTION / SEARCH RESULTS
                              Positioned(
                                left: 19 * scale,
                                top: 424 * scale,
                                width: 364 * scale,
                                height: 270 * scale,
                                child: searchQuery.isNotEmpty
                                    ? ListView.builder(
                                        padding: EdgeInsets.zero,
                                        itemCount: vocabularies.length,
                                        itemBuilder: (context, index) {
                                          final vocabulary =
                                              vocabularies[index];

                                          return Padding(
                                            padding: EdgeInsets.only(
                                              bottom: 7 * scale,
                                            ),
                                            child: VocabularyListCard(
                                              vocabulary: vocabulary,
                                              scale: scale,
                                              isLight: isLight,
                                            ),
                                          );
                                        },
                                      )
                                    : ValueListenableBuilder<
                                        List<VocabularyDrawer>>(
                                        valueListenable: repository.drawers,
                                        builder: (context, drawers, child) {
                                          final ordered =
                                              List<VocabularyDrawer>.from(
                                                  drawers)
                                                ..sort((a, b) {
                                                  if (a.isCompleted !=
                                                      b.isCompleted) {
                                                    return a.isCompleted
                                                        ? 1
                                                        : -1;
                                                  }

                                                  return a.id.compareTo(b.id);
                                                });

                                          final hasActive = ordered.any(
                                            (drawer) => !drawer.isCompleted,
                                          );

                                          final showCreate = !hasActive;
                                          final itemCount = ordered.length +
                                              (showCreate ? 1 : 0);

                                          return ListView.builder(
                                            padding: EdgeInsets.zero,
                                            itemCount: itemCount,
                                            itemBuilder: (context, index) {
                                              if (showCreate && index == 0) {
                                                return Padding(
                                                  padding: EdgeInsets.only(
                                                    bottom: 7 * scale,
                                                  ),
                                                  child: _CreateDrawerCard(
                                                    scale: scale,
                                                    isLight: isLight,
                                                    onTap: () =>
                                                        createDrawer(),
                                                  ),
                                                );
                                              }

                                              final drawerIndex =
                                                  showCreate
                                                      ? index - 1
                                                      : index;

                                              final drawer =
                                                  ordered[drawerIndex];

                                              return Padding(
                                                padding: EdgeInsets.only(
                                                  bottom: 7 * scale,
                                                ),
                                                child: _DrawerSummaryCard(
                                                  drawer: drawer,
                                                  scale: scale,
                                                  isLight: isLight,
                                                  onTap: () =>
                                                      openDrawer(drawer),
                                                ),
                                              );
                                            },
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
      },
    );
  }
}

// VOCABULARY CARD
class VocabularyListCard extends StatelessWidget {
  final Vocabulary vocabulary;
  final double scale;
  final bool isLight;

  const VocabularyListCard({
    super.key,
    required this.vocabulary,
    required this.scale,
    this.isLight = false,
  });

  @override
  Widget build(BuildContext context) {
    final cardGradient = isLight
        ? LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.white.withValues(alpha: 0.62),
              Colors.white.withValues(alpha: 0.30),
            ],
          )
        : const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Color(0xFF929BA8),
              Color(0xFF393D42),
            ],
          );

    final cardBorder = isLight
        ? Colors.white.withValues(alpha: 0.88)
        : const Color(0xFFD9E0EF);

    return Container(
      width: 364 * scale,
      height: 59.5 * scale,
      decoration: BoxDecoration(
        gradient: cardGradient,
        border: Border.all(
          color: cardBorder,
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
              '[${vocabulary.partOfSpeech}]',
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

          // LOVE / DRAWER ACTION
          Positioned(
            right: 12 * scale,
            top: 15 * scale,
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

// CREATE DRAWER CARD
class _CreateDrawerCard extends StatelessWidget {
  final double scale;
  final bool isLight;
  final VoidCallback onTap;

  const _CreateDrawerCard({
    required this.scale,
    required this.isLight,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cardGradient = isLight
        ? LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.white.withValues(alpha: 0.62),
              Colors.white.withValues(alpha: 0.30),
            ],
          )
        : const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Color(0xFF929BA8),
              Color(0xFF393D42),
            ],
          );

    final cardBorder = isLight
        ? Colors.white.withValues(alpha: 0.88)
        : const Color(0xFFD9E0EF);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 364 * scale,
        height: 59.5 * scale,
        decoration: BoxDecoration(
          gradient: cardGradient,
          border: Border.all(
            color: cardBorder,
            width: 0.8,
          ),
          borderRadius: BorderRadius.circular(16 * scale),
        ),
        child: Row(
          children: [
            SizedBox(width: 14 * scale),
            Icon(
              Icons.create_new_folder_outlined,
              color: const Color(0xFF202B45),
              size: 22 * scale,
            ),
            SizedBox(width: 10 * scale),
            Text(
              'Buat laci hafalan',
              style: TextStyle(
                color: const Color(0xFF202B45),
                fontSize: 12 * scale,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.add_circle_outline,
              color: const Color(0xFF202B45),
              size: 19 * scale,
            ),
            SizedBox(width: 12 * scale),
          ],
        ),
      ),
    );
  }
}

// DRAWER SUMMARY CARD
class _DrawerSummaryCard extends StatelessWidget {
  final VocabularyDrawer drawer;
  final double scale;
  final bool isLight;
  final VoidCallback onTap;

  const _DrawerSummaryCard({
    required this.drawer,
    required this.scale,
    required this.isLight,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cardGradient = isLight
        ? LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.white.withValues(alpha: 0.62),
              Colors.white.withValues(alpha: 0.30),
            ],
          )
        : const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Color(0xFF929BA8),
              Color(0xFF393D42),
            ],
          );

    final cardBorder = isLight
        ? Colors.white.withValues(alpha: 0.88)
        : const Color(0xFFD9E0EF);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 364 * scale,
        height: 59.5 * scale,
        decoration: BoxDecoration(
          gradient: cardGradient,
          border: Border.all(
            color: cardBorder,
            width: 0.8,
          ),
          borderRadius: BorderRadius.circular(16 * scale),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 13 * scale,
          ),
          child: Row(
            children: [
              Icon(
                drawer.isCompleted
                    ? Icons.folder_special_outlined
                    : Icons.folder_open_outlined,
                color: const Color(0xFF202B45),
                size: 21 * scale,
              ),
              SizedBox(width: 9 * scale),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      drawer.isCompleted
                          ? '${drawer.name} • ${drawer.count} kata • Selesai'
                          : drawer.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: const Color(0xFF202B45),
                        fontSize: 10.5 * scale,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    if (!drawer.isCompleted) ...[
                      SizedBox(height: 3 * scale),
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: drawer.progress,
                                minHeight: 4 * scale,
                                backgroundColor: isLight
                                    ? Colors.white.withValues(alpha: 0.72)
                                    : const Color(0xFFD9E0EF),
                                color: const Color(0xFF5268D9),
                              ),
                            ),
                          ),
                          SizedBox(width: 7 * scale),
                          Text(
                            '${drawer.count} / ${drawer.target}',
                            style: TextStyle(
                              color: const Color(0xFF202B45),
                              fontSize: 8 * scale,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: 5 * scale),
              Icon(
                Icons.chevron_right,
                color: const Color(0xFF202B45),
                size: 18 * scale,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
