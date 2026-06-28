import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:taskflow/core/constants/app_constants.dart';
import 'package:taskflow/core/router/app_router.dart';
import 'package:taskflow/features/tasks/presentation/providers/task_providers.dart';
import 'package:taskflow/features/tasks/presentation/widgets/empty_tasks_view.dart';
import 'package:taskflow/features/tasks/presentation/widgets/filter_chip_bar.dart';
import 'package:taskflow/features/tasks/presentation/widgets/search_bar_widget.dart';
import 'package:taskflow/features/tasks/presentation/widgets/task_list_item.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allTasks = ref.watch(taskListProvider);
    final filteredTasks = ref.watch(filteredTasksProvider);
    final activeCount = allTasks.where((t) => !t.isCompleted).length;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppConstants.appName),
            Text(
              '$activeCount active task${activeCount == 1 ? '' : 's'}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
            onPressed: () => context.push(AppRoutes.settings),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const TaskSearchBar(),
          const FilterChipBar(),
          const SizedBox(height: 8),
          Expanded(
            child: filteredTasks.isEmpty
                ? EmptyTasksView(
                    title: allTasks.isEmpty
                        ? 'No tasks yet'
                        : 'No matching tasks',
                    subtitle: allTasks.isEmpty
                        ? 'Tap + to create your first task and stay organized.'
                        : 'Try adjusting your search or filters.',
                    icon: allTasks.isEmpty
                        ? Icons.add_task_rounded
                        : Icons.search_off_rounded,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: filteredTasks.length,
                    itemBuilder: (context, index) {
                      final task = filteredTasks[index];
                      return TaskListItem(
                        task: task,
                        index: index,
                        onToggle: () => ref
                            .read(taskListProvider.notifier)
                            .toggleCompletion(task.id),
                        onDelete: () => ref
                            .read(taskListProvider.notifier)
                            .deleteTask(task.id),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.addTask),
        icon: const Icon(Icons.add_rounded),
        label: const Text('New Task'),
      ),
    );
  }
}
