import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_task/app/domain/product_repository.dart';
import 'package:test_task/app/features/admin_panel/presentation/widgets/add_product_button.dart';
import 'package:test_task/app/features/admin_panel/presentation/widgets/product_card.dart';

class AdminScreen extends ConsumerWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productRepositoryProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          AddProductWidget(),
          SizedBox(height: 10),
          if (products.isEmpty) Center(child: Text('Список товаров пуст')),
          if (products.isNotEmpty)
            ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                final repository = ref.read(productRepositoryProvider.notifier);

                return ProductCard(
                  product: product,
                  onIncrement: () =>
                      repository.updateProductQuantity(product.id, 1),
                  onDecrement: () =>
                      repository.updateProductQuantity(product.id, -1),
                  onToggleAvailability: () =>
                      repository.toggleAvailability(product.id),
                  onDelete: () => repository.deleteProduct(product.id),
                );
              },
            ),
        ],
      ),
    );
  }
}
