import 'package:IFTLZ/connection/disconnect_in_api.dart';
import 'package:IFTLZ/reusable_widget/method/cookie_managing.dart';

void disconnect(String pseudo){
  disconnectInApi(pseudo);
  deleteCookie("id");
  deleteCookie("pseudo");
  deleteCookie("idComputer");

}