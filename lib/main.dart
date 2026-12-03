import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'locale.dart';
import 'router.dart';
import 'theme.dart';

void main() {
  runApp(const ChangeRoot());
}

class ChangeRoot extends StatefulWidget {
  const ChangeRoot({super.key});

  @override
  State<ChangeRoot> createState() => _ChangeRootState();
}

class _ChangeRootState extends State<ChangeRoot> {
  final LocaleController _locale = LocaleController();

  @override
  void dispose() {
    _locale.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LocaleScope(
      controller: _locale,
      child: const ChangeApp(),
    );
  }
}

class ChangeApp extends StatelessWidget {
  const ChangeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final arabic = LocaleScope.of(context).arabic;
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Change 2 Earn',
      theme: buildTheme(),
      locale: Locale(arabic ? 'ar' : 'en'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: appRouter,
    );
  }
}
