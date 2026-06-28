import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/features/tasks/presentation/widgets/empty_tasks_view.dart';

void main() {
  testWidgets('EmptyTasksView renders title and subtitle', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyTasksView(
            title: 'No tasks yet',
            subtitle: 'Tap + to create your first task and stay organized.',
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('No tasks yet'), findsOneWidget);
    expect(
      find.text('Tap + to create your first task and stay organized.'),
      findsOneWidget,
    );
  });
}
