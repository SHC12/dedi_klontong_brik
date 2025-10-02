import 'package:dedi_klontong_brik/core/locale/app_locale.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> initTestApp() async {
  TestWidgetsFlutterBinding.ensureInitialized();

  SharedPreferences.setMockInitialValues(<String, Object>{});

  final loc = FlutterLocalization.instance;
  await loc.ensureInitialized();
  loc.init(mapLocales: const [MapLocale('en', AppLocale.EN), MapLocale('id', AppLocale.ID)], initLanguageCode: 'en');
}
