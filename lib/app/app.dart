import 'package:flutter/material.dart';
import 'package:orderflow_app/features/home/presentation/pages/home.dart';

class OrderFlowApp extends StatelessWidget {
    const OrderFlowApp({super.key});

    @override
    Widget build(BuildContext context) {
    return MaterialApp(
        title: 'OrderFlow',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.indigo,
        ),
        home: const OrderFlowHome(),
    );
  }
}