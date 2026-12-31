import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final countProvider = StateProvider<int>((ref) => 50);

class MyWidget extends ConsumerWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(countProvider);
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: Column(
              children: [
                Text('Counter App ', style: TextStyle(fontSize: 24)),
                SizedBox(height: 30),
                Text('$count', style: TextStyle(fontSize: 37)),
              ],
            ),
          ),
          SizedBox(height: 40),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    ref.read(countProvider.notifier).state++;
                  },
                  icon: Icon(Icons.add),
                ),
                SizedBox(width: 30),
                IconButton(
                  onPressed: () {
                    ref.read(countProvider.notifier).state--;
                  },
                  icon: Icon(Icons.remove),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
