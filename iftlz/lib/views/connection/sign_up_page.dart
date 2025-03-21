import 'package:email_validator/email_validator.dart';
import 'package:IFTLZ/views/connection/sign_in_page.dart';
import 'package:flutter/material.dart';
import 'package:IFTLZ/connection/creating_user_in_api.dart';
import 'package:IFTLZ/reusable_widget/method/message_pop_up.dart';
import 'package:IFTLZ/reusable_widget/widget/text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  SignUpScreenState createState() => SignUpScreenState();
}

class SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _emailTextController = TextEditingController();
  final TextEditingController _passwordTextController = TextEditingController();
  final TextEditingController _passwordVerifyTextController = TextEditingController();
  final TextEditingController _pseudoTextController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
          color: const Color(0x00000000),
          child: Stack(
          children: [
            SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: SingleChildScrollView(
              child: Column(
                  children: <Widget>[
                    SizedBox(
                      height: screenHeight*0.1,
                    ),
                    Container(
                      width: screenWidth * 0.9,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.black,
                          width: 2.0,
                        ),
                        color: const Color(0xFF1B438F),
                      ),
                      child: Column(
                        children: [
                          Padding(
                              padding: const EdgeInsets.all(15),
                            child : Column(
                              children: [
                                const SizedBox(
                                  height: 20,
                                ),
                                Text(
                                  'Inscription : ',
                                  style: TextStyle(color: Colors.white, fontSize: screenWidth*0.04),
                                ),
                                usableTextField(
                                    "Entrez votre Mail", Icons.person_outline, false,
                                    _emailTextController,false, Colors.lightBlueAccent, screenWidth*0.8, screenHeight*0.1),
                                const SizedBox(
                                  height: 20,
                                ),
                                usableTextField(
                                    "Entrez votre pseudo", Icons.person_outline, false,
                                    _pseudoTextController,false, Colors.lightBlueAccent, screenWidth*0.8, screenHeight*0.1),
                                const SizedBox(
                                  height: 20,
                                ),
                                usableTextField(
                                    "Entrez votre mot de passe", Icons.lock_outline, true,
                                    _passwordTextController,false, Colors.lightBlueAccent, screenWidth*0.8, screenHeight*0.1),
                                const SizedBox(
                                  height: 20,
                                ),
                                usableTextField(
                                    "Confirmez votre mot de passe", Icons.lock_outline, true,
                                    _passwordVerifyTextController,false, Colors.lightBlueAccent, screenWidth*0.8, screenHeight*0.1),
                                const SizedBox(
                                  height: 30,
                                ),
                                TextButton(
                                  style: ButtonStyle(
                                    backgroundColor: WidgetStateProperty.all<Color>(Colors.lightBlueAccent),
                                    minimumSize: WidgetStateProperty.all<Size>(Size(screenWidth*0.6, screenHeight*0.07)),
                                    maximumSize: WidgetStateProperty.all<Size>(Size(screenWidth*0.6, screenHeight*0.07)),
                                    side: WidgetStateProperty.all(
                                      const BorderSide(
                                        color: Colors.black,
                                        width: 2.0,
                                      ),
                                    ),
                                  ),
                                  onPressed: () async {
                                    try {
                                      if (_emailTextController.text.isEmpty) {
                                        showMessagePopUp(context, "Email manquant",
                                            "Veuillez rentrer votre mail", Colors.white54);
                                      } else if (!EmailValidator.validate(_emailTextController.text)) {
                                        showMessagePopUp(context, "Email Incorrect",
                                            "Veuillez rentrer correctement votre mail",
                                            Colors.white54);
                                      } else if (_pseudoTextController.text.isEmpty) {
                                        showMessagePopUp(context, "Pseudo manquant",
                                            "Veuillez rentrer votre pseudo", Colors.white54);
                                      } else if (_passwordTextController.text.isEmpty) {
                                        showMessagePopUp(context, "Mot de passe manquant",
                                            "Veuillez rentrer votre mot de passe",
                                            Colors.white54);
                                      } else if (_passwordVerifyTextController.text
                                          .isEmpty) {
                                        showMessagePopUp(context, "Mot de passe manquant",
                                            "Veuillez confirmez votre mot de passe",
                                            Colors.white54);
                                      } else if (_passwordTextController.text.length <
                                          6) {
                                        showMessagePopUp(
                                            context, "Mot de passe incorrect",
                                            "Veuillez mettre un de minimum 6 caractères",
                                            Colors.white54);
                                      } else if (_passwordVerifyTextController.text !=
                                          _passwordTextController.text) {
                                        showMessagePopUp(
                                            context, "Mot de passe non identiques",
                                            "Les deux mots de passe ne sont pas identiques",
                                            Colors.white54);
                                      } else if (_pseudoTextController.text.length > 100){
                                        showMessagePopUp(
                                            context, "Pseudo trop long",
                                            "Votre pseudo ne peut pas dépasser 100 caractères",
                                            Colors.white54);
                                      } else if(_passwordVerifyTextController.text.length > 400){
                                        showMessagePopUp(
                                            context, "Mot de passe trop long",
                                            "Votre mot de passe ne peut pas dépasser 400 caractères",
                                            Colors.white54);
                                      } else if(_emailTextController.text.length > 200){
                                        showMessagePopUp(
                                            context, "Email trop long",
                                            "Votre email ne peut pas dépasser 200 caractères",
                                            Colors.white54);
                                      }else {
                                        String response = await creatingUserInApi(
                                            _emailTextController.text,
                                            _pseudoTextController.text,
                                            _passwordTextController.text);
                                        response = response.replaceAll(' ', '');
                                        if (response == "OK") {
                                          if (context.mounted) {
                                            Navigator.push(context, MaterialPageRoute(
                                                builder: (context) =>
                                                const SignInScreen(signupInfo: "Vous avez bien été inscrit ! Veuillez maintenant vous connectez.")
                                            ));
                                          }
                                        } else if (response == "pseudoalreadyuse") {
                                          if (context.mounted) {
                                            showMessagePopUp(
                                                context, "Pseudo déjà utilisé",
                                                "Ce pseudo est déjà utilisé par un utilisateur",
                                                Colors.white54);
                                          }
                                        } else if (response == "emailalreadyuse") {
                                          if (context.mounted) {
                                            showMessagePopUp(context, "Mail déjà utilisé",
                                                "Cet email déjà utilisé par un utilisateur",
                                                Colors.white54);
                                          }
                                        } else {
                                          if (context.mounted) {
                                            showMessagePopUp(
                                                context, "Erreur", response, Colors.white54);
                                          }
                                        }
                                      }
                                    }catch(e){
                                      if (context.mounted) {
                                        showMessagePopUp(
                                            context, "Erreur", e.toString(), Colors.white54);
                                      }
                                    }
                                  },
                                  child: const Text(
                                    "Créer le compte",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ]
                      ),
                    ),
                  ]
              ),
            )
        )
      ],
      ),
    ),
    );
  }
}