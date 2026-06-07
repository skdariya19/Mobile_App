import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/theme_provider.dart';

class CustomTopBar extends ConsumerWidget {
  const CustomTopBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(themeProvider);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Theme Toggle
          GestureDetector(
            onTap: () {
              ref.read(themeProvider.notifier).toggleTheme();
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).colorScheme.secondary,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                isDarkMode ? Icons.dark_mode : Icons.light_mode,
                color: Theme.of(context).textTheme.bodyLarge?.color,
                size: 20,
              ),
            ),
          ),
          
          // Profile Icon
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Theme.of(context).colorScheme.secondary,
                width: 1.5,
              ),
            ),
            child: Icon(
              Icons.person_outline,
              color: Theme.of(context).textTheme.bodyLarge?.color,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
