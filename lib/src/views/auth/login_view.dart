import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:your_store_ctrl/components/custom_screen_title.dart';
import 'package:your_store_ctrl/src/viewmodels/login_viewmodel.dart';
import 'package:your_store_ctrl/src/views/auth/components/initial_layout_screen.dart';

import 'components/blue_card_layout.dart';
import 'components/custom_text_field.dart';
import 'register_view.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LoginViewModel>();

    return InitialLayoutScreen(
      child: Column(
        children: [
          CustomScreenTitle(label: 'Entre com sua loja'),
          const SizedBox(height: 30),

          BlueCardLayout(
            children: [
              CustomTextField(
                label: "Email",
                controller: viewModel.emailController,
              ),
              CustomTextField(
                label: "Senha",
                controller: viewModel.passwordController,
                isObscure: true,
              ),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {}, // forgot my password
                  child: const Text(
                    "Esqueci a senha",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          if (viewModel.isLoading)
            const CircularProgressIndicator()
          else
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(
                    0xFF3B46F1,
                  ), // external purple button
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () async {
                  bool success = await viewModel.login();
                  if (success) {
                    // go to home
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(viewModel.errorMessage ?? 'Erro')),
                    );
                  }
                },
                child: const Text(
                  "Entrar no app",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Não tem uma conta? "),
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => RegisterView()),
                  );
                },
                child: const Text(
                  "Cadastre-se",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
