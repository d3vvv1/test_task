// ignore_for_file: public_member_api_docs, sort_constructors_first
class Product {
  final String id;
  final String name;
  final double price;
  final int quantity;
  final String? imagePath;
  final bool isAvailable;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
    required this.imagePath,
    required this.isAvailable,
  });

  Product copyWith({
    String? id,
    String? name,
    double? price,
    int? quantity,
    String? imagePath,
    bool? isAvailable,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      imagePath: imagePath ?? this.imagePath,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price, quantity: $quantity, imagePath: $imagePath, isAvailable: $isAvailable)';
  }
}
