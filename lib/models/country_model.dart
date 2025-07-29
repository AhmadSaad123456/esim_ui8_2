class Country {
  final String name;
  final String flag;

  const Country({
    required this.name,
    required this.flag,
  });

  // Add equality and hashcode for better state management
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Country &&
              runtimeType == other.runtimeType &&
              name == other.name &&
              flag == other.flag;

  @override
  int get hashCode => name.hashCode ^ flag.hashCode;
}