import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'cart_provider.dart';

class Home extends ConsumerWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    int total = 0;

    for (final item in cart) {
      total += item.product.price * item.quantity;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Shopping  Cart')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          int quantity = 0;

          for (final item in cart) {
            if (item.product.id == product.id) {
              quantity = item.quantity;
            }
          }

          return Card(
            child: ListTile(
              title: Text(product.name),
              subtitle: Text('Price : ₹${product.price}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: quantity == 0
                        ? null
                        : () => ref
                              .read(cartProvider.notifier)
                              .removeFromCart(product),
                    icon: const Icon(Icons.remove),
                  ),
                  Text('$quantity'),
                  IconButton(
                    onPressed: () =>
                        ref.read(cartProvider.notifier).addToCart(product),
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: Text('Total: ₹$total', style: const TextStyle(fontSize: 22)),
      ),
    );
  }
}
