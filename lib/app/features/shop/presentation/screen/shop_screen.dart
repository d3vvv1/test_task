import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_task/app/domain/product_repository.dart';
import 'package:test_task/app/domain/purchase_repository.dart';
import 'package:test_task/app/features/shop/presentation/widgets/product_shop_card.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productRepository = ref.watch(productRepositoryProvider.notifier);
    final purchaseRepository = ref.watch(purchaeRepositoryProvider.notifier);
    final availableProducts = productRepository.getAvailableProducts();

    return Scaffold(
      backgroundColor: Colors.white,
      body: availableProducts.isEmpty
          ? Center(child: Text('Список товаров пуст'))
          : ListView.builder(
              itemCount: availableProducts.length,
              itemBuilder: (context, index) {
                final prod = availableProducts[index];

                return ProductShopCard(
                  name: prod.name,
                  price: prod.price,
                  imagePath: prod.imagePath,
                  onBuy: () {
                    var result = purchaseRepository.buyProduct(prod.id);
                    if (result) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${prod.name} успешно приобретён"),
                          backgroundColor: Colors.green,
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Произошла ошибка!"),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                );
              },
            ),
    );
  }
}
