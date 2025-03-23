import 'package:Iftlz/reusable_widget/widget/button.dart';
import 'package:email_validator/email_validator.dart';
import 'package:Iftlz/views/connection/sign_in_page.dart';
import 'package:flutter/material.dart';
import 'package:Iftlz/connection/creating_user_in_api.dart';
import 'package:Iftlz/reusable_widget/method/message_pop_up.dart';
import 'package:Iftlz/reusable_widget/widget/text_field.dart';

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
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFBA3D2C), Color(0xFFFF9944)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(left: screenWidth * 0.04, top: screenHeight * 0.02),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),

              Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: <Widget>[
                      SizedBox(height: screenHeight * 0.05),

                      /// Title
                      Text(
                        'Inscription : ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: screenWidth * 0.06,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: screenHeight * 0.03),

                      /// Form fields
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
                        child: Column(
                          children: [
                            /// Email
                            usableTextField(
                              controller: _emailTextController,
                              hintText: "Entrez votre Mail",
                              icon: Icons.person_outline,
                              obscureText: false,
                              isReadOnly: false,
                              width: screenWidth * 0.8,
                              height: screenHeight * 0.05,
                            ),

                            const SizedBox(height: 20),

                            /// Pseudo
                            usableTextField(
                              controller: _pseudoTextController,
                              hintText: "Entrez votre pseudo",
                              icon: Icons.person_outline,
                              obscureText: false,
                              isReadOnly: false,
                              width: screenWidth * 0.8,
                              height: screenHeight * 0.05,
                            ),

                            const SizedBox(height: 20),

                            /// Password
                            usableTextField(
                              controller: _passwordTextController,
                              hintText: "Entrez votre mot de passe",
                              icon: Icons.lock_outline,
                              obscureText: true,
                              isReadOnly: false,
                              width: screenWidth * 0.8,
                              height: screenHeight * 0.05,
                            ),

                            const SizedBox(height: 20),

                            /// Confirm Password
                            usableTextField(
                              controller: _passwordVerifyTextController,
                              hintText: "Confirmez votre mot de passe",
                              icon: Icons.lock_outline,
                              obscureText: true,
                              isReadOnly: false,
                              width: screenWidth * 0.8,
                              height: screenHeight * 0.05,
                            ),

                            const SizedBox(height: 30),

                            /// Sign Up button
                            CustomButton(
                              text: "S'inscrire",
                              width: screenWidth * 0.7,
                              onTap: () async {
                                try {
                                  if (_emailTextController.text.isEmpty) {
                                    showMessagePopUp(context, "Email manquant", "Veuillez rentrer votre mail", Colors.white54);
                                  } else if (!EmailValidator.validate(_emailTextController.text)) {
                                    showMessagePopUp(context, "Email Incorrect", "Veuillez rentrer correctement votre mail", Colors.white54);
                                  } else if (_pseudoTextController.text.isEmpty) {
                                    showMessagePopUp(context, "Pseudo manquant", "Veuillez rentrer votre pseudo", Colors.white54);
                                  } else if (_passwordTextController.text.isEmpty) {
                                    showMessagePopUp(context, "Mot de passe manquant", "Veuillez rentrer votre mot de passe", Colors.white54);
                                  } else if (_passwordVerifyTextController.text.isEmpty) {
                                    showMessagePopUp(context, "Mot de passe manquant", "Veuillez confirmez votre mot de passe", Colors.white54);
                                  } else if (_passwordTextController.text.length < 6) {
                                    showMessagePopUp(context, "Mot de passe incorrect", "Veuillez mettre un mot de passe de minimum 6 caractères", Colors.white54);
                                  } else if (_passwordVerifyTextController.text != _passwordTextController.text) {
                                    showMessagePopUp(context, "Mots de passe non identiques", "Les deux mots de passe ne sont pas identiques", Colors.white54);
                                  } else if (_pseudoTextController.text.length > 100) {
                                    showMessagePopUp(context, "Pseudo trop long", "Votre pseudo ne peut pas dépasser 100 caractères", Colors.white54);
                                  } else if (_passwordVerifyTextController.text.length > 400) {
                                    showMessagePopUp(context, "Mot de passe trop long", "Votre mot de passe ne peut pas dépasser 400 caractères", Colors.white54);
                                  } else if (_emailTextController.text.length > 200) {
                                    showMessagePopUp(context, "Email trop long", "Votre email ne peut pas dépasser 200 caractères", Colors.white54);
                                  } else {
                                    String response = await creatingUserInApi(
                                      _emailTextController.text,
                                      _pseudoTextController.text,
                                      _passwordTextController.text,
                                    );

                                    response = response.replaceAll(' ', '');

                                    if (response == "OK") {
                                      if (context.mounted) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const SignInScreen(signupInfo: "Vous avez bien été inscrit ! Veuillez maintenant vous connecter."),
                                          ),
                                        );
                                      }
                                    } else if (response == "pseudoalreadyuse") {
                                      if (context.mounted) {
                                        showMessagePopUp(context, "Pseudo déjà utilisé", "Ce pseudo est déjà utilisé par un utilisateur", Colors.white54);
                                      }
                                    } else if (response == "emailalreadyuse") {
                                      if (context.mounted) {
                                        showMessagePopUp(context, "Email déjà utilisé", "Cet email est déjà utilisé par un utilisateur", Colors.white54);
                                      }
                                    } else {
                                      if (context.mounted) {
                                        showMessagePopUp(context, "Erreur", response, Colors.white54);
                                      }
                                    }
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    showMessagePopUp(context, "Erreur", e.toString(), Colors.white54);
                                  }
                                }
                              },
                            ),

                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
