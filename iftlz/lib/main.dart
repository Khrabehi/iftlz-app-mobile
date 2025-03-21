import 'package:Iftlz/model/global_account.dart';
import 'package:Iftlz/model/global_object.dart';
import 'package:Iftlz/reusable_widget/method/http_override.dart';
import 'package:Iftlz/views/connection/sign_in_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AccountGlobal()),
          ChangeNotifierProvider(create: (_) => GlobalObject()),
        ],
        child: const Iftlz(),
      )
  );
}

class Iftlz extends StatelessWidget {
  const Iftlz({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Iftlz',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const SignInScreen(signupInfo: "Connexion :"),
      debugShowCheckedModeBanner: false,
    );
  }
}
