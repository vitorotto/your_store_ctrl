import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:your_store_ctrl/src/models/store_model.dart';
import 'package:your_store_ctrl/src/repositories/auth_repository.dart';
import 'package:your_store_ctrl/src/repositories/store_repository.dart';

class RegisterViewModel extends ChangeNotifier {
  final AuthRepository authRepo;
  final StoreRepository storeRepo;

  RegisterViewModel(this.authRepo, this.storeRepo);

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final storeNameController = TextEditingController();
  final ownerNameController = TextEditingController();
  final countryController = TextEditingController();
  final stateController = TextEditingController();
  final cityController = TextEditingController();
  final neighborhoodController = TextEditingController();
  final streetController = TextEditingController();
  final numController = TextEditingController();

  bool isLoading = false;
  String? errorMessage;

  Future<bool> registerStore() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // Create account on Firebase Auth
      await authRepo.createNewUserStoreWithEmailAndPassword(
        emailAddress: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      // get current user uid
      final uid = authRepo.currentUser?.uid;
      if (uid != null) {
        // create object Model
        final newStore = StoreModel(
          uid: uid,
          email: emailController.text.trim(),
          storeName: storeNameController.text.trim(),
          ownerName: ownerNameController.text.trim(),
          adress: StoreAdressModel(
            country: countryController.text.trim(),
            state: stateController.text.trim(),
            city: cityController.text.trim(),
            neighborhood: neighborhoodController.text.trim(),
            street: streetController.text.trim(),
            num: numController.text.trim(),
          ),
        );

        // Save the new store on Firestore database
        await storeRepo.saveStoreData(newStore);
      }
      isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
}
