import 'package:flutter/material.dart';

enum TaskCategory {
  work,
  study,
  personal,
  shopping;

  String get label {
    switch (this) {
      case TaskCategory.work:
        return 'Work';
      case TaskCategory.study:
        return 'Study';
      case TaskCategory.personal:
        return 'Personal';
      case TaskCategory.shopping:
        return 'Shopping';
    }
  }

  IconData get icon {
    switch (this) {
      case TaskCategory.work:
        return Icons.work_outline_rounded;
      case TaskCategory.study:
        return Icons.menu_book_outlined;
      case TaskCategory.personal:
        return Icons.person_outline_rounded;
      case TaskCategory.shopping:
        return Icons.shopping_bag_outlined;
    }
  }

  Color color(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    switch (this) {
      case TaskCategory.work:
        return isDark ? const Color(0xFF7C9EFF) : const Color(0xFF3D5AFE);
      case TaskCategory.study:
        return isDark ? const Color(0xFF80CBC4) : const Color(0xFF00897B);
      case TaskCategory.personal:
        return isDark ? const Color(0xFFF48FB1) : const Color(0xFFD81B60);
      case TaskCategory.shopping:
        return isDark ? const Color(0xFFFFCC80) : const Color(0xFFEF6C00);
    }
  }

  static TaskCategory fromString(String value) {
    return TaskCategory.values.firstWhere(
      (category) => category.name == value,
      orElse: () => TaskCategory.personal,
    );
  }
}
