import 'package:flutter/material.dart';

class LocaleController extends ChangeNotifier {
  bool arabic = true;

  void useArabic(bool value) {
    if (arabic == value) return;
    arabic = value;
    notifyListeners();
  }
}

class LocaleScope extends InheritedNotifier<LocaleController> {
  const LocaleScope({
    super.key,
    required LocaleController controller,
    required super.child,
  }) : super(notifier: controller);

  static LocaleController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LocaleScope>();
    assert(scope != null, 'LocaleScope is missing');
    return scope!.notifier!;
  }
}

class Bi {
  final String ar;
  final String en;
  const Bi(this.ar, this.en);

  String t(bool arabic) => arabic ? ar : en;
}
