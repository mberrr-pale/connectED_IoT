import 'package:flutter/material.dart';

import 'app/app.dart';
import 'core/localization/language_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await LanguageController.instance.loadLanguage();

  runApp(const ConnectedIoTApp());
}
