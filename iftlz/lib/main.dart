import 'package:Iftlz/model/global_account.dart';
import 'package:Iftlz/model/global_object.dart';
import 'package:Iftlz/reusable_widget/method/http_override.dart';
import 'package:Iftlz/views/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'dart:io';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown, // tu peux enlever celui-là si tu veux seulement portraitUp
  ]);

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
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
