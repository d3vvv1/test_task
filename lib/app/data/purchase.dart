// ignore_for_file: public_member_api_docs, sort_constructors_first

class Purchase {
  final String id;
  final String productId;
  final String productName;
  final int quantity;
  final DateTime purchasedAt;
  final double price;

  Purchase({
    required this.id,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.purchasedAt,
    required this.price,
  });

  Purchase copyWith({
    String? id,
    String? productId,
    String? productName,
    int? quantity,
    DateTime? purchasedAt,
    double? price,
  }) {
    return Purchase(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      quantity: quantity ?? this.quantity,
      purchasedAt: purchasedAt ?? this.purchasedAt,
      price: price ?? this.price,
    );
  }

  double get totalPrice => price * quantity;

  @override
  String toString() {
    return 'Purchase(id: $id, productId: $productId, productName: $productName, quantity: $quantity, purchasedAt: $purchasedAt, price: $price)';
  }
}
