import 'package:flutter/material.dart';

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
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Selesaikan laci?'),
          content: const Text(
            'Laci yang selesai akan menjadi koleksi permanen. '
            'Kata di dalamnya tidak dapat dihapus lagi.',
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, false),
              child: const Text('Batal'),
            ),
            FilledButton(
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
          return const Scaffold(
            body: Center(
              child: Text('Laci tidak ditemukan.'),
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
                              color: Color(0xFF64748B),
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
                              color: Color(0xFF202B45),
                              fontSize: 24,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // PROGRESS
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      20,
                      0,
                      20,
                      12,
                    ),
                    child: Row(
                      children: [
                        Text(
                          '${selectedDrawer.count} / '
                          '${selectedDrawer.target} kata',
                          style: const TextStyle(
                            color: Color(0xFF202B45),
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

                  if (!selectedDrawer.isCompleted)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        20,
                        0,
                        20,
                        12,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: selectedDrawer.progress,
                          minHeight: 5,
                          backgroundColor: const Color(0xFFD9E0EF),
                          color: const Color(0xFF5268D9),
                        ),
                      ),
                    ),

                  // WORD LIST
                  Expanded(
                    child: words.isEmpty
                        ? const Center(
                            child: Text(
                              'Belum ada kata di laci ini.',
                              style: TextStyle(
                                color: Color(0xFF202B45),
                                fontSize: 12,
                              ),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(
                              19.5,
                              4,
                              19.5,
                              20,
                            ),
                            itemCount: words.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 8.5,
                                ),
                                child: DrawerWordCard(
                                  vocabulary: words[index],
                                ),
                              );
                            },
                          ),
                  ),

                  // COMPLETE BUTTON
                  if (!selectedDrawer.isCompleted)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        20,
                        8,
                        20,
                        18,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        height: 44,
                        child: ElevatedButton(
                          onPressed: () =>
                              finishDrawer(selectedDrawer),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5268D9),
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Selesai'),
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
  }
}

class DrawerWordCard extends StatelessWidget {
  final Vocabulary vocabulary;

  const DrawerWordCard({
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
              ),
            ),
          ),
          Positioned(
            left: 14,
            top: 25,
            child: Text(
              vocabulary.pronunciation,
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 7,
                fontFamily: 'Inter',
              ),
            ),
          ),
          Positioned(
            left: 14,
            top: 37,
            child: Text(
              '[${vocabulary.partOfSpeech}]',
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 7,
              ),
            ),
          ),
          Positioned(
            left: 14,
            top: 47,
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
        ],
      ),
    );
  }
}