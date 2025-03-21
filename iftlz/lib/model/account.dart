import 'package:flutter/foundation.dart';

class Account {
  final String _email;
  final String _pseudo;

  Account(this._email, this._pseudo);

  String get email => _email;
  String get pseudo => _pseudo;

  /*
  set email(String newEmail){
    _email = newEmail;
  }
  */

  set pseudo(String newPseudo) {
    pseudo = newPseudo;
  }

  void displayAccountInfo() {
    if (kDebugMode) {
      print('Email: $_email');
      print('Pseudo: $_pseudo');
    }

  }
}

