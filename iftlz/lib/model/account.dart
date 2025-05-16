import 'package:flutter/foundation.dart';

class Account {
  final String _email;
  final String _pseudo;
  final String _id;

  Account(this._email, this._pseudo, this._id);

  String get email => _email;
  String get pseudo => _pseudo;
  String get id => _id;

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
      print('Id: $_id');
    }

  }
}

