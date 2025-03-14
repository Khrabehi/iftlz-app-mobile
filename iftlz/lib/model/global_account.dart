import 'package:IFTLZ/model/account.dart';
import 'package:flutter/material.dart';

class AccountGlobal extends ChangeNotifier {
  Account _account = Account("tmp@mail.com", "tmp");
  Account get account => _account;

  void updateAccount(String email, String pseudo) {
    _account = Account(email, pseudo);
    notifyListeners();
  }

  set pseudo(String newPseudo) {
    _account.pseudo = newPseudo;
  }

  String get email => _account.email;
  String get pseudo => _account.pseudo;

  void displayInfoUser(){
    _account.displayAccountInfo();
  }
}