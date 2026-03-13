import 'package:flutter/foundation.dart';

class PreferencesModel extends ChangeNotifier {
  bool _acak = false;
  bool _berulang = false;

  bool get acak => _acak;
  bool get berulang => _berulang;

  set acak(bool value) {
    _acak = value;
    notifyListeners();
  }

  set berulang(bool value) {
    _berulang = value;
    notifyListeners();
  }
}
