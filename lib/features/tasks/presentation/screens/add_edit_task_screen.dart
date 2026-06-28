import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:taskflow/core/constants/category_constants.dart';
import 'package:taskflow/core/utils/date_formatter.dart';
import 'package:taskflow/features/tasks/domain/entities/task.dart';
import 'package:taskflow/features/tasks/presentation/providers/task_providers.dart';
import 'package:uuid/uuid.dart';

class AddEditTaskScreen extends ConsumerStatefulWidget {
  const AddEditTaskScreen({super.key, this.taskId});

  final String? taskId;

  @override
  ConsumerState<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends ConsumerState<AddEditTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  TaskCategory _category = TaskCategory.personal;
  DateTime? _dueDate;
  bool _isLoading = true;
  Task? _existingTask;

  bool get isEditing => widget.taskId != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadTask());
    } else {
      _isLoading = false;
    }
  }

  void _loadTask() {
    final task = ref.read(getTaskByIdUseCaseProvider)(widget.taskId!);
    setState(() {
      if (task != null) {
        _existingTask = task;
        _titleController.text = task.title;
        _descriptionController.text = task.description;
        _category = task.category;
        _dueDate = task.dueDate;
      }
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
      helpText: 'Select due date',
    );

    if (picked != null) {
      setState(() => _dueDate = picked);
    }
  }

  Future<void> _saveTask() async {
    if (!_formKey.currentState!.validate()) return;

    final notifier = ref.read(taskListProvider.notifier);
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();

    if (isEditing && _existingTask != null) {
      await notifier.updateTask(
        _existingTask!.copyWith(
          title: title,
          description: description,
          category: _category,
          dueDate: _dueDate,
          clearDueDate: _dueDate == null,
        ),
      );
    } else {
      await notifier.addTask(
        Task(
          id: const Uuid().v4(),
          title: title,
          description: description,
          category: _category,
          isCompleted: false,
          createdAt: DateTime.now(),
          dueDate: _dueDate,
        ),
      );
    }

    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (isEditing && _existingTask == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Task not found')),
        body: const Center(child: Text('This task no longer exists.')),
      );
    }

    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Task' : 'New Task'),
        actions: [
          TextButton(
            onPressed: _saveTask,
            child: const Text('Save'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'What needs to be done?',
                prefixIcon: Icon(Icons.title_rounded),
              ),
              textCapitalization: TextCapitalization.sentences,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a task title';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Add details (optional)',
                prefixIcon: Icon(Icons.notes_rounded),
                alignLabelWithHint: true,
              ),
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 24),
            Text(
              'Category',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: TaskCategory.values.map((category) {
                final isSelected = _category == category;
                final color = category.color(Theme.of(context).brightness);
                return ChoiceChip(
                  label: Text(category.label),
                  avatar: Icon(category.icon, size: 18, color: color),
                  selected: isSelected,
                  onSelected: (_) => setState(() => _category = category),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            Text(
              'Due Date',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: Icon(Icons.event_rounded, color: colorScheme.primary),
                title: Text(
                  _dueDate == null
                      ? 'No due date'
                      : DateFormatter.formatFull(_dueDate!),
                ),
                subtitle: _dueDate != null
                    ? Text(DateFormatter.formatDueDate(_dueDate!))
                    : const Text('Tap to set a reminder date'),
                trailing: _dueDate != null
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () => setState(() => _dueDate = null),
                      )
                    : const Icon(Icons.chevron_right_rounded),
                onTap: _pickDueDate,
              ),
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: _saveTask,
              icon: const Icon(Icons.check_rounded),
              label: Text(isEditing ? 'Update Task' : 'Save Task'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
