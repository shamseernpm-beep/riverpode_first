import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final countProvider = StateProvider<int>((ref) => 50);

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer(
        builder: (context, ref, child) {
          final count = ref.watch(countProvider);
          return Center(
            child: Center(
              child: Column(
                children: [
                  Text('$count', style: TextStyle(fontSize: 37)),
                  Text('$count', style: TextStyle(fontSize: 37)),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: Consumer(
        builder: (context, ref, child) {
          return FloatingActionButton(
            onPressed: () {
              ref.read(countProvider.notifier).state++;
            },
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }
}
