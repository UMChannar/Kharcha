import 'package:flutter/widgets.dart';
import 'package:kharcha/app.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/db/app_database.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase.open();
  runApp(KharchaApp(database: db, clock: const Clock()));
}
