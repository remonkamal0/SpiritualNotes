import 'package:flutter/material.dart';
import 'SpiritualNotesPage.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // إعداد اللغة العربية
      locale: const Locale('ar', 'EG'),
      supportedLocales: const [
        Locale('ar', 'EG'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      theme: ThemeData(
        fontFamily: 'Cairo', // 👈 استخدم فونت كايرو
        scaffoldBackgroundColor: const Color(0xFFF9F5F7),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontFamily: 'Cairo'),
        ),
      ),

      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: SpiritualNotesPage(),
      ),
    );
  }
}
