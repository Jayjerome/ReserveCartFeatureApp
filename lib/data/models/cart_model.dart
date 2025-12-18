class CartModel {
  final String id;
  final String name;
  final DateTime? reservedUntil;

  CartModel({
    required this.id,
    required this.name,
    this.reservedUntil,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'reservedUntil': reservedUntil?.toIso8601String(),
  };

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
    id: json['id'],
    name: json['name'],
    reservedUntil: json['reservedUntil'] != null
        ? DateTime.parse(json['reservedUntil'])
        : null,
  );
}
