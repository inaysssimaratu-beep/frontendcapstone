import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';
import '../../data/repositories/vocabulary_repository.dart';

Future<void> toggleVocabularyInDrawer(
  BuildContext context,
  int vocabularyId,
) async {
  final repository = VocabularyRepository.instance;

  await repository.initialize();

  if (!context.mounted) return;

  final isLight =
      AppThemeController.instance.themeMode == ThemeMode.light;

  const blueColor = Color(0xFF5268D9);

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
          backgroundColor:
              isLight ? const Color(0xFFF6F8FC) : null,
          title: Text(
            'Buat laci hafalan',
            style: TextStyle(
              color: isLight ? const Color(0xFF202B45) : null,
            ),
          ),
          content: Text(
            'Pilih target jumlah kata.',
            style: TextStyle(
              color: isLight ? const Color(0xFF64748B) : null,
            ),
          ),
          actions: [
            TextButton(
              style: isLight
                  ? TextButton.styleFrom(
                      foregroundColor: blueColor,
                    )
                  : null,
              onPressed: () =>
                  Navigator.pop(dialogContext, 10),
              child: const Text('10 kata'),
            ),
            TextButton(
              style: isLight
                  ? TextButton.styleFrom(
                      foregroundColor: blueColor,
                    )
                  : null,
              onPressed: () =>
                  Navigator.pop(dialogContext, 20),
              child: const Text('20 kata'),
            ),
            TextButton(
              style: isLight
                  ? TextButton.styleFrom(
                      foregroundColor: blueColor,
                    )
                  : null,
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