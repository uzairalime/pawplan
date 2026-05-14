import 'package:flutter_dotenv/flutter_dotenv.dart';

enum Environment { development, production }

class AppConfig {
  static Environment get flavor => Environment.values.firstWhere(
    (e) => e.name == const String.fromEnvironment('FLAVOR'),
    orElse: () => Environment.development,
  );

  static String get baseUrl =>
      dotenv.env['BASE_URL'] ?? const String.fromEnvironment('BASE_URL');

  @override
  String toString() {
    return '''

      flavor: ${flavor.name}
      baseUrl: $baseUrl      
      
    ''';
  }
}
