import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageChangeController extends ChangeNotifier {
    Locale? NewAppLocal;
  Locale? get appLocal => NewAppLocal;

  Future<void> changelanguage(Locale type) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    NewAppLocal = type;
    if (type == const Locale('en')) {
      await sp.setString('lang', 'en');
    }
    else if (type == const Locale('hi')) {
      await sp.setString('lang', 'hi');
    }
    else if (type == const Locale('gu')) {
      await sp.setString('lang', 'gu');
    } else {
      await sp.setString('lang', 'en');
    }
    notifyListeners();

  }
}