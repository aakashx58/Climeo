import 'package:climeo/app.dart';
import 'package:climeo/core/di/injection_container.dart';
import 'package:flutter/cupertino.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize dependency injection (get_it)
  await init();

  runApp(const ClimeoApp());
}
