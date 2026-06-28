import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:taskflow/features/tasks/presentation/screens/add_edit_task_screen.dart';
import 'package:taskflow/features/tasks/presentation/screens/home_screen.dart';
import 'package:taskflow/features/tasks/presentation/screens/splash_screen.dart';
import 'package:taskflow/features/settings/presentation/screens/settings_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const splash = '/';
  static const home = '/home';
  static const addTask = '/task/add';
  static const editTask = '/task/edit';
  static const settings = '/settings';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.addTask,
        builder: (context, state) => const AddEditTaskScreen(),
      ),
      GoRoute(
        path: '${AppRoutes.editTask}/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return AddEditTaskScreen(taskId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  );
});
