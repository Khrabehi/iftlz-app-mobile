import 'package:Iftlz/model/account.dart';
import 'package:flutter/material.dart';

class AccountGlobal extends ChangeNotifier {
  Account _account = Account("tmp@mail.com", "tmp", "0");
  Account get account => _account;

  void updateAccount(String email, String pseudo, String id) {
    _account = Account(email, pseudo, id);
    notifyListeners();
  }

  set pseudo(String newPseudo) {
    _account.pseudo = newPseudo;
  }

  String get id => _account.id;
  String get email => _account.email;
  String get pseudo => _account.pseudo;

  void displayInfoUser(){
    _account.displayAccountInfo();
  }
}