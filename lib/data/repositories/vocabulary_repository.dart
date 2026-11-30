import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/vocabulary_drawer.dart';

class VocabularyRepository {
  VocabularyRepository._();

  static final VocabularyRepository instance =
      VocabularyRepository._();

  static const String _storageKey = 'vocabulary_drawers_v1';

  final ValueNotifier<List<VocabularyDrawer>> drawers =
      ValueNotifier<List<VocabularyDrawer>>([]);

  final ValueNotifier<Set<int>> favoriteVocabularyIds =
      ValueNotifier<Set<int>>({});

  Future<void>? _initialization;
  Future<void> _queue = Future<void>.value();

  Future<void> initialize() {
    return _initialization ??= _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);

    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw) as List<dynamic>;

        drawers.value = decoded.map((item) {
          return VocabularyDrawer.fromJson(
            Map<String, dynamic>.from(item as Map),
          );
        }).toList();
      } catch (_) {
        drawers.value = [];
      }
    }

    _refreshFavorites();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      _storageKey,
      jsonEncode(
        drawers.value.map((drawer) => drawer.toJson()).toList(),
      ),
    );

    _refreshFavorites();
  }

  void _refreshFavorites() {
    favoriteVocabularyIds.value = drawers.value
        .expand((drawer) => drawer.vocabularyIds)
        .toSet();
  }

  Future<T> _serialize<T>(Future<T> Function() action) {
    final result = _queue.then((_) => action());

    _queue = result.then<void>(
      (_) {},
      onError: (Object error, StackTrace stackTrace) {},
    );

    return result;
  }

  VocabularyDrawer? get activeDrawer {
    for (final drawer in drawers.value) {
      if (!drawer.isCompleted) {
        return drawer;
      }
    }

    return null;
  }

  bool isFavorite(int vocabularyId) {
    return favoriteVocabularyIds.value.contains(vocabularyId);
  }

  bool isLockedVocabulary(int vocabularyId) {
    return drawers.value.any(
      (drawer) =>
          drawer.isCompleted &&
          drawer.vocabularyIds.contains(vocabularyId),
    );
  }

  Future<VocabularyDrawer> createDrawer(
    int target, {
    int? firstVocabularyId,
  }) {
    return _serialize(() async {
      await initialize();

      if (![10, 20, 30].contains(target)) {
        throw StateError('Target harus 10, 20, atau 30 kata.');
      }

      if (activeDrawer != null) {
        throw StateError('Masih ada laci yang aktif.');
      }

      if (firstVocabularyId != null &&
          isLockedVocabulary(firstVocabularyId)) {
        throw StateError('Kata sudah berada di laci completed.');
      }

      final nextId = drawers.value.isEmpty
          ? 1
          : drawers.value
                  .map((drawer) => drawer.id)
                  .reduce((a, b) => a > b ? a : b) +
              1;

      final newDrawer = VocabularyDrawer(
        id: nextId,
        target: target,
        vocabularyIds: firstVocabularyId == null
            ? []
            : [firstVocabularyId],
        isCompleted: false,
        createdAt: DateTime.now(),
      );

      drawers.value = [...drawers.value, newDrawer];

      await _save();

      return newDrawer;
    });
  }

  Future<bool> addVocabulary(int vocabularyId) {
    return _serialize(() async {
      await initialize();

      final active = activeDrawer;

      if (active == null ||
          isLockedVocabulary(vocabularyId) ||
          active.vocabularyIds.contains(vocabularyId) ||
          active.count >= active.target) {
        return false;
      }

      drawers.value = drawers.value.map((drawer) {
        if (drawer.id == active.id) {
          return drawer.copyWith(
            vocabularyIds: [
              ...drawer.vocabularyIds,
              vocabularyId,
            ],
          );
        }

        return drawer;
      }).toList();

      await _save();

      return true;
    });
  }

  Future<bool> removeVocabulary(int vocabularyId) {
    return _serialize(() async {
      await initialize();

      final active = activeDrawer;

      if (active == null ||
          isLockedVocabulary(vocabularyId) ||
          !active.vocabularyIds.contains(vocabularyId)) {
        return false;
      }

      drawers.value = drawers.value.map((drawer) {
        if (drawer.id == active.id) {
          return drawer.copyWith(
            vocabularyIds: drawer.vocabularyIds
                .where((id) => id != vocabularyId)
                .toList(),
          );
        }

        return drawer;
      }).toList();

      await _save();

      return true;
    });
  }

  Future<void> completeDrawer(int drawerId) {
    return _serialize(() async {
      await initialize();

      final active = activeDrawer;

      if (active == null || active.id != drawerId) {
        return;
      }

      drawers.value = drawers.value.map((drawer) {
        if (drawer.id == drawerId) {
          return drawer.copyWith(
            isCompleted: true,
            completedAt: DateTime.now(),
          );
        }

        return drawer;
      }).toList();

      await _save();
    });
  }
}