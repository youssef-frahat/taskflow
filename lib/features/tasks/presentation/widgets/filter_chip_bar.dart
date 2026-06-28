import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/core/constants/category_constants.dart';
import 'package:taskflow/features/tasks/presentation/providers/task_providers.dart';

class FilterChipBar extends ConsumerWidget {
  const FilterChipBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(taskFilterProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _StatusChip(
            label: 'All',
            selected: filter.statusFilter == TaskStatusFilter.all,
            onSelected: () => ref.read(taskFilterProvider.notifier).state =
                filter.copyWith(statusFilter: TaskStatusFilter.all),
          ),
          const SizedBox(width: 8),
          _StatusChip(
            label: 'Active',
            selected: filter.statusFilter == TaskStatusFilter.active,
            onSelected: () => ref.read(taskFilterProvider.notifier).state =
                filter.copyWith(statusFilter: TaskStatusFilter.active),
          ),
          const SizedBox(width: 8),
          _StatusChip(
            label: 'Done',
            selected: filter.statusFilter == TaskStatusFilter.completed,
            onSelected: () => ref.read(taskFilterProvider.notifier).state =
                filter.copyWith(statusFilter: TaskStatusFilter.completed),
          ),
          const SizedBox(width: 16),
          Container(
            width: 1,
            height: 24,
            color: colorScheme.outline.withValues(alpha: 0.3),
          ),
          const SizedBox(width: 16),
          ...TaskCategory.values.map((category) {
            final isSelected = filter.categoryFilter == category;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(category.label),
                avatar: Icon(
                  category.icon,
                  size: 18,
                  color: isSelected
                      ? colorScheme.onSecondaryContainer
                      : category.color(Theme.of(context).brightness),
                ),
                selected: isSelected,
                onSelected: (_) {
                  ref.read(taskFilterProvider.notifier).state =
                      filter.copyWith(
                    categoryFilter: isSelected ? null : category,
                    clearCategory: isSelected,
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      showCheckmark: false,
    );
  }
}
