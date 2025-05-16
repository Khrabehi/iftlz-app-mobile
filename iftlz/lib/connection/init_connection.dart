import 'package:Iftlz/connection/try_connection_with_id_in_api.dart';
import 'package:Iftlz/model/global_account.dart';
import 'package:Iftlz/model/global_object.dart';
import 'package:flutter/material.dart';
import '../reusable_widget/method/session_managing.dart';
import '../views/home.dart';

void initConnection(AccountGlobal user, GlobalObject object, BuildContext context){
  getItemSession("id").then((result1) async {
    if (result1 != null) {
      String id = result1;
      getItemSession("pseudo").then((result2) async {
        if (result2 != null) {
          String? pseudo = result2;
          getItemSession("idComputer").then((result3) async {
            if (result3 != null) {
              String? idComputer = result3.toString();
              if (pseudo!.isNotEmpty && idComputer.isNotEmpty) {
                tryConnectionWithSession(id, pseudo, idComputer, object).then((List<dynamic> myList) {
                  if (myList[0]) {
                    if (context.mounted) {
                      user.updateAccount(myList[1], myList[2], myList[3]);
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
                    }
                  }
                });
              }
            }
          });
        }
      });
    }
  });
}
