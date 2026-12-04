class TypeItem {
  final int id;
  final String name;
  final String color;

  TypeItem({
    required this.id,
    required this.name,
    required this.color,
  });

  factory TypeItem.fromMap(
    Map<String, dynamic> map,
  ) {
    return TypeItem(
      id: map['id'],
      name: map['nombre'],
      color: map['color'],
    );
  }
}
