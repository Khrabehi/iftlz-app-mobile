import 'package:flutter/material.dart';

Widget mapDisplayWidget(Map<String, dynamic> data) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: data.entries.map((entry) {
      if (entry.value is Map<String, dynamic>) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("${entry.key}:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            mapDisplayWidget(entry.value),
          ],
        );
      } else if (entry.value is List) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("${entry.key}: ", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            ...entry.value.map((item) => Text("• $item", style: TextStyle(color: Colors.white))).toList(),
          ],
        );
      } else {
        return Text("${entry.key}: ${entry.value}", style: TextStyle(color: Colors.white));
      }
    }).toList(),
  );
}
