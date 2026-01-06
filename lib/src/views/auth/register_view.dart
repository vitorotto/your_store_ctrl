import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:your_store_ctrl/components/custom_screen_title.dart';
import 'package:your_store_ctrl/src/viewmodels/register_viewmodel.dart';
import 'package:your_store_ctrl/src/views/auth/components/blue_card_layout.dart';
import 'package:your_store_ctrl/src/views/auth/components/custom_text_field.dart';
import 'package:your_store_ctrl/src/views/auth/components/initial_layout_screen.dart';
import 'package:your_store_ctrl/src/views/auth/login_view.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<RegisterViewModel>();

    return InitialLayoutScreen(
      child: Column(
        children: [
          CustomScreenTitle(label: 'Cadastre sua loja'),
          SizedBox(height: 30),
          BlueCardLayout(
            children: [
              CustomTextField(
                label: "Email",
                controller: viewModel.emailController,
              ),
              CustomTextField(
                label: "Senha",
                controller: viewModel.passwordController,
              ),
              CustomTextField(
                label: "Nome da loja",
                controller: viewModel.storeNameController,
              ),
              CustomTextField(
                label: "Seu nome completo",
                controller: viewModel.ownerNameController,
              ),
              CustomTextField(
                label: "País",
                controller: viewModel.countryController,
              ),
              CustomTextField(
                label: "Estado/UF",
                controller: viewModel.stateController,
              ),
              CustomTextField(
                label: "Cidade",
                controller: viewModel.cityController,
              ),
              CustomTextField(
                label: "Bairro",
                controller: viewModel.neighborhoodController,
              ),
              CustomTextField(
                label: "Rua",
                controller: viewModel.streetController,
              ),
              CustomTextField(
                label: "Número",
                controller: viewModel.numController,
              ),
            ],
          ),

          SizedBox(height: 24),

          if (viewModel.isLoading)
            CircularProgressIndicator()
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
                  bool success = await viewModel.registerStore();
                  if (success) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => LoginView()),
                      (Route<dynamic> route) => false,
                    );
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
        ],
      ),
    );
  }
}
