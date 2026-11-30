class VocabularyDrawer {
  final int id;
  final int target;
  final List<int> vocabularyIds;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime? completedAt;

  const VocabularyDrawer({
    required this.id,
    required this.target,
    required this.vocabularyIds,
    required this.isCompleted,
    required this.createdAt,
    this.completedAt,
  });

  String get name => 'Laci $id';

  int get count => vocabularyIds.length;

  double get progress => target == 0 ? 0 : count / target;

  VocabularyDrawer copyWith({
    List<int>? vocabularyIds,
    bool? isCompleted,
    DateTime? completedAt,
  }) {
    return VocabularyDrawer(
      id: id,
      target: target,
      vocabularyIds: vocabularyIds ?? this.vocabularyIds,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'target': target,
      'vocabularyIds': vocabularyIds,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  factory VocabularyDrawer.fromJson(Map<String, dynamic> json) {
    return VocabularyDrawer(
      id: (json['id'] as num).toInt(),
      target: (json['target'] as num).toInt(),
      vocabularyIds: (json['vocabularyIds'] as List<dynamic>)
          .map((id) => (id as num).toInt())
          .toList(),
      isCompleted: json['isCompleted'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
    );
  }
}