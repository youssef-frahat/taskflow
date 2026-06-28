import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/core/constants/app_constants.dart';
import 'package:taskflow/services/hive/hive_providers.dart';
import 'package:taskflow/services/hive/hive_service.dart';

final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier(ref.watch(hiveServiceProvider));
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier(this._hiveService) : super(ThemeMode.system) {
    _loadThemeMode();
  }

  final HiveService _hiveService;

  void _loadThemeMode() {
    final stored = _hiveService.settingsBox.get(AppConstants.themeModeKey);
    if (stored is String) {
      state = ThemeMode.values.firstWhere(
        (mode) => mode.name == stored,
        orElse: () => ThemeMode.system,
      );
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await _hiveService.settingsBox.put(AppConstants.themeModeKey, mode.name);
  }
}
