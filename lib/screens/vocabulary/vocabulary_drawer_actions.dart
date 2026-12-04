
import 'package:flutter/material.dart';

import '../../core/theme/app_theme_controller.dart';
import '../../data/repositories/vocabulary_repository.dart';

// SNACKBAR
void _showFeedback(
  BuildContext context,
  String message,
  bool isLight,
) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: isLight
          ? const Color(0xFF0593C6)
          : null,
      content: Text(
        message,
        style: isLight
            ? const TextStyle(color: Colors.white)
            : null,
      ),
    ),
  );
}

// CREATE DRAWER DIALOG
Future<int?> _showDrawerTargetDialog(
  BuildContext context,
  bool isLight,
) {
  const blueColor = Color(0xFF0593C6);
  const textColor = Color(0xFF202B45);
  const mutedColor = Color(0xFF64748B);

  return showDialog<int>(
    context: context,
    builder: (dialogContext) {
      // DARK MODE: PERTAHANKAN TAMPILAN AWAL
      if (!isLight) {
        return AlertDialog(
          backgroundColor: null,
          title: const Text(
            'Buat laci hafalan',
            style: TextStyle(color: null),
          ),
          content: const Text(
            'Pilih target jumlah kata.',
            style: TextStyle(color: null),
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
      }

      // LIGHT MODE
      return Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 32,
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(
            20, 20, 16, 12,
          ),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFDFF5FA),
                Color(0xFFFCFFFF),
              ],
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.95),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF202B45)
                    .withValues(alpha: 0.10),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Buat laci hafalan',
                style: TextStyle(
                  color: textColor,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                ),
              ),

              const SizedBox(height: 9),

              const Text(
                'Pilih target jumlah kata.',
                style: TextStyle(
                  color: mutedColor,
                  fontSize: 12,
                  fontFamily: 'Poppins',
                ),
              ),

              const SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _drawerTargetButton(
                    dialogContext,
                    10,
                    blueColor,
                  ),
                  _drawerTargetButton(
                    dialogContext,
                    20,
                    blueColor,
                  ),
                  _drawerTargetButton(
                    dialogContext,
                    30,
                    blueColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

// TARGET BUTTON
Widget _drawerTargetButton(
  BuildContext context,
  int target,
  Color blueColor,
) {
  return TextButton(
    style: TextButton.styleFrom(
      foregroundColor: blueColor,
      textStyle: const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    ),
    onPressed: () {
      Navigator.pop(context, target);
    },
    child: Text('$target kata'),
  );
}

// TOGGLE VOCABULARY IN DRAWER
Future<void> toggleVocabularyInDrawer(
  BuildContext context,
  int vocabularyId,
) async {
  final repository = VocabularyRepository.instance;

  await repository.initialize();

  if (!context.mounted) return;

  final isLight =
      AppThemeController.instance.themeMode == ThemeMode.light;

  // KATA COMPLETED TIDAK BOLEH DIUBAH
  if (repository.isLockedVocabulary(vocabularyId)) {
    _showFeedback(
      context,
      'Kata dalam laci completed tidak dapat diubah.',
      isLight,
    );
    return;
  }

  final active = repository.activeDrawer;

  // HAPUS KATA DARI LACI AKTIF
  if (active != null &&
      active.vocabularyIds.contains(vocabularyId)) {
    await repository.removeVocabulary(vocabularyId);
    return;
  }

  // BUAT LACI BARU JIKA BELUM ADA
  if (active == null) {
    final target = await _showDrawerTargetDialog(
      context,
      isLight,
    );

    if (target == null || !context.mounted) return;

    try {
      await repository.createDrawer(
        target,
        firstVocabularyId: vocabularyId,
      );
    } catch (error) {
      if (context.mounted) {
        _showFeedback(
          context,
          error.toString(),
          isLight,
        );
      }
    }

    return;
  }

  // CEK LACI PENUH
  if (active.count >= active.target) {
    _showFeedback(
      context,
      'Laci sudah penuh. Selesaikan laci untuk membuat laci baru.',
      isLight,
    );
    return;
  }

  // TAMBAHKAN KATA KE LACI AKTIF
  final added = await repository.addVocabulary(vocabularyId);

  if (!added && context.mounted) {
    _showFeedback(
      context,
      'Kata tidak dapat ditambahkan.',
      isLight,
    );
  }
}
