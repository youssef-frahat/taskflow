import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/services/hive/hive_service.dart';

final hiveServiceProvider = Provider<HiveService>((ref) => HiveService());
