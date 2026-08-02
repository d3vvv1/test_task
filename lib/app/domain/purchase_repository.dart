import 'dart:developer';

import 'package:riverpod/legacy.dart';
import 'package:test_task/app/data/purchase.dart';
import 'package:test_task/app/domain/product_repository.dart';
import 'package:uuid/uuid.dart';

class PurchaseRepository extends StateNotifier<List<Purchase>> {
  PurchaseRepository(super.state, this._productRepository);

  final ProductRepository _productRepository;

  final _uuid = Uuid();

  /// Покупка товара
  /// возвращает true - если все хорошо
  /// возвращает false - если произошла ошибка
  bool buyProduct(String productId, {int quantity = 1}) {
    try {
      final product = _productRepository.getAvailableProducts().firstWhere(
        (elem) => elem.id == productId,
      );

      _productRepository.updateProductQuantity(productId, -quantity);

      final newPurchase = Purchase(
        id: _uuid.v4(),
        productId: productId,
        productName: product.name,
        quantity: quantity,
        purchasedAt: DateTime.now(),
        price: product.price,
      );

      state = [...state, newPurchase];
      return true;
    } catch (e) {
      log(e.toString());
      return false;
    }
  }

  List<Purchase> get purchasesByDate =>
      state..sort((a, b) => a.purchasedAt.compareTo(b.purchasedAt));
}

final purchaeRepositoryProvider =
    StateNotifierProvider<PurchaseRepository, List<Purchase>>(
      (ref) =>
          PurchaseRepository([], ref.read(productRepositoryProvider.notifier)),
    );
