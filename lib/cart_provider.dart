import 'package:flutter_riverpod/legacy.dart';

import 'product_model.dart';

final cartProvider = StateProvider<List<Product>>((ref) => []);
