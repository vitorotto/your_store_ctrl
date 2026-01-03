import 'package:flutter/material.dart';
import 'package:your_store_ctrl/components/app_colors.dart';

class InitialLayoutScreen extends StatelessWidget {
  final Widget child;
  const InitialLayoutScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.background),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: child,
          ),
        ),
      ),
    );
  }
}
