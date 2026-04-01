/* FILIPE BARBOSA DOS SANTOS, LUCAS GABRIEL GONÇALVES GOMES, VINICIUS BARBOSA DA SILVA, 
FELIPE QUEIROZ, LAURO WENDERSSON FERREIRA BRABO, LUIZ GOMIDES */

import 'package:flutter/material.dart';
import 'main.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryGreen,
            foregroundColor: Colors.white,
          ),
          child: const Text("Voltar"),
        ),
      ),
    );
  }
}