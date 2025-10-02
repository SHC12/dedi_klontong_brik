import 'package:dedi_klontong_brik/core/di/injector.dart';
import 'package:dedi_klontong_brik/core/local/hive_manager.dart';
import 'package:dedi_klontong_brik/core/locale/app_locale.dart';
import 'package:dedi_klontong_brik/features/product/presentation/cubit/list/product_list_cubit.dart';
import 'package:dedi_klontong_brik/features/product/presentation/cubit/mutate/product_mutation_cubit.dart';
import 'package:dedi_klontong_brik/features/product/domain/repositories/product_repository.dart';
import 'package:dedi_klontong_brik/features/product/presentation/pages/product_list_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sizer/sizer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await FlutterLocalization.instance.ensureInitialized();
  await initDI();
  await HiveManager.init();
  await SentryFlutter.init((options) {
    options.dsn = dotenv.env['SENTRY_DSN'];

    options.tracesSampleRate = 1.0;

    options.profilesSampleRate = 1.0;
  }, appRunner: () => runApp(const MyApp()));
  // runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final FlutterLocalization _localization = FlutterLocalization.instance;

  @override
  void initState() {
    super.initState();
    _localization.init(
      mapLocales: [const MapLocale('en', AppLocale.EN), const MapLocale('id', AppLocale.ID)],
      initLanguageCode: 'en',
    );
    _localization.onTranslatedLanguage = (Locale? _) => setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ProductListCubit(sl<ProductRepository>())..fetch()),
        BlocProvider(create: (_) => ProductMutationCubit(sl<ProductRepository>())),
      ],
      child: Sizer(
        builder: (context, orientation, screenType) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Dedi Klontong',
            supportedLocales: _localization.supportedLocales,
            localizationsDelegates: _localization.localizationsDelegates,
            theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
            routes: {'/': (_) => const ProductListPage()},
            initialRoute: '/',
          );
        },
      ),
    );
  }
}
