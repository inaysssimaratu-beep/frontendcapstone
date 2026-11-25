import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../../models/grammar_level.dart';
import '../../models/grammar_material.dart';
import '../../models/grammar_question.dart';

/// Kontrak data Grammar.
/// Halaman Flutter hanya bergantung pada kontrak ini, bukan pada dummy/API.
abstract class GrammarRepository {
  Future<List<GrammarLevel>> getLevels();
  Future<List<GrammarMaterial>> getMaterials({required int level});
  Future<GrammarMaterial?> getMaterialById(String materialId);
  Future<List<GrammarQuestion>> getQuestions({required int level});
}

/// Implementasi sementara yang membaca JSON lokal dari assets.
/// Nanti bisa diganti dengan ApiGrammarRepository tanpa mengubah UI.
class DummyGrammarRepository implements GrammarRepository {
  List<GrammarMaterial>? _materialCache;
  List<GrammarQuestion>? _questionCache;

  Future<void> _loadIfNeeded() async {
    if (_materialCache != null && _questionCache != null) return;

    final materialJson = await rootBundle.loadString(
      'assets/data/grammar_materials.json',
    );
    final questionJson = await rootBundle.loadString(
      'assets/data/grammar_questions.json',
    );

    final decodedMaterials = jsonDecode(materialJson) as List;
    final decodedQuestions = jsonDecode(questionJson) as List;

    _materialCache = decodedMaterials
        .map((item) => GrammarMaterial.fromJson(
              Map<String, dynamic>.from(item as Map),
            ))
        .toList();

    _questionCache = decodedQuestions
        .map((item) => GrammarQuestion.fromJson(
              Map<String, dynamic>.from(item as Map),
            ))
        .toList();
  }

  @override
  Future<List<GrammarLevel>> getLevels() async {
    await _loadIfNeeded();
    final materials = _materialCache!;
    final questions = _questionCache!;

    return List.generate(10, (index) {
      final level = index + 1;
      return GrammarLevel(
        number: level,
        title: 'Level $level',
        materialCount: materials.where((item) => item.level == level).length,
        questionCount: questions.where((item) => item.level == level).length,
      );
    });
  }

  @override
  Future<List<GrammarMaterial>> getMaterials({required int level}) async {
    await _loadIfNeeded();
    return _materialCache!
        .where((item) => item.level == level)
        .toList(growable: false);
  }

  @override
  Future<GrammarMaterial?> getMaterialById(String materialId) async {
    await _loadIfNeeded();
    for (final material in _materialCache!) {
      if (material.id == materialId) return material;
    }
    return null;
  }

  @override
  Future<List<GrammarQuestion>> getQuestions({required int level}) async {
    await _loadIfNeeded();
    return _questionCache!
        .where((item) => item.level == level)
        .toList(growable: false);
  }
}
