import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_task/app/domain/purchase_repository.dart';
import 'package:test_task/app/features/purchase_history/presentation/widgets/purchase_history_card.dart';

class PurchaseHistoryScreen extends ConsumerWidget {
  const PurchaseHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final purchaseRepository = ref.watch(purchaeRepositoryProvider.notifier);
    final purchaseList = purchaseRepository.purchasesByDate;

    return Scaffold(
      backgroundColor: Colors.white,
      body: purchaseList.isEmpty
          ? Center(child: Text('Список покупок пуст'))
          : ListView.builder(
              itemCount: purchaseList.length,
              itemBuilder: (context, item) {
                var purchase = purchaseList[item];
                return PurchaseHistoryCard(
                  productName: purchase.productName,
                  quantity: purchase.quantity,
                  price: purchase.totalPrice,
                  purchaseDate: purchase.purchasedAt,
                );
              },
            ),
    );
  }
}
