import 'dart:developer' as console;

import 'package:Iftlz/connection/disconnect_in_api.dart';
import 'package:Iftlz/views/connection/sign_up_page.dart';
import 'package:Iftlz/views/home.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:Iftlz/connection/connection_user_to_api.dart';
import 'package:provider/provider.dart';
import 'package:Iftlz/connection/try_connection_with_id_in_api.dart';
import 'package:Iftlz/model/global_account.dart';
import 'package:Iftlz/model/global_object.dart';
import 'package:Iftlz/reusable_widget/method/message_pop_up.dart';
import 'package:Iftlz/reusable_widget/method/session_managing.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key, required this.signupInfo});
  final String signupInfo;

  @override
  SignInScreenState createState() => SignInScreenState();
}

class SignInScreenState extends State<SignInScreen> {
  final TextEditingController _passwordTextController = TextEditingController();
  final TextEditingController _pseudoTextController = TextEditingController();
  late AccountGlobal user;
  late GlobalObject object;
  bool _isStayLoggedIn = false;

  @override
  void initState() {
    super.initState();
    user = Provider.of<AccountGlobal>(context, listen: false);
    object = Provider.of<GlobalObject>(context, listen: false);

    try {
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
                    tryConnectionWithSession(id, pseudo, idComputer).then((List<dynamic> myList) {
                      if (myList[0]) {
                        if (context.mounted) {
                          user.updateAccount(myList[1], myList[2]);
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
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
    } catch (e) {
      if (kDebugMode) {
        print(e.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity, // 👈 S'assurer qu'il prend tout l'espace
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFBA3D2C), Color(0xFFFF9944)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea( // 👈 Ajout du SafeArea pour éviter les notch etc.
          child: Stack(
            children: [
              // Back Arrow
              Positioned(
                top: screenHeight * 0.02,
                left: screenWidth * 0.02,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),

              // Content principal centré
              Center(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: screenHeight * 0.05),

                        // Info texte
                        Text(
                          widget.signupInfo,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: screenWidth * 0.045,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: screenHeight * 0.04),

                        // Champ pseudo
                        _buildTextField(
                          controller: _pseudoTextController,
                          hintText: "Entrez votre pseudo",
                          icon: Icons.person_outline,
                          obscureText: false,
                        ),

                        SizedBox(height: screenHeight * 0.02),

                        // Champ mot de passe
                        _buildTextField(
                          controller: _passwordTextController,
                          hintText: "Entrez votre mot de passe",
                          icon: Icons.lock_outline,
                          obscureText: true,
                        ),

                        SizedBox(height: screenHeight * 0.02),

                        // Checkbox rester connecté
                        Row(
                          children: [
                            Checkbox(
                              value: _isStayLoggedIn,
                              onChanged: (bool? newValue) {
                                setState(() {
                                  _isStayLoggedIn = newValue!;
                                });
                              },
                              checkColor: Colors.white,
                              activeColor: const Color(0xFFBA3D2C),
                            ),
                            Text(
                              "Rester connecté",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: screenWidth * 0.03,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: screenHeight * 0.01),

                        // Bouton mot de passe oublié
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            "Mot de passe oublié ?",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: screenWidth * 0.03,
                            ),
                          ),
                        ),

                        SizedBox(height: screenHeight * 0.02),

                        // Texte "pas de compte"
                        Text(
                          "Vous n'avez pas de compte ?",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: screenWidth * 0.03,
                          ),
                        ),

                        SizedBox(height: screenHeight * 0.01),

                        // Bouton Inscription
                        _buildButton(
                          text: "Inscription",
                          width: screenWidth * 0.5,
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpScreen()));
                          },
                        ),

                        SizedBox(height: screenHeight * 0.02),

                        // Bouton de connexion
                        _buildButton(
                          text: "Se connecter",
                          width: screenWidth * 0.7,
                          onPressed: () async {
                            try {
                              if (_pseudoTextController.text.isEmpty) {
                                showMessagePopUp(context, "Pseudo manquant", "Veuillez rentrer votre pseudo", Colors.white54);
                              } else if (_passwordTextController.text.isEmpty) {
                                showMessagePopUp(context, "Mot de passe manquant", "Veuillez rentrer votre mot de passe", Colors.white54);
                              } else if (_passwordTextController.text.length < 6) {
                                showMessagePopUp(context, "Mot de passe incorrect", "Veuillez rentrer correctement votre mot de passe", Colors.white54);
                              } else {
                                connectingUserToApi(_pseudoTextController.text, _passwordTextController.text, _isStayLoggedIn, context).then((List<dynamic> myList) {
                                  console.log(myList.toString());
                                  if (myList[0] == "OK") {
                                    if (context.mounted) {
                                      user.updateAccount(myList[1], myList[2]);
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
                                    }
                                  } else if (myList[0] == "no user") {
                                    if (context.mounted) {
                                      showMessagePopUp(context, "Utilisateur inconnu", "Ce pseudo n'existe pas", Colors.white54);
                                    }
                                  } else if (myList[0] == "wrong_password") {
                                    if (context.mounted) {
                                      showMessagePopUp(context, "Mot de passe incorrect", "Votre mot de passe est incorrect", Colors.white54);
                                    }
                                  } else if (myList[0] == "already connected") {
                                    if (context.mounted) {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            title: const Text("Déjà Connecté"),
                                            content: const Text("Vous êtes déjà connecté ailleurs. Cliquez sur 'Se Déconnecter' pour vous déconnecter de l'autre appareil."),
                                            backgroundColor: Colors.white,
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  disconnectInApi(_pseudoTextController.text).then((res) async {
                                                    String result = res;
                                                    if (result == "") {
                                                      Navigator.of(context).pop();
                                                      showMessagePopUp(context, "Déconnexion réussie", "Vous pouvez vous connecter", Colors.white54);
                                                      object.alreadyConnected = false;
                                                    } else {
                                                      showMessagePopUp(context, "Erreur", result, Colors.white54);
                                                    }
                                                  });
                                                },
                                                child: const Text('Se déconnecter', style: TextStyle(color: Colors.black)),
                                              ),
                                              TextButton(
                                                onPressed: () {
                                                  Navigator.of(context).pop();
                                                },
                                                child: const Text('Fermer', style: TextStyle(color: Colors.black)),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    }
                                  } else {
                                    if (context.mounted) {
                                      showMessagePopUp(context, "Erreur", myList[0], Colors.white54);
                                    }
                                  }
                                });
                              }
                            } catch (e) {
                              if (context.mounted) {
                                showMessagePopUp(context, "Erreur", e.toString(), Colors.white54);
                              }
                            }
                          },
                        ),

                        SizedBox(height: screenHeight * 0.05),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Champ de texte stylisé
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.white70),
          prefixIcon: Icon(icon, color: Colors.white70),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        ),
      ),
    );
  }

  // Bouton stylisé
  Widget _buildButton({
    required String text,
    required double width,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          backgroundColor: const Color(0xFFBA3D2C),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: Colors.black54),
          ),
          elevation: 4,
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
