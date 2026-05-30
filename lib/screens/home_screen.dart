import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/theme_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Toggle Theme App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isDark ? Icons.dark_mode : Icons.light_mode,
              size: 80,
              color: isDark ? Colors.yellow : Colors.orange,
            ),
            const SizedBox(height: 24),
            Text(
              isDark ? 'Dark Mode' : 'Light Mode',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            Switch(
              value: isDark,
              onChanged: (value) {
                ref.read(themeProvider.notifier).state = value;
              },
            ),
            const SizedBox(height: 12),
            Text(
              isDark ? 'Switch OFF for Light Mode' : 'Switch ON for Dark Mode',
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
