class User {
  final String id;
  final String name;

  User({
    required this.id,
    required this.name,
  });

  String get initial => name.isNotEmpty ? name[0].toUpperCase() : '?';
}

