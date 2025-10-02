import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter_localization/flutter_localization.dart';

Widget pumpApp({required Widget child, List<BlocProvider>? blocProviders, ThemeData? theme}) {
  final app = MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: theme ?? ThemeData(useMaterial3: true),
    localizationsDelegates: FlutterLocalization.instance.localizationsDelegates,
    supportedLocales: FlutterLocalization.instance.supportedLocales,
    home: child,
  );

  final wrapped = Sizer(builder: (context, orientation, deviceType) => app);

  if (blocProviders == null || blocProviders.isEmpty) {
    return wrapped;
  }
  return MultiBlocProvider(providers: blocProviders, child: wrapped);
}
