import 'package:flutter/material.dart';

void showMessagePopUp(BuildContext context, String message, String content, Color color) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(message),
        content: Text(content),
        backgroundColor: color.withOpacity(1),
        actions: [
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