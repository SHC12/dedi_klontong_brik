import 'package:flutter_dotenv/flutter_dotenv.dart';

final class AppConfig {
  static String get baseUrl {
    final url = dotenv.env['BASE_URL'] ?? '';
    if (url.isEmpty) {
      throw StateError('BASE_URL is missing. Set it in .env');
    }
    return url;
  }
}

final class Endpoints {
  static const String products = '/products';
}
