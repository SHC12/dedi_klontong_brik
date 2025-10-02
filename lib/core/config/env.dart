import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static String get baseUrl => dotenv.get('BASE_URL');
  static String get token => dotenv.get('TOKEN');
  static String get productsResource => dotenv.get('PRODUCTS', fallback: 'products');
  static String get salesResource => dotenv.get('SALES', fallback: 'sales');

  static String resourceUrl(String resource) => '$baseUrl/$token/$resource';
}
