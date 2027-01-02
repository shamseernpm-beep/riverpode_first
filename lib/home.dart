import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'cart.dart';
import 'product_list.dart';
import 'cart_provider.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartPage()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return ListTile(
            title: Text(product.name),
            subtitle: Text('Price: ₹${product.price}'),
            trailing: ElevatedButton(
              onPressed: () {
                final cart = ref.read(cartProvider);

                if (!cart.contains(product)) {
                  ref.read(cartProvider.notifier).state = [...cart, product];
                }
              },
              child: const Text('Add to Cart'),
            ),
          );
        },
      ),
    );
  }
}
