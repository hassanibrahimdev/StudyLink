class ContentCategory {
  final String id;
  final String classId;
  final String name;
  final String? description;
  final DateTime createdAt;
  final DateTime? updatedAt;

  ContentCategory({
    required this.id,
    required this.classId,
    required this.name,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });
}
