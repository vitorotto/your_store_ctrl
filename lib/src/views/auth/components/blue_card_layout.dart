import 'package:flutter/material.dart';

import '../../../../components/app_colors.dart';

class BlueCardLayout extends StatelessWidget {
  final List<Widget> children;
  final double topPadding;

  const BlueCardLayout({
    super.key,
    required this.children,
    this.topPadding = 40,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      clipBehavior: Clip.none, // Permite que o logo "vaze" para fora
      children: [
        // O Card Azul
        Container(
          margin: const EdgeInsets.only(top: 50), // Espaço para o logo
          padding: EdgeInsets.fromLTRB(20, topPadding + 20, 20, 20),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Ocupa apenas o necessário
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
        // O Logo Flutuante (Ícone da câmera)
        Positioned(
          top: 0,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.camera_alt_outlined,
              size: 40,
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
}