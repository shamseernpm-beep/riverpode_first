import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'cart_provider.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);

    int total = 0;

    for (final product in cart) {
      total = total + product.price;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: cart.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final product = cart[index];

                      return ListTile(
                        title: Text(product.name),
                        subtitle: Text('Price: ₹${product.price}'),
                        trailing: ElevatedButton(
                          onPressed: () {
                            final updatedCart = [...cart];
                            updatedCart.remove(product);

                            ref.read(cartProvider.notifier).state = updatedCart;
                          },
                          child: const Text('Remove'),
                        ),
                      );
                    },
                  ),
                ),
                Text('Total: ₹$total', style: const TextStyle(fontSize: 20)),
              ],
            ),
    );
  }
}
