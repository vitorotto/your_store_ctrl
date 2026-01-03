import 'package:flutter/material.dart';

class CustomScreenTitle extends StatelessWidget {
  final String label;
  const CustomScreenTitle({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}
