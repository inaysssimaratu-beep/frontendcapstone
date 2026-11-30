import 'package:flutter/material.dart';

import '../../data/repositories/vocabulary_repository.dart';

Future<void> toggleVocabularyInDrawer(
  BuildContext context,
  int vocabularyId,
) async {
  final repository = VocabularyRepository.instance;

  await repository.initialize();

  if (!context.mounted) return;

  // Kata completed tidak boleh dihapus atau dimasukkan ulang.
  if (repository.isLockedVocabulary(vocabularyId)) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Kata dalam laci completed tidak dapat diubah.',
        ),
      ),
    );
    return;
  }

  final active = repository.activeDrawer;

  // Jika kata sudah ada di laci aktif, keluarkan.
  if (active != null &&
      active.vocabularyIds.contains(vocabularyId)) {
    await repository.removeVocabulary(vocabularyId);
    return;
  }

  // Jika belum ada laci aktif, minta target terlebih dahulu.
  if (active == null) {
    final target = await showDialog<int>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Buat laci hafalan'),
          content: const Text(
            'Pilih target jumlah kata.',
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

    if (target == null || !context.mounted) return;

    try {
      await repository.createDrawer(
        target,
        firstVocabularyId: vocabularyId,
      );
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.toString())),
        );
      }
    }

    return;
  }

  // Laci sudah penuh.
  if (active.count >= active.target) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Laci sudah penuh. Selesaikan laci untuk membuat laci baru.',
        ),
      ),
    );
    return;
  }

  // Masukkan kata ke laci aktif.
  final added = await repository.addVocabulary(vocabularyId);

  if (!added && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Kata tidak dapat ditambahkan.'),
      ),
    );
  }
}