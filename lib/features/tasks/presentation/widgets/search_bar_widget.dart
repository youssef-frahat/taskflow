import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/features/tasks/presentation/providers/task_providers.dart';

class TaskSearchBar extends ConsumerWidget {
  const TaskSearchBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(taskFilterProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: SearchBar(
        hintText: 'Search tasks...',
        leading: Icon(Icons.search_rounded, color: colorScheme.primary),
        trailing: filter.searchQuery.isNotEmpty
            ? [
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () {
                    ref.read(taskFilterProvider.notifier).state =
                        filter.copyWith(searchQuery: '');
                  },
                ),
              ]
            : null,
        onChanged: (value) {
          ref.read(taskFilterProvider.notifier).state =
              filter.copyWith(searchQuery: value);
        },
        elevation: WidgetStateProperty.all(0),
        backgroundColor: WidgetStateProperty.all(
          colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    );
  }
}
