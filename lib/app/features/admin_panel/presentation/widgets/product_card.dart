import 'package:flutter/material.dart';
import 'package:test_task/app/data/product.dart';
import 'package:test_task/app/features/admin_panel/presentation/widgets/picture_frame_widget.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onIncrement,
    required this.onDecrement,
    required this.onToggleAvailability,
    required this.onDelete,
  });

  final Product product;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onToggleAvailability;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final outOfStock = product.quantity == 0;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            PictureFrameWidget(imagePath: product.imagePath),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: Theme.of(context).textTheme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text('${product.price.toStringAsFixed(2)} ₽'),
                  if (outOfStock)
                    const Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Text(
                        'Нет в наличии',
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: product.quantity > 0 ? onDecrement : null,
                ),
                SizedBox(
                  width: 24,
                  child: Text(
                    '${product.quantity}',
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: onIncrement,
                ),
              ],
            ),
            Switch(
              value: product.isAvailable,
              onChanged: (_) => onToggleAvailability(),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.black),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
