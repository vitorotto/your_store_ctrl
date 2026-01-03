import 'package:flutter/material.dart';
import '../repositories/auth_repository.dart'; // Importe seus repositórios

class LoginViewModel extends ChangeNotifier {
  final AuthRepository authRepo;

  LoginViewModel(this.authRepo);

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  
  bool isLoading = false;
  String? errorMessage;

  Future<bool> login() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await authRepo.connectUserStoreUsingEmailAndPassword(
        emailAddress: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      isLoading = false;
      notifyListeners();
      return true; // success
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
      return false; // fail
    }
  }
}