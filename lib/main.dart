import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:pawplan/data/store/key_value_storage.dart';

import 'app.dart';
import 'flavors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final KeyValueStorage storage = KeyValueStorage();
  await storage.initializeBox('key-value');
  await dotenv.load(fileName: '.env');

  F.appFlavor = Flavor.values.firstWhere(
    (element) => element.name == appFlavor,
    orElse: () => Flavor.development,
  );

  runApp(const App());
}
