import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PurchaseHistoryCard extends StatelessWidget {
  const PurchaseHistoryCard({
    super.key,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.purchaseDate,
  });

  final String productName;
  final int quantity;
  final double price;
  final DateTime purchaseDate;

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('dd.MM.yyyy HH:mm').format(purchaseDate);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(child: Icon(Icons.shopping_bag_outlined)),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),

                  const SizedBox(height: 6),

                  Text('Количество: $quantity'),

                  Text('Цена: ${price.toStringAsFixed(2)} ₽'),

                  const SizedBox(height: 8),

                  Text(
                    date,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
