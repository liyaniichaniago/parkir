import 'package:flutter/foundation.dart';

class TokenProvider extends ChangeNotifier {
  String? _token;
  String? _name;
  int? _userId;
  String? _email;
  String? _noHp;

  String? get token => _token;
  String? get name => _name;
  int? get userId => _userId;
  String? get email => _email;
  String? get noHp => _noHp;

  void setToken(int userId, String? token, name, email, noHp) {
    _token = token;
    _name = name;
    _userId = userId;
    _email = email;
    _noHp = noHp;
    notifyListeners();
  }
}
