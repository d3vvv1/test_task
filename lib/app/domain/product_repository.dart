import 'package:riverpod/legacy.dart';
import 'package:test_task/app/data/product.dart';
import 'package:uuid/uuid.dart';

class ProductRepository extends StateNotifier<List<Product>> {
  ProductRepository(super.state);

  final _uuid = Uuid();

  /// Получить список доступных товаров
  List<Product> getAvailableProducts() {
    return state
        .where((prod) => prod.isAvailable && prod.quantity > 0)
        .toList();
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
    state = [...state, newProduct];
  }

  /// Изменить количество товара
  void updateProductQuantity(String productId, int delta) {
    var id = state.indexWhere((prod) => prod.id == productId);
    var updated = state[id].copyWith(
      quantity: (state[id].quantity + delta).clamp(0, double.maxFinite.toInt()),
    );
    state = [for (var elem in state) elem.id == productId ? updated : elem];
  }

  /// Изменить доступность товара
  void toggleAvailability(String productId) {
    var id = state.indexWhere((prod) => prod.id == productId);
    var updated = state[id].copyWith(isAvailable: !state[id].isAvailable);
    state = [for (var elem in state) elem.id == productId ? updated : elem];
  }

  /// Удалить товар
  void deleteProduct(String productId) {
    state = state.where((prod) => prod.id != productId).toList();
  }
}

final productRepositoryProvider =
    StateNotifierProvider<ProductRepository, List<Product>>(
      (ref) => ProductRepository([]),
    );
