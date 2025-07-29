class Destination {
  final String name;
  final String data;
  final String image;

  const Destination({
    required this.name,
    required this.data,
    required this.image,
  });

  // Add equality and hashcode
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Destination &&
              runtimeType == other.runtimeType &&
              name == other.name &&
              data == other.data &&
              image == other.image;

  @override
  int get hashCode => name.hashCode ^ data.hashCode ^ image.hashCode;
}