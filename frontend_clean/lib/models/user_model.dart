class PoultryBatch {
  final String id;
  final String name;
  final int quantity;
  final String location;
  final String farmerId;

  PoultryBatch({
    required this.id,
    required this.name,
    required this.quantity,
    required this.location,
    required this.farmerId,
  });

  factory PoultryBatch.fromJson(Map<String, dynamic> json) {
    return PoultryBatch(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? 0,
      location: json['location'] ?? '',
      farmerId: json['farmerId'] ?? '',
    );
  }
}
