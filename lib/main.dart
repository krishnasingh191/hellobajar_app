import 'package:flutter/material.dart';
import 'package:hellobajar/data/services/storage_service.dart';
import 'package:hellobajar/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService().init();
  runApp(const MyApp());
}
