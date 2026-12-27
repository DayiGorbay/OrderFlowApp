import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:orderflow_app/app/router.dart';

class OrderFlowApp extends StatelessWidget {
    const OrderFlowApp({super.key});

    @override
    Widget build(BuildContext context) {
    return MaterialApp.router(
        title: 'OrderFlow',
        debugShowCheckedModeBanner: false,

        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],

        supportedLocales: [
          Locale('fa'),
        ],

        theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.indigo,
        ),
        routerConfig: appRouter,
    );
  }
}