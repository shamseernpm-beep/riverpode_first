import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'product_model.dart';

final products = [
  const Product(id: '1', name: 'T-shirt', price: 100),
  const Product(id: '2', name: 'Shoes', price: 500),
  const Product(id: '3', name: 'Watch', price: 300),
];

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(
  CartNotifier.new,
);

class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() {
    return [];
  }
}

void addToCart(WidgetRef ref, Product product) {
  final cart = ref.read(cartProvider);

  for (final item in cart) {
    if (item.product.id == product.id) {
      ref.read(cartProvider.notifier).state = [
        for (final cartItem in cart)
          if (cartItem.product.id == product.id)
            CartItem(product: product, quantity: cartItem.quantity + 1)
          else
            cartItem,
      ];
      return;
    }
  }

  ref.read(cartProvider.notifier).state = [
    ...cart,
    CartItem(product: product, quantity: 1),
  ];
}

void removeFromCart(WidgetRef ref, Product product) {
  final cart = ref.read(cartProvider);

  ref.read(cartProvider.notifier).state = [
    for (final item in cart)
      if (item.product.id != product.id)
        item
      else if (item.quantity > 1)
        CartItem(product: item.product, quantity: item.quantity - 1),
  ];
}
