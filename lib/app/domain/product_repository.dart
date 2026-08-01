import 'package:riverpod/legacy.dart';
import 'package:test_task/app/data/product.dart';
import 'package:uuid/uuid.dart';

class ProductRepository extends StateNotifier<List<Product>> {
  ProductRepository(super.state);

  final _uuid = Uuid();

  /// Получить список доступных товаров
  List<Product> getAvailableProducts() {
    return state.where((prod) => prod.isAvailable).toList();
  }

  /// Добавить товар
  void addProduct({
    required String name,
    required double price,
    required int quantity,
    String? imagePath,
  }) {
    final Product newProduct = Product(
      id: _uuid.v4(),
      name: name,
      price: price,
      quantity: quantity,
      imagePath: imagePath,
      isAvailable: true,
    );
    state.add(newProduct);
  }

  /// Изменить количество товара
  void updateProductQuantity(String productId, int delta) {
    var id = state.indexWhere((prod) => prod.id == productId);
    state[id] = state[id].copyWith(
      quantity: (state[id].quantity + delta).clamp(0, double.maxFinite.toInt()),
    );
  }

  /// Изменить доступность товара
  void toggleAvailability(String productId) {
    var id = state.indexWhere((prod) => prod.id == productId);
    state[id] = state[id].copyWith(isAvailable: !state[id].isAvailable);
  }

  /// Удалить товар
  void deleteProduct(String productId) {
    state.removeWhere((prod) => prod.id == productId);
  }
}

final productRepositoryProvider =
    StateNotifierProvider<ProductRepository, List<Product>>(
      (ref) => ProductRepository([]),
    );
