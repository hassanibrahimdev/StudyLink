class MyClass {
  final String id;
  final String name;
  final String? description;
  final String joinCode;
  final bool isPrivate;
  final bool isArchived;
  final DateTime createdAt;

  MyClass({
    required this.id,
    required this.name,
    required this.description,
    required this.joinCode,
    required this.isPrivate,
    required this.isArchived,
    required this.createdAt,
  });
}
